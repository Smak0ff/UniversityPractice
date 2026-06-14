# Дан одномерный массив А размерности N. Найти сумму отрицательных элементов, расположенных между максимальным и
# минимальным.


n = int(input("Введите количество элементов массива: "))
A = list(map(int, input("Введите элементы массива через пробел: ").split()))
max_index = A.index(max(A))
min_index = A.index(min(A))
start = min(max_index, min_index) + 1
end = max(max_index, min_index)
negative_sum = 0
for i in range(start, end):
    if A[i] < 0:
        negative_sum += A[i]
print("Сумма отрицательных элементов:", negative_sum)