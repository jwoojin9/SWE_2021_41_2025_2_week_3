FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    sum = 0\n\
    for a in str(n):\n\
        sum += int(a) ** 2\n\
    if sum <= 4:\n\
        if sum == 1:\n\
            return True\n\
        return False\n\
    return isHappy(str(sum))\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]