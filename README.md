# Rattle 示例

在 x86-64 Linux 上，确保 PATH 中有 Bazel 9.3.1 和[从源码构建的 Rattle](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source)。在项目根目录执行以下命令。

```sh
bazel build :hello   # 编译并检查证明
bazel-bin/hello      # 运行
```

预期输出为：

```
Hello, Rattle! max(17, 42) = 42
```

## 源码说明

[src/main.rt](src/main.rt) 中的 `ensures { result ≡ max x y }` 要求 `larger` 对任意两个 `u32` 输入都返回较大值。

[proofs/Lib.antt](proofs/Lib.antt) 将 `auto` 设为默认的证明策略。它根据 `if` 的两个分支证明这个条件。若 `x < y`，函数返回 `y`，否则返回 `x`。两种情况下，返回值都等于 `max x y`。

本例没有手写证明。删去 `Lib.antt` 后，Rattle 无法完成这项证明，构建会失败。

## 许可证

本示例采用 [WTFPL v2](LICENSE)。
