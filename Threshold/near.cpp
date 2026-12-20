// Three residual cases, three regression cases and a positive control.
// See paper.md, Section 7. All searches use the same unweighted rotation rule.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>

template<int N, int m, int B>
class Search {
    static constexpr int n=N-m;
    std::array<int,n> p{};
    std::uint64_t leaves=0;
    bool fits(int j, int spent) const { return spent*m<=j*B; }
    void reverse(int i,int r) {
        std::reverse(p.begin()+i,p.begin()+i+r);
    }
    // Fill the unprocessed suffix of a marked partition, left to right.
    void mark(int j,int spent,int i) {
        if(i==n) {
            gap(j,spent,0);
            return;
        }
        for(int r=1;r<m && i+r<=n;++r) {
            if(r>=2 && p[i+r-2]>p[i+r-1]) break;
            int cost=spent+(r==1);
            if(!fits(j,cost)) continue;
            reverse(i,r);
            mark(j,cost,i+r);
            reverse(i,r);
        }
    }
    void gap(int j,int spent,int last) {
        if(j==m) {
            if(std::is_sorted(p.rbegin(),p.rend())) {
                ++leaves;
                if(leaves==0) throw std::overflow_error("leaf counter");
                return;
            }
        } else {
            // Slots with no neighbor in increasing order must be singletons.
            int forced=0;
            for(int i=0;i<n;++i)
                if((i==0 || p[i-1]>p[i]) && (i+1==n || p[i]>p[i+1]))
                    ++forced;
            if(fits(j+1,spent+forced)) mark(j+1,spent,0);
        }
        for(int i=0;i+1<n;++i) {
            for(int r=2;r<=m && i+r<=n;++r) {
                if(p[i+r-2]>p[i+r-1]) break;
                if(i+r<=last) continue;  // disjoint and left of previous move
                int cost=spent+(r==2);
                if(!fits(j,cost)) continue;
                reverse(i,r);
                gap(j,cost,i);
                reverse(i,r);
            }
        }
    }
public:
    bool check(bool expectEmpty=true) {
        std::iota(p.begin(),p.end(),0);
        mark(1,0,0);
        std::cout<<N<<" "<<m<<" "<<B<<" "<<leaves<<std::endl;
        return (leaves==0)==expectEmpty;
    }
};
int main() {
    std::cout<<"N m budget terminal_words\n";
    bool ok=Search<17,8,12>().check(false); // two known examples
    ok &= Search<17,7,12>().check();
    ok &= Search<19,8,12>().check();
    ok &= Search<21,9,15>().check();
    ok &= Search<25,11,18>().check();
    ok &= Search<29,13,21>().check();
    ok &= Search<33,15,24>().check();
    return ok ? 0 : 1;
}
