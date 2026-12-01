# iospec-bench

A speed test for local models on Apple silicon Macs. It times a model you already have in Ollama and tells you whether anything on the Mac (swap, heat, another model, low power mode) could have changed the numbers.

```sh
brew tap IOSpec/benchmark https://github.com/IOSpec/benchmark
brew install iospec-bench
```

```sh
iospec-bench --list
iospec-bench --model qwen3.5:9b
```

It never downloads a model and nothing leaves your Mac. Needs macOS 26 and Ollama.

The [IOSpec app](https://iospec.app) runs the same test, plus charts and a 3 minute test that shows a Mac slowing as it heats up.
