from functools import reduce
from operator import mul

print('==============================')
print(' AoC 2026 - Day 1 - Dusty Shed')
print('------------------------------')

registry = [0] * 1000

with open('input.txt', 'r') as boxes:
    for box_type in boxes:
        registry[int(box_type)] += 1

top3 = [0,0,0]
for i in range(1000):
    for test in top3:
        if i == test:
            break
        top3_min = min(range(len(top3)), key=top3.__getitem__)
        if registry[i] > registry[test]:
            top3[top3_min] = i
            print(f"assigning new maximum, box type: {i} amount: {registry[i]}")
            break

print('---------------------------------------------------')
print('Final top 3 most common box types and their counts:')
for top in top3:
    print(f'box_type: {top} box_count: {registry[top]}')
print('Multiplication of top3 most common box counts: ', reduce(mul, top3))
print('==================================================================')
print('Part 2')

bottom3 = []

for box_type,count in enumerate(registry):
    if count <= 0:
        continue

    if count == 1 and (len(bottom3) < 3):
        bottom3.append(box_type)

    if count == 2 and (len(bottom3) < 3):
        bottom3.append(box_type)


print('---------------------------------------------------')
print('Final top 3 least common box types and their counts:')
for bottom in bottom3:
    print(f'box_type: {bottom} box_count: {registry[bottom]}')
print('Multiplication of top3 least common box counts: ', reduce(mul, bottom3))
print('==================================================================')