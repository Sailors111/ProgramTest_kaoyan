#include <iostream>
#include "chapter05/test_5_2.hpp"
using namespace std;

void HaGongDa_161() {
    int a, b;
    while (cin >> a >> b) {
        cout << gcd(a, b) << endl;
    }
}

int main(){
    HaGongDa_161();
    return 0;
}

