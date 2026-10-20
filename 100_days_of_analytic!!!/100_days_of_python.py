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

#10 Верните новый список nums, сдвинутый вправо на k позиций. k — целое неотрицательное. Для пустого списка верните [].
nums = [1, 2, 3, 4, 5]
def cikl(n, k):
    if len(n) == 0:
        return []
    if k < 0:
       return None
    new = []
    for i in range(len(n)):
        s = (i - k) % len(n)
        new.append(n[s])
    return new
print(cikl(nums, 2))

#11 Верните True, если nums не убывает. Пустой список и один элемент считаются неубывающими.
nums = [1, 2, 3, 4, 1]
def ne(n):
    if n == [] or len(n) == 1:
        return True
    for i in range(len(n) - 1):
        if n[i + 1] < n[i]:
            return False
    return True
print(ne(nums))

#12 Верните последовательные блоки nums длины k. Последний может быть короче. k — положительное целое.
nums = [1, 2, 3, 4, 5, 6]
def chank(n, k):
    if k < 1:
        return []
    new = []
    for i in range(0, len(n), k):
        new.append(list(n[i:i+k]))
    return new
print(chank(nums, 2))

#13 На входе список списков parts. Верните их элементы в одном списке, сохранив порядок. Рекурсивно не раскрывайте.
parts = [
    [1, 2],        
    [3, 4, 5],      
    [6, [7, 8]]     
]
def rak(n):
    new = []
    for i in n:
        for j in i:
            if j not in new:
                new.append(j)
    return new       
print(rak(parts))

#14 Из values удалите только None. Сохраните 0, False и пустую строку.
values = [None, 10, 0, False, "", "text", None, 3.14]
def withoutNone(v):
    if len(v) == 0:
        return None
    new = []
    for i in v:
        if i != None:
            new.append(i)
    return new
print(withoutNone(values))

#15 Для целого n верните сумму цифр его абсолютного значения.
def sumdigit(n):
    a = str(abs(n))
    s = 0
    for i in a:
        s += int(i)
    return s
print(sumdigit(-123))

#16 Верните True, если строка s читается одинаково слева направо и справа налево. Регистр, пробелы и знаки учитывайте.
st = 'Шалаш '
def is_palindrome(s):
    s = s.lower().strip()
    if s == s[::-1]:
        return True
    return False
print(is_palindrome(st))

#17
#'привет___мир'
def withoutspace(s):
    if len(s) == 0:
        return ''
    new = s.strip()
    res = ''
    for i in range(len(new)):
        if new[i] != ' ':
            res += new[i]
        elif new[i] == ' ' and new[i - 1] != ' ':
            res += new[i]
    return res
print(withoutspace('  Привет     мир  '))

#18 Верните словарь частот каждого символа строки s. Регистр и пробелы значимы.
def slo(s):
    if len(s) == 0:
        return {}
    new = {}
    for i in range(len(s)):
        if s[i] not in new:
            new[s[i]] = 1
        else:
            new[s[i]] += 1
    return new
print(slo('Aaba '))

#19 Верните первый символ s, встречающийся ровно один раз, либо None.
stroka = 'swiss'
def thefirstone(s):
    if len(s) == 0:
        return None
    new = {}
    for i in s:
        if i not in new:
            new[i] = 1
        elif i in new:
            new[i] += 1
    for i in new:
        if new[i] == 1:
            return i
print(thefirstone(stroka))

#20 Верните True, если строки a и b содержат одинаковые символы с одинаковыми частотами. Нормализацию не выполняйте.
s1 = 'listen'
s2 = 'silent'
def similar(a, b):
    if len(a) != len(b):
        return False
    if a == b:
        return True 
    dict_a = {}
    dict_b = {}
    for i in a:
        if i not in dict_a:
            dict_a[i] = 1
        else:
            dict_a[i] += 1
    for i in b:
            if i not in dict_b:
                dict_b[i] = 1
            else:
                dict_b[i] += 1
    c = 0
    for i in dict_a:
        if i in dict_b and dict_a[i] == dict_b[i]:
            c += 1
    if c == len(dict_b):
        return True
    else:
        return False

print(similar(s1, s2))

#21
nums = [1, 2, 3, 1]
def is_palindrome(n):
    if n == []:
        return True
    new = {}
    for i in n:
        if i not in new:
            new[i] = 1
        elif i in new:
            new[i] += 1
    c = 0
    for i in new:
        if new[i] % 2 != 0:
            c += 1
    if c > 1:
        return False
    return True
print(is_palindrome(nums))

#22
words = ["flower", "flow", "flight"]
def lon(w):
    if w == []:
        return '' 
    w_sorted = sorted(w)
    first = w_sorted[0]
    last = w_sorted[-1]
    new = ''
    for i in range(min(len(first), len(last))):
        if first[i] == last[i]:
          new += first[i]
        else:
          break 
    return new
print(lon(words))