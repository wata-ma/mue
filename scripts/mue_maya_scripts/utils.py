def replace_out_of_range_value(value, values, index):
    target = value[index]
    targets = [v[index] for v in values]

    if min(targets) <= target <= max(targets):
        return values

    closest_index = min(
        range(len(values)),
        key=lambda i: abs(values[i][index] - target)
    )

    result = [list(v) for v in values]
    result[closest_index] = list(value)

    return result