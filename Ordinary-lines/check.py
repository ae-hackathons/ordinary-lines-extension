from collections import Counter,deque
def free(p,b):
    for i in range(len(p)-1):
        for j in range(i+1,len(p)):
            if p[j-1]>p[j]: break
            c=(i+1==j)
            if c<=b:
                yield p[:i]+p[i:j+1][::-1]+p[j+1:],c
def marked(p,b):
    if not p:
        yield (),0
        return
    for j in range(len(p)):
        if j and p[j-1]>p[j]:break
        c=(j==0)
        if c<=b:
            for r,d in marked(p[j+1:],b-c):
                yield p[:j+1][::-1]+r,c+d
def layers(N,M,B):
    start=tuple(range(N))
    current={(start,0)}
    for k in range(1,M+1):
        limit=k*B//M
        todo=deque(current)
        while todo:
            p,d=todo.popleft()
            for q,c in free(p,limit-d):
                s=(q,d+c)
                if s not in current:
                    current.add(s)
                    todo.append(s)
        nxt={(q,d+c) for p,d in current for q,c in marked(p,limit-d)}
        print(k,limit,len(current),len(nxt),sorted(Counter(d for p,d in nxt).items()),flush=True)
        current=nxt
    print("final",sorted(d for p,d in current if p==start[::-1]),flush=True)
if __name__=='__main__':
    layers(10,5,8)
    layers(10,5,9)
