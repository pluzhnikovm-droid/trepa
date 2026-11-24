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

#23 
def spis(s):
    if len(s) == 0:
        return []
    new = []
    for i in range(len(s)):
        if i > 0 and s[i] == s[i - 1]:
            continue
        c = 1
        current_s = s[i]
        for j in range(i + 1, len(s)):
            if s[j] == current_s:
                c += 1
            else:
                break
        new.append([current_s, c])

    return new
print(spis('aaabbbcccaaa'))

#24 
sn = [['a', 3], ['b', 2], ['c', 1]]
def spis2(n):
    if len(n) == 0:
        return ''
    new = ''
    for i in n:
        new += i[0] * i[1]
    return new
print(spis2(sn))

#25
s = '(())()'
def skobki(n):
    if len(n) == 0:
        return True
    c = 0
    for i in n:
        if i == '(':
            c += 1
        elif i == ')':
            c -= 1
        if c < 0:
            return False
    if c == 0:
        return True
    else:
        return False
print(skobki(s))

#26 s содержит только ()[]{}. Верните True, если все скобки корректно вложены и закрыты.
n = '()[]}'
def solve(s):
    pairs = {')':'(',']':'[','}':'{'}
    stack = []
    for ch in s:
        if ch not in pairs:
            stack.append(ch)
        elif not stack or stack.pop() != pairs[ch]:
            return False
    return not stack
print(solve(n))

#27
st = 'кот кот кот, собака кот'
def chastota(s):
    if len(s) == 0:
        return {}
    s = s.lower().split()
    new = {}
    for i in s:
        if i not in new:
            new[i] = 1
        else:
            new[i] += 1
    return new
print(chastota(st))

#28
st = 'ddd ajajajaj oooooooooo aa'
def longest(s):
    s = s.split()
    if len(s) == 0:
        return None
    new = ''
    for i in s:
        if len(i) > len(new):
            new = i
    return new
print(longest(st))

#29 
small = "aab"
big = "aabc"
def pos(s1, s2):
    c = 0
    for i in s2:
        if c < len(s1) and i == s1[c]:
            c += 1
    return c == len(s1)
print(pos(small, big))

#30
s1 = "10, 20, -5, +3, , 7"
def ss(s):
    s = s.split(',')
    new = 0
    for i in s:
        if i.strip() != '':
            i = int(i)
            new += i

    return new
print(ss(s1))

#31
nums = [5, 2, 8, -3, 10]
def min_n(n):
    if len(n) == 0:
        return None
    min = n[0]
    for i in n:
        if i < min:
            min = i
    return min
print(min_n(nums))

#32 Верните среднее арифметическое nums или None для пустого списка.
nums = [5, 2, 8, -3, 10]
def arif(n):
    if len(n) == 0:
        return None
    new = 0
    for i in n:
        new += i
    new = new / (len(n) + 1)
    return new
print(arif(nums))

#33
nums = [1, 3, 5, 7, 10]
lo = 3
hi = 7
def lohi(n, l, h):
    if len(n) == 0:
        return None
    new = []
    for i in n:
        if i == l: 
            new.append(i)
        elif i > l and i < h:
            new.append(i)
        elif i == h:
            new.append(i)
    return new
print(lohi(nums, lo, hi))

#34 
nums = [2, 3, 2, 5]
def sl(n):
    if len(n) == 0:
        return None
    new = {}
    for i in n:
        new[i] = i**2
    return new
print(sl(nums)) 

#35 
words = ['cat', 'hi', 'dog', 'hello', 'go']
def leeen(w):
    if len(w) == 0:
        return {}
    new = {}
    for i in range(len(w)):
        x = len(w[i])
        new2 = []
        for j in w:
            if len(j) == x:
                new2.append(j)
        new[x] = new2 
    return new
print(leeen(words))

#36
a1 = {'x': 10, 'y': 20}
b1 = {'x': 5, 'z': 7}
def kluc(a, b):
    new = {}
    for i in a:
        if i in b:
            new[i] = b[i] + a[i]
    return new
print(kluc(a1, b1))

#37 
nums1 = [4, 2, 5, 2, 7, 3]
nums2 = [2, 3, 4, 8]
def por(n1, n2):
    new = []
    for i in n1:
        if i in n2 and i not in new:
            new.append(i)
    return new 
print(por(nums1, nums2))

#38 
nums = [4, 2, 4, 7, 3, 2, 5]
banned = [2, 5]
def dd(n, b):
    new = [] 
    for i in n: 
        if i not in b:
            new.append(i) 
    return new 
print(dd(nums, banned))

#39 
num = 7
def fac(n):
    if n == 0:
        return 1 
    fact = n    
    for i in range(1, n):
        s = i 
        fact = fact * s 
    return fact
print(fac(num))

#40 
num = 5
def fibo(n):
    if n == 1:
        return [0]
    new = [0, 1]
    for i in range(1, n - 1):
        s = new[i] + new[i - 1] 
        new.append(s)
    return new 
print(fibo(num))

#41
num = 5
def prostoe(n):
    if n < 2:
        return False 
    for i in range(2, n):
        if n % i == 0:
            return False
    return True 
print(prostoe(num))

#42
coins = [1, 2, 5]
amount = 11
def summ(c, a):
    counter = 0
    for i in range(1, c + 1):
        я не буду решать эту залупу


        
