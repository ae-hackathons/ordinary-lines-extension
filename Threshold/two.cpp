// Two short of half. Read paper.md, Sections 4, 7 and 8.
// A mark or unmarked reversal of length r is logged by (signed slot,r).
// Marked slots i use the negative code -1-i.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>

struct Search {
    const int N,m,n,B,cap;
    explicit Search(int total)
        : N(total),m((N-5)/2),n(N-m),B(3*(N/4)),cap((11*B-8*(N-10))/9) {}
    std::array<int,64> p{};
    std::array<std::pair<int,int>,2048> log{};
    int depth=0;
    std::uint64_t leaves=0,visits=0;
    bool fits(int stage,int charge) const {return charge*m<=stage*cap;}
    void reverse(int i,int r){
        std::reverse(p.begin()+i,p.begin()+i+r);
    }
    // run is the number of immediately preceding zero-charge stages.
    void mark(int j,int d,int t,int start,int run,int i){
        if(i==n){
            gap(j,d,t,start,run,0);
            return;
        }
        for(int r=1;r<m && i+r<=n;++r){
            if(r>1 && p[i+r-2]>p[i+r-1])break;
            int next=d+(r==1 && i>0 && i+1<n);
            int cost=t+(r==1);
            if(!fits(j,next) || cost>B)continue;
            log[depth++]={-1-i,r};
            reverse(i,r);
            mark(j,next,cost,start,run,i+r);
            reverse(i,r);
            --depth;
        }
    }
    void gap(int j,int d,int t,int start,int run,int last){
        ++visits;
        std::uint64_t up=0;
        for(int i=0;i<n-1;++i)up|=std::uint64_t(p[i]<p[i+1])<<i;
        if(j==m && !up){
            if(++leaves==0)throw std::overflow_error("leaves");
            if(N!=15){
                std::cerr<<N;
                for(int a=0;a<depth;++a)
                    std::cerr<<" "<<log[a].first<<","<<log[a].second;
                std::cerr<<"\n";
            }
            return;
        }
        // up records the slots that start an increasing pair.
        int forced=n-__builtin_popcountll(up|(up<<1));
        int inner=forced-!(up&1)-!(up&(std::uint64_t(1)<<(n-2)));
        int nextRun=d==start ? run+1 : 0;
        if(j<m && nextRun<4 && fits(j+1,d+inner) && t+forced<=B)
            mark(j+1,d,t,d,nextRun,0);
        for(auto rest=up;rest;rest&=rest-1){
            int i=__builtin_ctzll(rest);
            for(int r=2;r<=m && i+r<=n;++r){
                if(!(up&(std::uint64_t(1)<<(i+r-2))))break;
                if(i+r<=last)continue;
                int next=d+(r==2);
                int cost=t+(r==2);
                if(!fits(j,next)||cost>B)continue;
                log[depth++]={i,r};
                reverse(i,r);
                gap(j,next,cost,start,run,i);
                reverse(i,r);
                --depth;
            }
        }
    }
    void execute(){
        if(n>63 || n*m+n*(n-1)/2>int(log.size()))
            throw std::invalid_argument("outside array limits");
        std::iota(p.begin(),p.begin()+n,0);
        mark(1,0,0,0,0,0);
        std::cout<<N<<" "<<m<<" "<<B<<" "<<cap<<" "<<leaves<<" "<<visits<<std::endl;
    }
};

int main(){
    std::cout<<"N m budget charge_cap terminal_words gap_calls\n";
    Search(15).execute();  // Positive control at the exceptional size.
    for(int N=17;N<=63;N+=2){
        Search s(N);
        if(s.cap>s.m/3)s.execute();
    }
}
