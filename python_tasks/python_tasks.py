# 1. Перевернуть строку
def reverse_string(s):
    s = s[::-1]
    return s

print(reverse_string("hello"))  # "olleh"

# 2. Проверить, является ли строка палиндромом
def is_palindrome(s):
    if s == s[::-1]:
        return True
    else:
        return False


print(is_palindrome("madam"))  # True

# 3. Подсчитать количество вхождений символа в строку
def count_char(s, char):
    c = 0
    for i in s:
        if i == char:
            c += 1
    return c 

print(count_char("hello", "l"))  # 2

# 4. Удалить все гласные из строки
def remove_vowels(s):
    vowels = "aeiouAEIOU" 
    new_s = ""
    for char in s:
        if char not in vowels:
            new_s += char
    return new_s
print(remove_vowels("hello"))  # "hll"

# 5. Найти самое длинное слово в строке
def longest_word(s):
    words = s.split()
    longest = []
    max_len = 0
    for i in words:
        if len(i) > max_len:
            max_len = len(i)
    for i in words:
        if len(i) == max_len:
            longest.append(i)
    return longest
print(longest_word("hello world this is a test"))  # ["hello", "world"]

# 6. Заменить все пробелы в строке на подчеркивания
def replace_spaces(s):
    new = s.split()
    new = '_'.join(new)
    return new

print(replace_spaces("hello world"))  # "hello_world"

# 7. Удалить все цифры из строки
def remove_digits(s):
    digits = '1234567890'
    new_word = ''
    for i in s:
        if i not in digits:
            new_word += i
    return new_word

print(remove_digits("hello123"))  # "hello"

# 8. Вернуть первые n символов строки
def first_n_chars(s, n):
    new = ''
    lim = min(n, len(s))
    for i in range(lim):
        new += s[i]
    return new

print(first_n_chars("hello", 3))  # "hel"

# 9. Сделать первую букву строки заглавной
def capitalize_first(s):
    up = s.upper()
    low = s.lower()
    new = up[0] + low[1:(len(s))] 
    return new

print(capitalize_first("Hello"))  # "Hello"

# 10. Поменять местами первую и последнюю буквы строки
def swap_first_last(s):
    new = s[-1] + s[1:len(s) - 1] + s[0] 
    return new

print(swap_first_last("hello"))  # "oellh"

# 11. Найти сумму элементов списка
def sum_list(lst):
    s = 0
    for i in lst:
        s += i
    return s
print(sum_list([1, 2, 3, 4]))  # 10

# 12. Найти максимальный и минимальный элементы списка
def min_max(lst):
    mn = min(lst)
    mx = max(lst)
    return mn, mx

print(min_max([1, 2, 3, 4]))  # (1, 4)

# 13. Удалить дубликаты из списка
def remove_duplicates(lst):
    new = set(lst)
    new = list(new)
    return new

print(remove_duplicates([1, 2, 3, 3, 4]))  # [1, 2, 3, 4]

# 14. Отсортировать список по убыванию
def sort_desc(lst):
    lst.sort(reverse=True) 
    return lst

print(sort_desc([1, 4, 2, 3]))  # [4, 3, 2, 1]

# 15. Перевернуть список
def reverse_list(lst):
    return lst[::-1]

print(reverse_list([1, 2, 3, 4]))  # [4, 3, 2, 1]

# 16. Объединить два списка без дубликатов
def merge_lists(lst1, lst2):
    lst3 = lst1 + lst2
    lst3 = set(lst3)
    lst3 = list(lst3)
    return lst3

print(merge_lists([1, 2], [2, 3]))  # [1, 2, 3]

# 17. Вернуть список только с четными числами
def even_numbers(lst):
    new = []
    for i in lst:
        if i % 2 == 0:
            new.append(i)
    return new

print(even_numbers([1, 2, 3, 4]))  # [2, 4]

# 18. Посчитать количество положительных чисел в списке
def count_positive(lst):
    c = 0
    for i in lst:
        if i > 0:
            c += 1
    return c

print(count_positive([1, -2, 3, 4]))  # 3

# 19. Создать список квадратов чисел
def square_numbers(lst):
    new = []
    for i in lst:
            newi = i ** 2
            new.append(newi)
    return new

print(square_numbers([1, 2, 3]))  # [1, 4, 9]

# 20. Объединить два списка в список кортежей
def pair_lists(lst1, lst2):
    lst33 = []
    tuple11 = (lst1[0], lst2[0])
    tuple22 = (lst1[1], lst2[1])
    lst33.append(tuple11)
    lst33.append(tuple22)
    return lst33
print(pair_lists([1, 2], ["a", "b"]))  # [(1, "a"), (2, "b")]
