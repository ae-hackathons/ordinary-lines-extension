// Search with a longest line at infinity. See paper.md for the coverage proof.
// Build with -DWIDE for the ordinary cyclic budget without tie or reflection cuts.
#include <algorithm>
#include <array>
#include <atomic>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>

template<int total, int m, int B, bool triples=false>
struct Sweep {
    static constexpr int n=total-m, pairs=n*(n-1)/2;
    struct Step {int start, size;};
    std::array<Step,m*n+pairs> steps;
    int p[n], depth=0, special=0, budget=B, target=0;
    std::vector<std::string> words;
    // The atomic counter assigns each initial partition to exactly one worker.
    std::atomic<int>* queue=nullptr;
    int next=-1, index=0;
    std::string tag;
    static int count(int bits){return __builtin_popcount(unsigned(bits));}
    void flip(int i,int k){
        if constexpr(m<=5){
            if(k>=2)std::swap(p[i],p[i+k-1]);
            if(k>=4)std::swap(p[i+1],p[i+k-2]);
        }else std::reverse(p+i,p+i+k);
    }
    void emit(){
        if(!std::is_sorted(p,p+n,std::greater<int>()))throw std::logic_error("target");
        std::string word=tag;
        for(int t=0;t<depth;t++)word+=" "+std::to_string(steps[t].start)+","+std::to_string(steps[t].size);
        words.push_back(word);
    }
    void mark(int j,int d,int rem,int i,int single,int mask){
        if constexpr(triples){
            int required=total%2==0 ? 1 : (j==special?2:0);
            if(single>required || single+n-i<required)return;
        }
        if(i==n){
            if(j==1){
                target=0;
                for(int b=0;b<n-1;b++)if(mask&(1<<b))target|=1<<(n-2-b);
#ifndef WIDE
                if(mask>target)return;
#endif
                if(queue){
                    if(index++!=next)return;
                    next=queue->fetch_add(1);
                }
            }
            gap(j,d,rem,0);
            return;
        }
        for(int k=1;k<m && i+k<=n;k++){
            if(k>1 && p[i+k-2]>p[i+k-1])break;
            int e=d+(!triples && k==1);
            if(e*m>budget*j)continue;
            steps[depth++]={-1-i,k};
            flip(i,k);
            mark(j,e,rem-k*(k-1)/2,i+k,single+(k==1),mask|(((1<<(k-1))-1)<<i));
            flip(i,k);
            --depth;
        }
    }
    void gap(int j,int d,int rem,int low){
        int asc=0;
        for(int k=0;k<n-1;k++)asc|=(p[k]<p[k+1])<<k;
        if constexpr(m==4){
            int fixed=0;
            for(int k=0;k<n;k++)fixed|=(p[k]==n-1-k)<<k;
            int slack=count(asc)+count(target&fixed&(fixed>>1))
                      +(budget-d)-(m-j)-count(target);
            if(slack<0)return;
            if(j==m && wrongParity()>2*(budget-d)+4*slack)return;
        }
        if constexpr(m==3){
            if(j==m && wrongParity()>2*(budget-d))return;
        }
        if(j==m){
            if(!rem){emit();return;}
        }else{
            bool close=true;
#ifndef WIDE
            // Test only when leaving the gap. More reversals can break the tie.
            if(d*m==budget*j && (pairs-rem)*m<pairs*j)close=false;
#endif
            if constexpr(!triples){
                int isolated=n-count(asc|(asc<<1));
                if((d+isolated)*m>budget*(j+1))close=false;
            }
            if(close)mark(j+1,d,rem,0,0,0);
        }
        for(int bit=asc;bit;bit&=bit-1){
            int i=__builtin_ctz(unsigned(bit));
            for(int k=2;k<=m && i+k<=n;k++){
                if(!(asc&(1<<(i+k-2))))break;
                if(i+k<=low)continue; // disjoint move wholly left of predecessor
                int e=d+(k==2);
                if(e*m>budget*j)continue;
                steps[depth++]={i,k};
                flip(i,k);
                gap(j,e,rem-k*(k-1)/2,i);
                flip(i,k);
                --depth;
            }
        }
    }
    int wrongParity()const{
        int w=0;
        for(int k=0;k<n;k++)w+=(p[k]^k^(n-1))&1;
        return w;
    }
    void run(std::string key,std::atomic<int>* work=nullptr){
        tag=key;
        queue=work;
        if(queue)next=queue->fetch_add(1);
        std::iota(p,p+n,0);
        for(special=0;special<=(triples && total%2==1 ? m:0);special++){
            budget=B-(special?2:0);
            mark(1,0,pairs,0,0,0);
        }
    }
    static void search(std::string key,int workers){
        std::vector<Sweep> tasks(workers);
        std::vector<std::thread> threads;
        std::atomic<int> work{0};
        if(workers==1)tasks[0].run(key);
        else{
            for(int i=0;i<workers;i++)threads.emplace_back([&,i](){tasks[i].run(key,&work);});
            for(auto& t:threads)t.join();
        }
        std::vector<std::string> out;
        for(auto& task:tasks)out.insert(out.end(),task.words.begin(),task.words.end());
        std::sort(out.begin(),out.end());
        for(auto& s:out)std::cout<<s<<'\n';
        std::cout.flush();
        std::cerr<<key<<" "<<out.size()<<'\n';
    }
};

int main(int argc,char** argv){
    int workers=argc>1?std::stoi(argv[1]):1;
    if(workers<1 || workers>32)return 2;
    std::string part=argc>2?argv[2]:"all";
    if(part=="orchards"||part=="all"){
        Sweep<15,3,9,true>::search("T15",workers);
        Sweep<18,3,9,true>::search("T18",workers);
        Sweep<20,3,10,true>::search("T20",workers);
    }
    if(part=="four"||part=="all")Sweep<19,4,12>::search("M4",workers);
    if(part=="rest"||part=="all"){
        Sweep<19,3,12,true>::search("M3",workers);
        Sweep<19,5,12>::search("M5",workers);
        Sweep<19,6,12>::search("M6",workers);
        Sweep<19,7,12>::search("M7",workers);
        Sweep<19,8,12>::search("M8",workers);
        Sweep<19,9,12>::search("M9",workers);
        Sweep<17,4,10>::search("C4",workers);
        Sweep<17,3,13,true>::search("C3",workers);
    }
}
