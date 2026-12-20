// C++17. Emit every terminal word. Replaying and testing realizability
// is done separately by check.py. Compile with -DLAYERS for a second
// enumeration using earliest possible parallel rounds inside each gap.
#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>

template<int M, int B, bool Orchard = false, int Total = 17>
struct Search {
    static constexpr int N = Total-M;
    // No mark contains more than N blocks. Unmarked events each use
    // at least one distinct pair. All indices and lengths fit in int.
    struct Step { int slot,len; };
    std::array<Step, M*N + N*(N-1)/2> steps;
    std::array<int,N> p;
    int depth=0, exceptional=0, budget=B;
    long long hits=0;
    std::string name;

    void reverse(int i,int len) {
        if constexpr (M<=5) {
            if(len>=2) std::swap(p[i],p[i+len-1]);
            if(len>=4) std::swap(p[i+1],p[i+len-2]);
        } else std::reverse(p.begin()+i,p.begin()+i+len);
    }
    void emit() {
        if(!std::is_sorted(p.rbegin(),p.rend())) throw std::logic_error("target");
        std::cout<<name;
        for(int j=0;j<depth;++j) std::cout<<' '<<steps[j].slot<<','<<steps[j].len;
        std::cout<<'\n';
        ++hits;
    }
    // Stage j begins with an entire marked partition. Its singletons
    // count toward d except in the orchard search where they are fixed.
    void mark(int j,int d,int i,int rem,int singles=0) {
        if constexpr (Total==20 && M==3) {
            // In the 20-point test every ordinary degree must be one.
            if(singles>1 || (i==N && singles!=1)) return;
        }
        if constexpr (Orchard) {
            int need=(j==exceptional ? 2 : 0);
            if(singles>need || singles+N-i<need) return;
        }
        if(i==N) {
            gap(j,d,rem,0,(1u<<N)-1,0);
            return;
        }
        for(int len=1;len<M && i+len<=N;++len) {
            if(len>1 && p[i+len-2]>p[i+len-1]) break;
            int e=d+(!Orchard && len==1);
            if(e*M>budget*j) continue;
            steps[depth++]={-i-1,len};
            reverse(i,len);
            mark(j,e,i+len,rem-len*(len-1)/2,singles+(len==1));
            reverse(i,len);
            --depth;
        }
    }
    void gap(int j,int d,int rem,int low,unsigned prev,unsigned now) {
#ifndef UNPRUNED
        // After the last mark in a size-three search, a three-block
        // preserves each label's slot parity. Only two-blocks can fix it.
        if constexpr (M==3) {
            if(j==M) {
                int wrong=0;
                for(int k=0;k<N;++k) wrong+=(p[k]^k^(N-1))&1;
                if(wrong>2*(budget-d)) return;
            }
        }
#endif
#ifndef LAYERS
        (void)prev; (void)now;
#else
        // A round ends only after at least one move. Each move in a
        // later round must meet the union of the preceding round.
        if(now) gap(j,d,rem,0,now|(1u<<N),0);
        if(now || prev==(1u<<N)-1)
#endif
        {
#ifdef LAYERS
            // Only end a gap by closing a nonempty round or by doing
            // no moves at all. The initial previous mask can recur if a
            // full round covers all slots, so disallow closing a second
            // time by passing a separate flag in the mask (see above).
#endif
            if(j<M) mark(j+1,d,0,rem);
            else if(rem==0) { emit(); return; }
        }
        if(!rem) return;
        for(int i=0;i+1<N;++i) {
#ifdef LAYERS
            if(i<low) continue;
#endif
            for(int len=2;len<=M && i+len<=N;++len) {
                if(p[i+len-2]>p[i+len-1]) break;
                int e=d+(len==2);
                if(e*M>budget*j) continue;
#ifdef LAYERS
                unsigned bits=((1u<<len)-1)<<i;
                if(!(bits&prev)) continue;
                int next=i+len; unsigned used=now|bits;
#else
                // A disjoint move strictly to the left of the one
                // immediately before it could have been done earlier.
                if(i+len<=low) continue;
                int next=i; unsigned used=0;
#endif
                steps[depth++]={i,len};
                reverse(i,len);
                gap(j,e,rem-len*(len-1)/2,next,prev,used);
                reverse(i,len);
                --depth;
            }
        }
    }
    void run(const std::string& key) {
        name=key;
        std::iota(p.begin(),p.end(),0);
        for(exceptional=0;exceptional<=(Orchard?M:0);++exceptional) {
            budget=B-(exceptional ? 2 : 0);
            mark(1,0,0,N*(N-1)/2);
        }
        std::cerr<<name<<" "<<hits<<'\n';
    }
};

int main(int argc,char**argv) {
    std::string task=argc>1?argv[1]:"all";
    if(task=="equality") {
        Search<3,9,false,15>().run("A3");
        Search<4,9,false,15>().run("A4");
        Search<5,9,false,15>().run("A5");
        Search<6,9,false,15>().run("A6");
        Search<7,9,false,15>().run("A7");
        Search<3,6,false,16>().run("B3");
        Search<4,6,false,16>().run("B4");
        Search<5,8,false,16>().run("B5");
        Search<6,8,false,16>().run("B6");
        Search<7,8,false,16>().run("B7");
        Search<8,8,false,16>().run("B8");
        // For 17 points O3 and O4 already cover all costs through 12
        // by the congruence modulo three.
        Search<5,12>().run("E5");
        Search<6,12>().run("E6");
        Search<7,12>().run("E7");
        Search<8,12>().run("E8");
        Search<3,9,false,18>().run("D3");
        Search<4,9,false,18>().run("D4");
        Search<5,9,false,18>().run("D5");
        Search<6,9,false,18>().run("D6");
        Search<7,9,false,18>().run("D7");
        Search<8,9,false,18>().run("D8");
        Search<9,9,false,18>().run("D9");
        Search<3,10,false,20>().run("X3");
        Search<4,10,false,20>().run("X4");
        Search<5,10,false,20>().run("X5");
        Search<6,10,false,20>().run("X6");
        Search<7,10,false,20>().run("X7");
        Search<8,10,false,20>().run("X8");
        Search<9,10,false,20>().run("X9");
        Search<10,10,false,20>().run("X10");
        return 0;
    }
    if(task=="all"||task=="ordinary") {
        Search<3,10>().run("O3");
        Search<4,10>().run("O4");
        Search<5,11>().run("O5");
        Search<6,11>().run("O6");
        Search<7,11>().run("O7");
        Search<8,11>().run("O8");
    }
    if(task=="all"||task=="orchard") Search<3,13,true>().run("T3");
    if(task=="all"||task=="control") {
        Search<8,12>().run("C8");
        Search<3,9,false,15>().run("F3");
        Search<4,6,false,13>().run("K4");
    }
}
