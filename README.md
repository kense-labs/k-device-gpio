# k-device-gpio

K1126 · 通用引脚抽象 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

通用引脚（GPIO）控制器抽象，强制引脚为输出模式且设备在线方允许写入高/低电平，阻止误写输入引脚。

## 架构与安装

根门面 [`device_gpio.k`](device_gpio.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_gpio;`：

```sh
k add kense-labs/k-device-gpio --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_gpio.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：引脚编号 0..4、方向（输入/输出）、在位标志与目标电平共 32 组写电平校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
