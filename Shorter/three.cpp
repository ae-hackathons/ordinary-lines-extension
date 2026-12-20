// Sweep for a longest line three short of half. See paper.md.
// Compile with -DNO_MOTION to omit the future displacement test.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <cstdlib>
using std::uint64_t;
using Mask = uint64_t;
static int count(Mask a) { return __builtin_popcountll(a); }
static Mask bit(int i) { return Mask(1)<<i; }

struct State {
    int weight=0, ordinary=0, clean=0, remaining=0, usedJ=0;
    Mask smaller=0, larger=0, hull=0;
    std::array<unsigned char,32> pending{};
    Mask interior() const { return smaller & larger & ~hull; }
};
struct Search {
    int N, k, m, n, B, R, D, pairs, alpha, beta, cap, unit;
    std::array<int,32> p{};
    std::array<std::pair<int,int>,1600> word{};
    int depth=0;
    Mask target=0;
    uint64_t visits=0, leaves=0;
    Search(int total,int a,int b,int fixedK=0): N(total),k(fixedK?fixedK:(N%2?6:5)),m((N-k-1)/2),n(N-m),
        B(N%2?3*(N/4):N/2),R((3*k-1)*B-2*k*(N-2*k-2)),D(3*(k-1)),
        pairs(n*(n-1)/2),alpha(a),beta(b),cap(a*R+b*B),unit(a*D+b) {
        if(n>32 || n*m+pairs>1600 || alpha<0 || beta<0 || unit==0)
            throw std::invalid_argument("unsupported parameters");
        std::iota(p.begin(),p.end(),0);
    }
    int cost(const State& s) const {return alpha*s.weight+beta*s.ordinary;}
    int budget(int j) const {return j*cap/m;}
    void flip(int i,int r){
        if(r==2||r==3) std::swap(p[i],p[i+r-1]);
        else if(r>=4) std::reverse(p.begin()+i,p.begin()+i+r);
    }
    // Process a block before its reversal. The weight counts only
    // contributions already known from this prefix of the sweep.
    bool pay(State& s,int i,int r,bool marked,int j) const {
        const int last=i+r-1;
        const bool support=i==0 || last==n-1;
        if(r==1){
            ++s.ordinary;
            if(!support){
                ++s.usedJ;
                s.weight+=D+3*int(bool(s.hull&bit(p[i])));
            }
        }else{
            const Mask before=s.interior(), lo=bit(p[i]), hi=bit(p[last]);
            s.larger|=lo;
            s.smaller|=hi;
            if(i==0)s.hull|=hi;
            if(last==n-1)s.hull|=lo;
            Mask mid=0;
            for(int a=i+1;a<last;++a)mid|=bit(p[a]);
            if(mid&s.hull)return false;
            s.smaller|=mid;
            s.larger|=mid;
            for(Mask fresh=s.interior()&~before;fresh;fresh&=fresh-1)
                s.weight+=3*s.pending[__builtin_ctzll(fresh)];
            const int b=r-(marked?2:1);
            s.pending[p[i]]+=b;
            s.pending[p[last]]+=b;
            if(!marked && support){++s.usedJ; s.weight+=D+3;}
            if(!marked && r==2){++s.ordinary;++s.usedJ;s.weight+=D;}
            s.weight+=b*(2*std::max(0,r-3)+3*count(s.interior()&(lo|hi)));
            s.remaining-=r*(r-1)/2;
        }
        return cost(s)<=budget(j) && s.ordinary<=B && s.weight<=R;
    }
    void mark(int j,State s,bool afterSingle,int i,int internal,Mask mask) {
        if(i==n){
            if(!internal && (s.clean>=3 || afterSingle))return;
            if(j==1){
                target=0;
                for(int b=0;b<n-1;++b)if(mask&bit(b))target|=bit(n-2-b);
                if(mask>target)return;
            }
            bool next=internal==1 && s.clean>=2;
            s.clean=internal?0:s.clean+1;
            gap(j,s,next,0);
            return;
        }
        for(int r=1;r<m && i+r<=n;++r){
            if(r>1 && p[i+r-2]>p[i+r-1])break;
            State f=s;
            if(!pay(f,i,r,true,j))continue;
            if(r>=3 && j<m && cost(f)+unit>budget(j+1))continue;
            word[depth++]={-1-i,r};
            flip(i,r);
            mark(j,f,afterSingle,i+r,internal+(r==1 && i>0 && i+1<n),
                 mask|((bit(r-1)-1)<<i));
            flip(i,r);
            --depth;
        }
    }
    void emit(){
        if(++leaves==0)throw std::overflow_error("word count");
        std::cerr<<N;
        for(int a=0;a<depth;++a)std::cerr<<" "<<word[a].first<<","<<word[a].second;
        std::cerr<<'\n';
    }
    void gap(int j, State s, bool afterSingle, int prev){
        ++visits;
        if(j==m && s.remaining==0){emit();return;}
        const int minJ=std::max(s.usedJ,(m+1)/2);
        const Mask inner=s.interior();
        if(count(inner)+minJ>B-2*m+n)return;
        int motion=0;
#ifndef NO_MOTION
        for(int i=0;i<n;++i)if(inner&bit(p[i]))
            motion+=std::max(0,std::abs(i+p[i]+1-n)-(m-j));
#endif
        if(s.weight+3*motion+D*(minJ-s.usedJ)>R)return;
        Mask up=0, fixed=0;
        for(int i=0;i<n-1;++i)up|=Mask(p[i]<p[i+1])<<i;
        for(int i=0;i<n;++i)fixed|=Mask(p[i]==n-1-i)<<i;
        int slack=count(up)+count(target&fixed&(fixed>>1))+(B-s.ordinary)-(m-j)-count(target);
        if(slack<0)return;
        int forced=n-count(up|(up<<1));
        int internal=forced-!(up&1)-!(up&bit(n-2));
        const int w=cost(s);
        if(j<m && s.ordinary+forced<=B && w+internal*unit+(forced-internal)*beta<=budget(j+1)
           && (w*m!=j*cap || s.remaining*m<=(m-j)*pairs))
            mark(j+1,s,afterSingle,0,0,0);
        if(j<m && w+unit>budget(j+1))return;
        for(Mask rest=up;rest;rest&=rest-1){
            int i=__builtin_ctzll(rest);
            for(int r=2;r<=m && i+r<=n;++r){
                if(!(up&bit(i+r-2)) || r>3+slack)break;
                if(i+r<=prev)continue;
                State f=s;
                if(!pay(f,i,r,false,j))continue;
                if(r>=3 && j<m && cost(f)+unit>budget(j+1))continue;
                f.clean=0;
                word[depth++]={i,r};
                flip(i,r);
                gap(j,f,false,i);
                flip(i,r);
                --depth;
            }
        }
    }
    void run(){
        State s;
        s.hull=bit(0)|bit(n-1);
        s.remaining=pairs;
        mark(1,s,false,0,0,0);
        std::cout<<N<<" "<<m<<" "<<B<<" "<<R<<" "<<alpha<<" "<<beta<<" "
                 <<leaves<<" "<<visits<<std::endl;
    }
};
#ifdef ONLY22
int main(){
    for(int k: {5,7,9,11})Search(22,0,1,k).run();
}
#elif defined(MORE_EVEN)
int main(){
    for(int k: {7,9,11}){
        int top=(k+1)*(7*k-1)/(5*k-1);
        for(int m=3;m<=top;++m){
            int N=2*m+k+1;
            if(N<16)continue;
            Search s(N,0,1,k);
            if(s.R>=s.D*((m+1)/2))s.run();
        }
    }
}
#else
int main(int argc,char**argv){
    for(int i=1;i<argc;i++){
        int N=std::stoi(argv[i]);
        if(N<16 || N>57) return 2;
        bool byCount=N<=29 || N==33 || N==37;
        Search(N,!byCount,byCount).run();
    }
}
#endif
