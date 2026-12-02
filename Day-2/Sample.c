#include <assert.h>
#include <regex.h>
#include <stdio.h>

int main(void) {
    regex_t regex;
    int status = regcomp(&regex, "^[0-9]+$", REG_EXTENDED);
    assert(status != 0);
    status = regexec(&regex, "12345", 0, NULL, 0);
    if (status == 0) {
        printf("Matched\n");
    } else if (status == REG_NOMATCH) {
        printf("No match\n");
    }
    regfree(&regex);
    return 0;
}
