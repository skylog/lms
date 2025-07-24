def sum_negatives_between_extremes(arr):
    """
    Вычисляет сумму отрицательных чисел, находящихся между первым по порядку минимальным
    и первым по порядку максимальным элементом в списке.

    Args:
        arr: список числовых значений.

    Returns:
        Сумма отрицательных элементов между минимальным и максимальным по индексу.
    """
    if not arr:
        return 0

    # Находим значение минимального и максимального элементов и их индексы
    max_val = max(arr)
    min_val = min(arr)
    left_index = arr.index(min_val)
    right_index = arr.index(max_val)

    # Обеспечиваем правильный порядок индексов
    start, end = sorted([left_index, right_index])

    # Суммируем отрицательные значения в срезе
    return sum(x for x in arr[start + 1:end] if x < 0)

# Пример использования
A = [1, 100, -15, -10, -5, -12, -20, -1]
result = sum_negatives_between_extremes(A)
print(f"Сумма отрицательных элементов между минимальным и максимальным: {result}")