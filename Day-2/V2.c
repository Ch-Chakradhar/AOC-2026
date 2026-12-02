#include <stdio.h>

int main(){
    char c;
    const char* seq = "roygbv";
    int ans = 0;
    int i = 0;
    int freq[26] = {0};
    while(scanf("%c", &c) == 1){
        freq[c - 'a']++;
    }
    int prev = 0;
    for(int i = 6; i > 0; i--){
        int ind = i % 6;
        if(freq[seq[ind] - 'a'] > 0){
            ans += (prev < ind ? ind - prev : 6 + ind - prev) + 6 * (freq[seq[ind] - 'a'] - 1);
            prev = ind;
        }
    }
    printf("%d\n", ans);
}