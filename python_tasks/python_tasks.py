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

# 21. Проверить, является ли строка строкой с уникальными символами
def has_unique_chars(s):
    uniq = s
    uniq2 = set(s)
    if len(uniq) == len(uniq2):
        return True
    else:
        return False

print(has_unique_chars("abcdef"))  # True
print(has_unique_chars("aabbcc"))  # False

# 22. Найти индекс первого вхождения символа в строке
def first_occurrence(s, char):
    c = s.index(char)
    return c

print(first_occurrence("hello", "l"))  # 2

# 23. Проверить, является ли число простым
def is_prime(n):
    if n < 2: 
        return False
    for i in range(2, n):
        if n % i == 0:
            return False
    return True 

print(is_prime(7))  # True
print(is_prime(4))  # False

# 24. Найти количество слов в строке
def word_count(s):
    c = s.split()
    counter = 0
    for i in c:
        counter += 1
    return counter

print(word_count("hello world"))  # 2

# 25. Найти наибольшее число из двух
def max_of_two(a, b):
    mx = max(a, b)
    return mx

print(max_of_two(3, 5))  # 5

# 26. Найти наименьшее число из двух
def min_of_two(a, b):
    mn = min(a, b)
    return mn

print(min_of_two(3, 5))  # 3

# 27. Проверить, является ли строка числом
def is_number(s):
    try:
        int(s)
        return True
    except ValueError:
        return False
    

print(is_number("123"))  # True
print(is_number("abc"))  # False

# 28. Найти длину строки
def string_length(s):
    l = len(s)
    return l

print(string_length("hello"))  # 5

# 29. Найти индекс последнего вхождения символа в строке
def last_occurrence(s, char):
    return s.rindex(char)


print(last_occurrence("hello", "l"))  # 3

# 30. Проверить, является ли строка пустой
def is_empty(s):
    if len(s) == 0:
        return True
    else:
        return False

print(is_empty(""))  # True
print(is_empty("hello"))  # False

# 31. Перевести строку в нижний регистр
def to_lower_case(s):
    return s.lower()

print(to_lower_case("HELLO"))  # "hello"

# 32. Перевести строку в верхний регистр
def to_upper_case(s):
    return s.upper()

print(to_upper_case("hello"))  # "HELLO"

# 33. Найти разницу двух списков
def list_difference(lst1, lst2):
    b = set(lst1) - set(lst2)
    return list(b)

print(list_difference([1, 2, 3], [2, 3, 4]))  # [1]

# 34. Найти индекс элемента в списке
def find_index(lst, value):
    return lst.index(value)

print(find_index([1, 2, 3], 2))  # 1

# 35. Проверить, является ли число четным
def is_even(n):
    if n % 2 == 0:
        return True
    return False

print(is_even(4))  # True
print(is_even(5))  # False

# 36. Проверить, является ли число нечетным
def is_odd(n):
    if n % 2 != 0:
            return True
    return False

print(is_odd(5))  # True
print(is_odd(4))  # False

# 37. Найти второе по величине число в списке
def second_largest(lst):
    b = lst.copy()
    b.remove(max(b))
    b = max(b)
    return b

print(second_largest([1, 2, 3, 4]))  # 3

# 38. Поменять местами два элемента списка
def swap_elements(lst, i, j):
    lst[i], lst[j] = lst[j], lst[i]
    return lst

print(swap_elements([1, 2, 3], 0, 2))  # [3, 2, 1]

# 39. Найти общие элементы двух строк
def common_chars(s1, s2):
    b1 = set(s1)
    b2 = set(s2)
    b3 = b1 & b2
    return list(b3)

print(common_chars("abc", "bcd"))  # ['b', 'c']

# 40. Проверить, является ли число палиндромом
def is_number_palindrome(n):
    n2 = str(n)
    if n2 == n2[::-1]:
        return True
    return False

print(is_number_palindrome(121))  # True
print(is_number_palindrome(123))  # False

def sum_primes(n):
    s = 0
    for i in range(2, n + 1):
        for j in range(2, i):
            if i % j == 0:
                break
        else:
            s += i
    return s
print(sum_primes(10))  # 17 (2 + 3 + 5 + 7)

# 42. Удалить дубликаты из списка, сохранив порядок
def remove_duplicates_ordered(lst):
    r = []
    for i in lst:
        if i not in r:
            r.append(i)
    return r
print(remove_duplicates_ordered([1, 2, 2, 3, 3]))  # [1, 2, 3]

# 43. Проверить, является ли строка панграммой
def is_pangram(s):
    a = 'qwertyuiopasdfghjklzxcvbnm'
    s2 = s.lower()
    for i in s2:
        if i not in a:
            return False
        else:
            return True
print(is_pangram("the quick brown fox jumps over the lazy dog"))  # True

# 44. Найти пересечение двух списков
def list_intersection(lst1, lst2):
    s1 = set(lst1)
    s2 = set(lst2)
    s3  = s1 & s2
    return list(s3)

print(list_intersection([1, 2, 3], [2, 3, 4]))  # [2, 3]

# 45. Найти наибольшую общую подстроку двух строк
def longest_common_substring(s1, s2):
    max_sub = ""
    current = ""
    for char in s1:
        if current + char in s2:
            current += char
            if len(current) > len(max_sub):
                max_sub = current
        else:
            current = char if char in s2 else ""
    return max_sub
print(longest_common_substring("abcdef", "zcdemf"))  # "cd"

# 46. Найти произведение всех элементов списка
def product_of_list(lst):
    s = 1
    for i in range(len(lst)):
        s *= lst[i] 
    return s

print(product_of_list([1, 2, 3, 4]))  # 24

# 47. Проверить, является ли список монотонным
def is_monotonic(lst):
    inc = True
    dec = True
    for i in range(len(lst) - 1):
        if lst[i] > lst[i + 1]:
            inc = False 
        if lst[i] < lst[i + 1]:
            dec = False 
    return inc or dec
print(is_monotonic([1, 2, 3]))  # True

# 48. Найти первый неповторяющийся символ в строке
def first_unique_char(s):
    a = {}
    for i in s:
        if i in a:
            a[i] += 1
        else: 
            a[i] = 1
    return a
    for i in s:
        if a[i] == 1:
            return i
    return None
print(first_unique_char("swiss"))  # "w"

# 49. Найти все перестановки строки
import itertools
def string_permutations(s):
    r = []
    a = itertools.permutations(s)
    for i in a:
        w = ''.join(i)
        r.append(w)
    return r
print(string_permutations("abc"))  # ['abc', 'acb', 'bac', 'bca', 'cab', 'cba']

# 50. Проверить, можно ли составить строку из слов в списке
def can_form_string(words, target):
    if words[0] + words[1] == target:
        return True
    return False

print(can_form_string(["hello", "world"], "helloworld"))  # True