# k-time-tz

K 语言的时区数据库库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取 TZif 第一段的显式 32 位 Unix 时间转换记录；超范围返回失败。未解析 64 位扩展、闰秒或未来 POSIX 规则。

## 使用

```k
import time_tz from "kense-labs/k-time-tz@main";
```

[实际接口](time_tz.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为构造一条冬夏令时切换，枚举 -8..7 秒与 0..1 两种类型索引。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
