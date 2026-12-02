#include <stdio.h>

int main(){
    char c;
    const char* seq = "roygbv";
    int ans = 0;
    int i = 0;
    while(scanf("%c", &c) == 1){
        switch (c) {
            case 'r':{
                ans += i < 0 ? i - 0 : 6 - i;
                i = 0;
                break;
            }
            case 'o':{
                ans += i < 1 ? 1 - i : 7 - i;
                i = 1;
                break;
            }
            case 'y':{
                ans += i < 2 ? 2 - i : 8 - i;
                i = 2;
                break;
            }
            case 'g':{
                ans += i < 3 ? 3 - i : 9 - i;
                i = 3;
                break;
            }
            case 'b':{
                ans += i < 4 ? 4 - i : 10 - i;
                i = 4;
                break;
            }
            case 'v':{
                ans += i < 5 ? 5 - i : 11 - i;
                i = 5;
                break;
            }
        }
    }
    printf("%d\n", ans);
}