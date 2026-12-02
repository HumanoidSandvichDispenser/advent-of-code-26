#!/usr/bin/sed -Ef
s/^/r/

:a
s/^(z*)rr/\1zzzzzzr/;ta
s/^(z*)ro/\1zo/;ta
s/^(z*)ry/\1zzy/;ta
s/^(z*)rg/\1zzzg/;ta
s/^(z*)rb/\1zzzzb/;ta
s/^(z*)rv/\1zzzzzv/;ta
s/^(z*)or/\1zzzzzr/;ta
s/^(z*)oo/\1zzzzzzo/;ta
s/^(z*)oy/\1zy/;ta
s/^(z*)og/\1zzg/;ta
s/^(z*)ob/\1zzzb/;ta
s/^(z*)ov/\1zzzzv/;ta
s/^(z*)yr/\1zzzzr/;ta
s/^(z*)yo/\1zzzzzo/;ta
s/^(z*)yy/\1zzzzzzy/;ta
s/^(z*)yg/\1zg/;ta
s/^(z*)yb/\1zzb/;ta
s/^(z*)yv/\1zzzv/;ta
s/^(z*)gr/\1zzzr/;ta
s/^(z*)go/\1zzzzo/;ta
s/^(z*)gy/\1zzzzzy/;ta
s/^(z*)gg/\1zzzzzzg/;ta
s/^(z*)gb/\1zb/;ta
s/^(z*)gv/\1zzv/;ta
s/^(z*)br/\1zzr/;ta
s/^(z*)bo/\1zzzo/;ta
s/^(z*)by/\1zzzzy/;ta
s/^(z*)bg/\1zzzzzg/;ta
s/^(z*)bb/\1zzzzzzb/;ta
s/^(z*)bv/\1zv/;ta
s/^(z*)vr/\1zr/;ta
s/^(z*)vo/\1zzo/;ta
s/^(z*)vy/\1zzzy/;ta
s/^(z*)vg/\1zzzzg/;ta
s/^(z*)vb/\1zzzzzb/;ta
s/^(z*)vv/\1zzzzzzv/;ta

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
