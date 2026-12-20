// Second enumeration for the three residual rows. No commutation,
// reflection, forced-slot, final-parity or marked-degree shortcuts.
// Pack one permutation in 64 bits, four bits per label.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>

using Word=std::uint64_t;
int n, m, budget;
Word goal;
std::uint64_t count;
int at(Word w,int i) { return (w>>(4*i))&15; }
Word exchange(Word w,int l,int r) {
    while(l<r) {
        Word diff=at(w,l)^at(w,r);
        w^=(diff<<(4*l))^(diff<<(4*r));
        ++l;
        --r;
    }
    return w;
}
// At phase i>=0, fill a marked partition from slot i.
// At phase -1, take any unmarked move or advance to the next mark.
void visit(Word w,int stage,int left,int phase) {
    if(left<budget-(stage*budget/m))return;
    if(phase==n) phase=-1;
    if(phase<0) {
        if(stage<m)visit(w,stage+1,left,0);
        else if(w==goal){
            if(++count==0)throw std::overflow_error("count");
            return;
        }
        for(int i=0;i<n-1;++i) {
            for(int j=i+1;j<n && j-i<m;++j) {
                if(at(w,j-1)>=at(w,j))break;
                visit(exchange(w,i,j),stage,left-(j==i+1),-1);
            }
        }
    } else {
        visit(w,stage,left-1,phase+1);
        for(int j=phase+1;j<n && j-phase+1<m;++j) {
            if(at(w,j-1)>=at(w,j))break;
            visit(exchange(w,phase,j),stage,left,j+1);
        }
    }
}
bool audit(int N,int line,int B,bool empty) {
    n=N-line; m=line; budget=B;
    if(n>16)throw std::runtime_error("permutation too long");
    Word w=0; goal=0; count=0;
    for(int i=0;i<n;++i){
        w|=Word(i)<<(4*i);
        goal=(goal<<4)|i;
    }
    visit(w,1,B,0);
    std::cout<<N<<" "<<m<<" "<<budget<<" "<<count<<std::endl;
    return (count==0)==empty;
}
int main() {
    std::cout<<"N m budget terminal_words\n";
    bool ok=audit(17,8,12,false);
    ok &=audit(17,7,12,true);
    ok &=audit(21,9,15,true);
    ok &=audit(25,11,18,true);
    return ok ? 0 : 1;
}
