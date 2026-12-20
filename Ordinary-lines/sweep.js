function sweep(n, m, B) {
  const start = '0123456789abcdef'.slice(0,n);
  const goal = start.split('').reverse().join('');
  let frontier = new Map([[start,0]]);
  const stats = [];
  function put(M,p,d) {
    if (!M.has(p) || M.get(p)>d) M.set(p,d);
  }
  for (let k=1; k<=m; ++k) {
    const limit = Math.floor(B*k/m);
    const next = new Map();
    function mark(p,i,out,d) {
      if (d>limit) return;
      if (i===n) { put(next,out,d); return; }
      let block = '';
      for (let j=i; j<n; ++j) {
        if (j>i && p[j-1]>p[j]) break;
        block = p[j]+block;
        mark(p,j+1,out+block,d+Number(j===i));
      }
    }
    const best = new Map();
    function expand(p,d) {
      if (d>limit || (best.has(p) && best.get(p)<=d)) return;
      best.set(p,d);
      mark(p,0,'',d);
      for (let i=0; i<n-1; ++i) {
        let block = p[i];
        for (let j=i+1; j<n && p[j-1]<p[j]; ++j) {
          block = p[j]+block;
          expand(p.slice(0,i)+block+p.slice(j+1),d+Number(j===i+1));
        }
      }
    }
    for (const [p,d] of frontier) expand(p,d);
    stats.push([best.size, next.size]);
    frontier = next;
  }
  return [frontier.get(goal) ?? null, stats];
}

const cases = [
  // finite points, directions, budget, expected cost or null
  [10,5,8,null], [10,5,9,9], [8,7,9,9],
  [12,5,9,null], [11,6,11,null], [10,7,11,null],
  [9,8,11,null], [9,8,12,12]
];
for (const [n,m,B,want] of cases) {
  const [got,counts] = sweep(n,m,B);
  console.log(n,m,B,got,JSON.stringify(counts));
  if (got !== want) throw Error("Mismatch");
}

function octagon(size) {
  // [a,b] represents a + b*sqrt(2).
  const mul = ([a,b],[c,d]) => [a*c+2*b*d,a*d+b*c];
  const sub = ([a,b],[c,d]) => [a-c,b-d];
  function cross(x,y) {
    return [0,1,2].map(i => {
      const j=(i+1)%3, k=(i+2)%3;
      return sub(mul(x[j],y[k]),mul(x[k],y[j]));
    });
  }
  const zero = x => x.every(([a,b]) => a === 0 && b === 0);
  const P = [[1,0],[1,1],[0,1],[-1,1],[-1,0],[-1,-1],[0,-1],[1,-1]]
    .map(([x,y])=>[[x,0],[y,0],x*y ? [0,1] : [1,0]]);
  for (let i=1; i<=7; ++i) {
    const [x,y,z] = P[i];
    P.push([sub(x,z),y,[0,0]]);
  }
  if (size === 17) {
    P.push([[0,0],[1,0],[0,0]],[[0,0],[0,0],[1,0]]);
  }
  const lines = new Set(), hist = {};
  for (let i=0; i<P.length; ++i) for (let j=0; j<i; ++j) {
    const L = cross(P[i],P[j]);
    if (zero(L)) throw Error("Repeated point");
    const on = [];
    P.forEach((p,k) => {
      if (zero([L.reduce((s,v,t) => sub(s,mul(v,p[t])),[0,0])])) on.push(k);
    });
    const key = on.join(',');
    if (!lines.has(key)) hist[on.length] = (hist[on.length]||0)+1;
    lines.add(key);
  }
  return hist;
}

for (const size of [15,17]) {
  const hist = octagon(size);
  console.log(size,JSON.stringify(hist));
  if (hist[2] !== (size === 15 ? 9 : 12)) throw Error("Check incidence count");
}
