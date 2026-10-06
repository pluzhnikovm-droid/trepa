#1 Верните новый список элементов nums в обратном порядке. Исходный список не изменяйте.
nums = [12, 13, 91, 32, 43]
new = []
for i in range(len(nums) - 1, -1, -1):
    new.append(nums[i])
print(new)

#2 Верните максимальный элемент списка целых чисел nums без использования max и sorted. Если список пуст, верните None.
nums = [12, 14, -91, 12, 42]
def maxn(n):
    if n == []:
        return None
    max = 0
    for i in n:
        if i > max:
            max = i
    return max
print(maxn(nums))

#3 Верните сумму чётных целых в nums. Ноль и отрицательные чётные включайте.
nums = [12, 14, -91, 12, 42]
def sum2(n):
    total = 0
    for i in n:
        if i % 2 == 0:
            total += i
    return total
print(sum2(nums))

#4 Верните число вхождений target в nums без list.count.
nums = [12, 14, -91, 12, 42]
target = 12
def cnttarget(n, target):
    c = 0
    for i in nums:
        if i == target:
            c += 1
    return c
print(cnttarget(nums, target))

#5 Верните элементы списка целых nums без повторов, в порядке первого появления.
nums = [3, 1, 3, 2, 1, 4]
def uniquen(n):
    new = []
    for i in n:
        if i not in new:
            new.append(i)
    return new
print(uniquen(nums))

#6 Верните второе по величине различное целое из nums, либо None, если различных значений меньше двух.
nums = [3, 3, 3, 2, 2]
def secondmax(n):
    if len(set(n)) < 2:
        return None
    new = []
    for i in n:
        if i != max(n):
            new.append(i)
    return max(new)
print(secondmax(nums))

#7 Верните новый список: сначала все ненулевые элементы nums в исходном порядке, затем все нули.
nums = [0, 12, 0, 123, 31, 0, 45]
def zeroinend(n):
    new = []
    for i in n:
        if i != 0:
            new.append(i)
    for i in n:
        if i == 0:
            new.append(i)
    return new
print(zeroinend(nums))

#8 Верните список сумм nums от начала до каждой позиции включительно.
nums = [0, 12, 0, 123, 31, 0, 45]
def naksum(n):
    summ = 0
    sp = []
    for i in n:
        summ += i
        sp.append(summ)
    return sp
print(naksum(nums))

#9 Верните разности соседних элементов nums: nums[i]-nums[i-1]. Для длины меньше двух верните [].
def raznost(n):
    if len(n) < 2:
        return []
    new = []
    for i in range(1, len(n)):
        new.append(n[i] - n[i - 1])
    return new
print(raznost([0, 12, 0, 123, 31, 0, 45]))