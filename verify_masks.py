"""Finite check of the range argument, separate from the AnTT verdict."""
def check():
    for mask, maximum in [(255,255), (0xffffff,256*255*255)]:
        for x in range(maximum+1):
            if (x & mask) != x:
                raise ValueError(x)
    for x in range(256):
        for y in range(256):
            if not 0 <= x*y <= 65025:
                raise ValueError((x,y))
    for k in range(256):
        if not (k*65025 + 65025 == (k+1)*65025 <= 0xffffff < 2**31):
            raise ValueError(k)
    print("All reachable operand ranges preserve the masks.")

if __name__ == '__main__':
    check()
