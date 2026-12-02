positions = {
    'r': 0,
    'o': 1,
    'y': 2,
    'g': 3,
    'b': 4,
    'v': 5,
}

def compile_sed():
    print(":a")

    for c1 in positions:
        for c2 in positions:
            dist = (positions[c2] - positions[c1] - 1) % 6 + 1
            #print("dist", c1, c2, dist)
            print(f"s/^(z*){c1}{c2}/\\1{"z" * dist}{c2}/;ta")

def compile_sed_pt2():
    print(":a")

    distances = {}

    for c1 in positions:
        for c2 in positions:
            dist = (positions[c2] - positions[c1] - 1) % 6 + 1
            distances[(c1, c2)] = dist
            #print("dist", c1, c2, dist)

    distances = sorted(distances.items(), key=lambda x: x[1], reverse=True)

    for (c1, c2), dist in distances:
        print(f"s/^(z*){c1}(.*){c2}/\\1{"z" * dist}{c2}\\2/;ta")

compile_sed_pt2()
