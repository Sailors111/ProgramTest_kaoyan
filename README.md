# 考研复试上机练习（C/C++）

本项目是本人备考2026年硕士研究生招生考试复试时整理的上机练习。题目来自[牛客计算机考研题库](https://www.nowcoder.com/kaoyan)。复习算法时可以按专题查找，准备某所学校的机试时可以直接查看对应的院校题集。

## 专题索引

每个章节对应一个目录，点击小节可直接查看代码。例如，`chapter05/test_5_2.cpp`对应第5章第2节「最大公约数与最小公倍数」。同名的`.hpp`文件保存该节用到的函数或数据结构，部分小节的实现也直接写在头文件中。

| 章节            | 小节                                                                                                                                                                                                                                                                                                            |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 01 枚举与模拟   | [1.1 枚举](chapter01/test_1_1.cpp) · [1.2 模拟](chapter01/test_1_2.cpp)                                                                                                                                                                                                                                          |
| 02 排序与查找   | [2.1 排序](chapter02/test_2_1.cpp) · [2.2 查找](chapter02/test_2_2.cpp)                                                                                                                                                                                                                                          |
| 03 字符串       | [3.1 字符串处理](chapter03/test_3_1.cpp) · [3.2 字符串匹配](chapter03/test_3_2.cpp)                                                                                                                                                                                                                              |
| 04 初级数据结构 | [4.1 向量](chapter04/test_4_1.cpp) · [4.2 栈与队列](chapter04/test_4_2.cpp)                                                                                                                                                                                                                                      |
| 05 数学问题     | [5.1 进制转换](chapter05/test_5_1.cpp) · [5.2 最大公约数与最小公倍数](chapter05/test_5_2.cpp) · [5.3 质数](chapter05/test_5_3.cpp) · [5.4 分解质因数](chapter05/test_5_4.cpp) · [5.5 快速幂](chapter05/test_5_5.cpp) · [5.6 矩阵与矩阵快速幂](chapter05/test_5_6.cpp) · [5.7 高精度整数](chapter05/test_5_7.cpp) |
| 06 贪心         | [6.1 简单贪心](chapter06/test_6_1.cpp) · [6.2 区间贪心](chapter06/test_6_2.hpp)                                                                                                                                                                                                                                  |
| 07 递归与分治   | [7.1 递归](chapter07/test_7_1.cpp) · [7.2 分治](chapter07/test_7_2.cpp)                                                                                                                                                                                                                                          |
| 08 搜索         | [8.1 宽度优先搜索](chapter08/test_8_1.cpp) · [8.2 深度优先搜索](chapter08/test_8_2.cpp)                                                                                                                                                                                                                          |
| 09 高级数据结构 | [9.1 二叉树](chapter09/test_9_1.cpp) · [9.2 二叉搜索树](chapter09/test_9_2.cpp) · [9.3 优先队列](chapter09/test_9_3.cpp) · [9.4 哈希表](chapter09/test_9_4.cpp)                                                                                                                                                  |
| 10 动态规划     | [10.1 递推问题](chapter10/test_10_1.cpp) · [10.2 背包问题](chapter10/test_10_2.cpp)                                                                                                                                                                                                                              |
| 11 图论         | [11.1 图的定义与遍历](chapter11/test_11_1.hpp) · [11.2 并查集](chapter11/test_11_2.hpp)                                                                                                                                                                                                                          |

## 院校题集与复习资料

`test/`按院校归档练习题。在对应文件中搜索题号或题名即可定位到题解函数，部分题目保留了「未完成」标记。

[北京理工大学](test/BIT.cpp) · [杭州电子科技大学](test/HDU.cpp) · [吉林大学](test/JLU.cpp) · [暨南大学](test/JNU.cpp) · [兰州大学](test/LZU.cpp) · [清华大学](test/TsingHua.cpp)

两份PDF复习资料分别是[复试机试笔记](复试机试笔记.pdf)和[计算机考研机试指南](计算机考研机试指南.pdf)。

## 编译与运行

在仓库根目录执行以下命令。默认情况下，[Makefile](Makefile)只编译[main.cpp](main.cpp)，不会自动编译或运行各章节和`test/`下的题解。

| 命令           | 说明                                                              |
| -------------- | ----------------------------------------------------------------- |
| `make build` | 编译`main.cpp`，生成可执行文件`build/main`                    |
| `make run`   | 按需编译并运行，数据从终端输入                                    |
| `make test`  | 按需编译并运行，从仓库根目录的`input.txt`读取数据（需自行创建） |
| `make clean` | 删除`build/`目录及其中的编译产物                                |

### 测试单道题目

以[最大公约数](chapter05/test_5_2.cpp)为例，`main.cpp`写法如下：

```cpp
#include <iostream>
#include "chapter05/test_5_2.hpp"
using namespace std;

void HaGongDa_161() {
    int a, b;
    while (cin >> a >> b) {
        cout << gcd(a, b) << endl;
    }
}

int main() {
    HaGongDa_161();
    return 0;
}
```
