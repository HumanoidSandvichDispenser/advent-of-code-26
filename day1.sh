rm nums parse-lines map increment-count count insert-sorted sort sort-desc sort-asc take top3 bot3 map-nums ans

# nums(cs, n)
#   if cs is nil
#       if n is nil -> nil
#       else (n . nil)
#   if car(cs) == '\n'
#       if n is nil -> nums(cdr(cs), nil)
#       (n . nums(cdr(cs), 0))
#   nums(cdr(cs, n * 10 + (read digit as type number with eval)))

ln -s '
lambda/cs/lambda/n/
    if/eq/cs/nil/
        if/eq/n/nil/
            nil/
            cons/n/nil/
    if/eq/car/cs/:%0A/
        if/eq/n/nil/
            @@nums/cdr/cs/nil/
            cons/n/@@nums/cdr/cs/nil/
    @@nums/cdr/cs/+/mul/if/eq/n/nil/0/n/10/read/car/cs
' nums

ln -s lambda/s/@@nums/explode/s/0 parse-lines

ln -s lambda/f/lambda/l/if/eq/l/nil/nil/cons/@f/car/l/@@map/f/cdr/l map

# increment-count(item, alist)
#     if alist is nil
#         return [cons(item, 1)]
#     if car(car(alist)) == item
#         return cons(cons(car(car(alist)), cdr(car(alist))), cdr(alist))
#     otherwise the head is not the item:
#         return cons(car(alist), increment-count(item, cdr(alist)))

ln -s '
lambda/item/lambda/alist/
    if/eq/alist/nil/
        cons/cons/item/1/nil/
    if/eq/car/car/alist/item/
        cons/cons/car/car/alist/+/1/cdr/car/alist/cdr/alist/
    cons/car/alist/@@increment-count/item/cdr/alist
' increment-count

ln -s '
lambda/alist/lambda/acc/
    if/eq/alist/nil/
        acc/
    @@count/cdr/alist/@@increment-count/car/alist/acc
' count

# insert-sorted(item, alist)
#     if alist is nil
#         return cons(item, nil)
#     if cdr(item) <= cdr(car(alis))
#         return cons(item, alist)
#     return cons(car(alist), insert-sorted(item, cdr(alist)))

ln -s '
lambda/item/lambda/alist/lambda/sort-fn/
    if/eq/alist/nil/
        cons/item/nil/
    if/@@sort-fn/cdr/item/cdr/car/alist/
        cons/item/alist/
    cons/car/alist/@@@insert-sorted/item/cdr/alist/sort-fn/
' insert-sorted

#ln -s '>/+/1/cdr/item/cdr/car/alist' sort-desc
ln -s 'lambda/a/lambda/b/>/+/1/a/b' sort-desc

ln -s 'lambda/a/lambda/b/</a/b' sort-asc

ln -s '
lambda/alist/lambda/acc/lambda/sort-fn/
    if/eq/alist/nil/
        acc/
    @@@sort/cdr/alist/@@@insert-sorted/car/alist/acc/sort-fn/sort-fn
' sort

ln -s '
lambda/n/lambda/alist/
    if/=/n/0/
        nil/
    if/eq/alist/nil/
        nil/
    cons/car/alist/@@take/-/n/1/cdr/alist
' take

ln -s '
lambda/s/
    @@take/3/@@@sort/@@count/@parse-lines/s/nil/nil/sort-desc
' top3

ln -s '
lambda/s/
    @@take/3/@@@sort/@@count/@parse-lines/s/nil/nil/sort-asc
' bot3

ln -s '
lambda/s/lambda/top-fn/
    @@map/lambda/x/car/x/@top-fn/s
' map-nums

ln -s '
lambda/s/
    mul/car/s/mul/car/cdr/s/car/cdr/cdr/s
' ans

#{ cat >&3; cat <&3; } 3<> @ans/@@map-nums/in/top3
{ cat >&3; cat <&3; } 3<> @ans/@@map-nums/in/bot3
