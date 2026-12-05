from Src.Core.abstract_model import abstract_model
from Src.Logics.storage_manager import storage_manager
from Src.Models.nomenclature_model import nomenclature_model
from Src.Models.receipt_model import receipt_model


class receipt_cleanup_observer:
    """Готовит очистку рецептов по событию удаления номенклатуры."""

    def __init__(self, storage: storage_manager):
        """Запомнить хранилище рецептов."""
        self.__storage = storage

    def __call__(self, model: abstract_model) -> list:
        """Найти все рецепты, состав которых изменится при удалении."""
        replacements = []
        if isinstance(model, nomenclature_model):
            for item in self.__storage.repository.data.values():
                if isinstance(item, receipt_model):
                    replacement = item.without_nomenclature(model)
                    if replacement is not None:
                        replacements.append((item, replacement))
        return replacements
