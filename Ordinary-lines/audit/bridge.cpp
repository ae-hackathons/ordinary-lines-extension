// All costs retained. No bounds on cumulative costs by direction.
// Build two sets from opposite ends. Join across a single costly event.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using Word = std::uint64_t;
using States = std::unordered_set<Word>;
constexpr Word LABELS = (Word(1)<<48)-1;
Word pack(Word p, int marks, int price) {
    return p | (Word(marks)<<48) | (Word(price)<<56);
}
int marks(Word s) { return (s>>48)&255; }
int price(Word s) { return s>>56; }

// Bit i says that slots i and i+1 are in the same block.
// Store a permutation of POSITIONS as a list of disjoint transpositions.
struct Event {
    int mark, cost, pairs=0;
    std::array<int,6> lo{},hi{};
    Word apply(Word p) const {
        for(int t=0;t<pairs;++t) {
            Word diff = ((p>>lo[t]) ^ (p>>hi[t])) & 15;
            p ^= (diff<<lo[t]) | (diff<<hi[t]);
        }
        return p;
    }
};
struct Audit {
    int n,m,B,K;
    Word id=0, goal=0;
    std::vector<std::vector<Event>> moves;
    Audit(int n0,int m0,int b,int k):n(n0),m(m0),B(b),K(k),moves(1<<(n-1)) {
        if(n<2 || n>12 || K<0 || K>=B || B>100 || m<1 || m>100)
            throw std::logic_error("input range");
        for(int i=0;i<n;++i) {
            id |= Word(i)<<(4*i);
            goal |= Word(n-1-i)<<(4*i);
        }
        // Each mask corresponds to one full marked event. An unmarked
        // event has just one block of size >=2, elsewhere singletons.
        for(int mask=0;mask<(1<<(n-1));++mask) {
            Event e{1,0};
            int nonsingle=0, used=0;
            for(int i=0;i<n;) {
                int j=i;
                while(mask&(1<<j)) ++j;
                if(i==j) ++e.cost;
                else { ++nonsingle; used+=j-i+1; }
                for(int a=i,b=j;a<b;++a,--b) {
                    e.lo.at(e.pairs)=4*a; e.hi.at(e.pairs)=4*b; ++e.pairs;
                }
                i=j+1;
            }
            for(int descent=0;descent<(1<<(n-1));++descent) {
                if(mask&descent) continue;
                moves[descent].push_back(e);
                if(nonsingle==1) {
                    Event u=e; u.mark=0; u.cost=(used==2);
                    moves[descent].push_back(u);
                }
            }
        }
    }
    int descents(Word p) const {
        int d=0;
        for(int i=0;i<n-1;++i,p>>=4)
            if((p&15)>((p>>4)&15)) d|=1<<i;
        return d;
    }
    Word complement(Word p) const {
        Word q=0;
        for(int i=0;i<n;++i,p>>=4) q |= (Word(n-1)-(p&15))<<(4*i);
        return q;
    }
    // Right states use complemented labels, so both searches start
    // in increasing order. The right side is empty or begins with a mark.
    States side(int limit, bool right) const {
        States seen{id};
        std::vector<Word> pending{id};
        while(!pending.empty()) {
            Word s=pending.back(); pending.pop_back();
            for(const Event& e:moves[descents(s)]) {
                if(right && s==id && !e.mark) continue;
                int c=price(s)+e.cost, a=marks(s)+e.mark;
                if(c>limit || a>m) continue;
                Word t=pack(e.apply(s&LABELS),a,c);
                if(seen.insert(t).second) pending.push_back(t);
            }
        }
        return seen;
    }
    void run(int expected) const {
        auto R=side(B-K-1,true);
        auto L=side(K,false);
        std::vector<unsigned long long> hits(B+1,0);
        for(Word s:L) {
            Word p=s&LABELS;
            // Allow even a word ending unmarked for the cheap case.
            if(p==goal && marks(s)==m) ++hits[price(s)];
            for(const Event& e:moves[descents(s)]) {
                int c=price(s)+e.cost, r=m-marks(s)-e.mark;
                if(c<=K || c>B || r<0) continue;
                Word need=complement(e.apply(p));
                for(int d=0;d<=B-c;++d)
                    if(R.count(pack(need,r,d))) ++hits[c+d];
            }
        }
        int first=-1;
        for(int d=0;d<=B;++d) if(hits[d]) { first=d; break; }
        std::cout<<n<<" "<<m<<" "<<B<<" "<<K<<" "<<L.size()<<" "<<R.size()
                 <<" "<<first<<" "<<(first<0 ? 0 : hits[first])<<std::endl;
        if(first!=expected) throw std::logic_error("unexpected result");
    }
};
int main() {
    std::cout<<"n m budget split left right min_cost(-1=absent) joins_at_min"<<std::endl;
    // Calibration from Cuntz's table for A(7,1), A(13,4), A(14,1).
    Audit(4,3,3,1).run(3);
    Audit(9,4,6,3).run(6);
    Audit(7,7,7,3).run(7);
    Audit(10,5,8,3).run(-1);
    Audit(10,5,8,4).run(-1);
    Audit(10,5,9,4).run(9);
    Audit(8,7,9,4).run(9);
    Audit(12,5,9,3).run(-1);
    Audit(11,6,11,4).run(-1);
    Audit(10,7,11,5).run(-1);
    Audit(9,8,11,5).run(-1);
    Audit(9,8,12,5).run(12);
}
