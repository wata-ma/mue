def replace_out_of_range_value(value, values, index):
    target = value[index]

    min_index = 0
    max_index = 0

    for i in range(1, len(values)):
        if values[i][index] < values[min_index][index]:
            min_index = i

        if values[i][index] > values[max_index][index]:
            max_index = i

    min_value = values[min_index][index]
    max_value = values[max_index][index]

    if min_value <= target <= max_value:
        return values

    result = [list(v) for v in values]

    if target < min_value:
        result[min_index] = list(value)
    else:
        result[max_index] = list(value)

    return result


def format_values(values, precision=8):
    return ", ".join(f"{value:.{precision}f}" for value in values)