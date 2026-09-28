#1 
def square_num(n):
    return n ** 2
print(square_num(5))

#2 
def cube_num(n):
    return n ** 3
print(cube_num(2))

#3
def is_even(n):
    if n % 2 == 0:
        return True
    return False
print(is_even(10))

#4 
def max_of_two(a, b):
    return max(a, b)
print(max_of_two(3, 9))

#5
def min_of_two(a, b):
    if a < b:
        return a
    return b
print(min_of_two(1, 4))

#6 
def my_abs(n):
    return abs(n)
print(my_abs(-1))

#7 
def sign_num(n):
    if n == 0:
        return 0 
    elif n > 0:
        return 1
    elif n < 0:
        return -1
print(sign_num(-9))

#8
def sum_to_n(n):
    s = 0
    for i in range(1, n + 1):
        s += i
    return s
print(sum_to_n(5))

#9 
def factorial(n):
    s = 1
    for i in range(1, n + 1):
        s *= i
    return s
print(factorial(5))

#10
def digit_cnt(n):
    if n < 0:
        n = -n
    elif n == 0:
        return 1
    c = 0
    while n > 0:
        c += 1
        n = n // 10
    return c

print(digit_cnt(100))

# 11 
def digit_sum(n):
    s = 0
    for i in str(abs(n)):
        s += int(i)
    return s
print(digit_sum(-909))

#12
def reverse_number(n):
    rev = int(str(abs(n))[::-1])
    return -rev if n < 0 else rev
print(reverse_number(120))

#13 
def power_num(a, b):
    r = a ** b
    return r
print(power_num(-2, 3))

#14
def gcd_num(a, b):
    a = abs(a)
    b = abs(b)
    for i in range(min(a, b), 0, -1):
        if a % i == 0 and b % i == 0:
            return i
print(gcd_num(12, 18))

#15
def lcm_num(a, b):
    a = abs(a)
    b = abs(b)
    if a == 0 or b == 0:
        return 0
    for i in range(1, a * b + 1):
        if i % a == 0 and i % b == 0 and i >= max(a, b):
            return i
print(lcm_num(12, 18))

#16
def is_prime(n):
    if n == 2:
        return True
    elif n == 1:
        return False
    elif n == 0: 
        return False
    for i in range(2, n):
        if n % i == 0:
            return False
    return True
print(is_prime(15))

#17
def find_max(n):
    if n == []:
        return None
    return max(n)

print(find_max([-5, -2, -9]))

#18
def list_avg(n):
    if len(n) == 0:
        return None
    s = 0
    for i in n:
        s += i
    return s / len(n)
print(list_avg([]))

#19 
def reverse_list(n):
    a = n[::-1]
    return a
print(reverse_list([]))

#20
def contains_item(n, target):
    if target in n:
        return True
    return False
print(contains_item([], 5))

#21
def find_index(n, target):
    if target in n:
        return n[target]
    return -1
print(find_index([], 3))

#22
def remove_all(n, target):
    new = []
    for i in n:
        if i != target:
            new.append(i)
    return new
print(remove_all([5, 5], 5))

#23 
def sum_two(a, b):
    new = []
    for i in range(len(a)):
        new.append(a[i] + b[i])
    return new
print(sum_two([0], [5]))

#24
def unique(n):
    new = []
    for i in n:
        if i not in new:
            new.append(i)
    return new
print(unique([5, 5, 5]))

#25
def second_max(n):
    try:
        new = []
        for i in n:
           if i != max(n):
                new.append(i)
    
        return max(new)
    except ValueError:
        return None
print(second_max([10, 5, 7, 10]))

#26
def manual_len(n):
    c = 0
    for i in n:
        c += 1
    return c
print(manual_len(''))

#27
def reverse_str(n):
    a = []
    b = ''
    for i in n:
        a.append(i)
    for i in range(len(a)- 1, -1, -1):
        b += a[i]
    return b
print(reverse_str('a'))

#28
def is_pal_str(n):
    if n == n[::-1]:
        return True
    return False
print(is_pal_str(''))

#29
def remove_space(n):
    a = ''
    for i in n:
            if i != ' ':
                a += i
    return a
print(remove_space('python'))

#30
def word_count(n):
    c = 0
    is_word = False
    for i in n:
        if i == ' ':
            is_word = False
        elif i != ' ' and is_word == False:
            c += 1
            is_word = True
    return c
print(word_count(' hi my name is slim  shady '))

#31
def all_uniq(n):
    c = ''
    for i in n:
        if i not in c:
            c += i
            is_uniq = True
        elif i in c:
            is_uniq = False
    return is_uniq
print(all_uniq('abcda'))

#32
def list_freq(n):
    c = {}
    for i in n:
        if i in c:
            c[i] += 1
        else:
            c[i] = 1
    return c
print(list_freq([1, 2, 1]))

#33
def mode(n):
    c = {}
    for i in n:
            if i in c:
                c[i] += 1
            else:
                c[i] = 1 
    max_key = None
    max_value = 0
    for i in c:
        if c[i] > max_value:
            max_value = c[i]
            max_key = i
    return max_key
print(mode([5, 5, 1, 1, 5, 1, 1]))

#34 
def merge_count(a, b):
    new = {}
    new = a
    for i in b:
        if i in new:
            new[i] = new[i] + b[i]
        else:
            new[i] = b[i]
    return new
            
        
print(merge_count({'a': 2}, {'a': 3, 'b': 1}))

#35
def binary_search(n, target):
    if target in n:
        return n.index(target)
    if target not in n:
        return -1
print(binary_search([], 7))

#36
def first(n, target):
    if target in n:
        return n.index(target)
    if target not in n:
        return -1
print(first([], 2))

#37
def last(n, target):
    for i in range(len(n) - 1, -1, -1):
        if n[i] == target:
            return i
    return -1

print(last([1, 2, 2, 2, 5], 2))

#38
def common(a, b):
    new = []
    for i in a:
        if i in b and i not in new:
            new.append(i)
    return new
print(common([1, 1, 3, 4, 2], [1, 2]))

#39
def valid(n):
    c = 0
    for i in n:
        if i == '(':
            c += 1
        elif i == ')':
            c -= 1

        if c < 0:
            return False
    return c == 0
print(valid('())'))

#40
def pizdec(n):
    c = []
    pairs = {
    ')': '(',
    ']': '[',
    '}': '{'
}
    for i in n:
        if i in '({[':
            c.append(i)
        elif i in ')]}':
            if len(c) > 0 and c[-1] == pairs[i]:
                c.pop()
            else:
                return False
    return len(c) == 0
print(pizdec('([]{})'))

#41 
def find_pair(nums, target):
    pair = []
    for i in range(len(nums)):
        for j in range(i + 1, len(nums)):
            if nums[i] + nums[j] == target:
                return [i, j]
    return None
print(find_pair([1, 2, 3], 100))

#42
def profit(prices):
    max_p = 0
    for i in range(len(prices)):
        for j in range(i + 1, len(prices)):
            profit = prices[j] - prices[i]
            if profit > max_p:
                max_p = profit
    return max_p
print(profit([7, 1, 5, 3, 6, 4]))

#43 
def max_sum(nums):
    if len(nums) == 0:
        return 0
    max_s = nums[0]
    for i in range(len(nums)):
        cs = 0
        for j in range(i, len(nums)):
            cs += nums[j]
            if cs > max_s:
               max_s = cs
    return max_s
print(max_sum([1, -2, 3, 4, -1]))

#44
def compresss(n):
    if len(n) == 0:
        return ""
    new = ''
    c = 1
    for i in range(len(n) - 1):
        if n[i] == n[i + 1]:
            c += 1
        else:
            new += n[i] + str(c)
            c = 1
    new += n[-1] + str(c)
    return new
print(compresss('aaabbc'))

#45
def decompress(n):
    if len(n) == 0:
        return ''
    new = ''
    for i in range(0, len(n), 2):
        new += n[i] * int(n[i + 1])
    return new
print(decompress('a3b2'))

#46
def is_anagram(a, b):
    if len(a) != len(b):
        return False
    dict1 = {}
    dict2 = {}
    for i in range(len(a)):
        if a[i] in dict1:
            dict1[a[i]] += 1
        else:
            dict1[a[i]] = 1
    for i in range(len(b)):
        if b[i] in dict2:
            dict2[b[i]] += 1
        else:
            dict2[b[i]] = 1
    return dict1 == dict2
print(is_anagram('listen', 'silent'))

#47
def cc(n):
    if n == '':
        return 0
    rec = 0
    for i in range(len(n)):
        a = ''
        for j in range(i, len(n)):
            if n[j] not in a:
                a += n[j]
            else:
                break
            if len(a) > rec:
                rec = len(a)
    return rec

print(cc('abcdabcdd'))

#48
def findsub(s, sub):
    if sub == '':
        return 0
    for i in range(len(s) - len(sub) + 1):
        match = True 
        for j in range(len(sub)):
            if s[i + j] != sub[j]:
                match = False 
                break        
        if match:
            return i
    return -1
print(findsub('banana', 'ana'))

#49
def transpose(m):
    if not m:
        return []
    rows = len(m)
    cols = len(m[0])
    res = []
    for col in range(cols):
        new_row = []
        for row in range(rows):
            new_row.append(m[row][col])
        res.append(new_row)
        
    return res
print(transpose([[1, 2, 3], [4, 5, 6]]))

#50
def symmetric(m):
    if not m:
        return True
    for i in range(len(m)):
        for j in range(len(m)):
            if m[i][j] != m[j][i]:
                return False
    return True
print(symmetric([[1, 2], [2, 1]]))