#!/usr/bin/sed -Ef
s/^/r/

:a
s/^(z*)r(.*)r/\1zzzzzzr\2/;ta
s/^(z*)o(.*)o/\1zzzzzzo\2/;ta
s/^(z*)y(.*)y/\1zzzzzzy\2/;ta
s/^(z*)g(.*)g/\1zzzzzzg\2/;ta
s/^(z*)b(.*)b/\1zzzzzzb\2/;ta
s/^(z*)v(.*)v/\1zzzzzzv\2/;ta
s/^(z*)r(.*)v/\1zzzzzv\2/;ta
s/^(z*)o(.*)r/\1zzzzzr\2/;ta
s/^(z*)y(.*)o/\1zzzzzo\2/;ta
s/^(z*)g(.*)y/\1zzzzzy\2/;ta
s/^(z*)b(.*)g/\1zzzzzg\2/;ta
s/^(z*)v(.*)b/\1zzzzzb\2/;ta
s/^(z*)r(.*)b/\1zzzzb\2/;ta
s/^(z*)o(.*)v/\1zzzzv\2/;ta
s/^(z*)y(.*)r/\1zzzzr\2/;ta
s/^(z*)g(.*)o/\1zzzzo\2/;ta
s/^(z*)b(.*)y/\1zzzzy\2/;ta
s/^(z*)v(.*)g/\1zzzzg\2/;ta
s/^(z*)r(.*)g/\1zzzg\2/;ta
s/^(z*)o(.*)b/\1zzzb\2/;ta
s/^(z*)y(.*)v/\1zzzv\2/;ta
s/^(z*)g(.*)r/\1zzzr\2/;ta
s/^(z*)b(.*)o/\1zzzo\2/;ta
s/^(z*)v(.*)y/\1zzzy\2/;ta
s/^(z*)r(.*)y/\1zzy\2/;ta
s/^(z*)o(.*)g/\1zzg\2/;ta
s/^(z*)y(.*)b/\1zzb\2/;ta
s/^(z*)g(.*)v/\1zzv\2/;ta
s/^(z*)b(.*)r/\1zzr\2/;ta
s/^(z*)v(.*)o/\1zzo\2/;ta
s/^(z*)r(.*)o/\1zo\2/;ta
s/^(z*)o(.*)y/\1zy\2/;ta
s/^(z*)y(.*)g/\1zg\2/;ta
s/^(z*)g(.*)b/\1zb\2/;ta
s/^(z*)b(.*)v/\1zv\2/;ta
s/^(z*)v(.*)r/\1zr\2/;ta

s/[^z]//g

:group
s/z{10}/q/
s/q{10}/h/
s/h{10}/t/
tgroup

s/^(t*)(h*)(q*)(z*)$/\1,\2,\3,\4/

:zero
s/(^|,)(,|$)/\10\2/
tzero

s/[thqz]/1/g
s/1{9}/9/g
s/1{8}/8/g
s/1{7}/7/g
s/1{6}/6/g
s/1{5}/5/g
s/1{4}/4/g
s/1{3}/3/g
s/1{2}/2/g

s/,//g
s/^0+(.)/\1/
