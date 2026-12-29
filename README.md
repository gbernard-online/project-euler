## project-euler

[![euler.webp](euler.webp)](https://projecteuler.net)  
[![progress](https://projecteuler.net/profile/gbernard.png)](https://projecteuler.net/progress)

### usage

```bash
$ julia --project=. --eval='using Pkg; Pkg.instantiate()'
|...|

$ julia euler.jl
project-euler@0.0.1
-
https://projecteuler.net/problem=1
(Int64, 1000, 233168)
-
https://projecteuler.net/problem=2
(Int64, 4000000, 4613732)
|...|

$ julia --project=. --eval='using Pkg; Pkg.test()'
|...|
     Testing Running tests...
project-euler@0.0.1
-
https://projecteuler.net/problem=1
  0.003507 seconds (5.39 k allocations: 276.016 KiB, 98.56% compilation time)
  0.000020 seconds (21 allocations: 944 bytes)
  0.000003 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.003840 seconds (18.40 k allocations: 1.040 MiB, 99.58% compilation time)
Test Summary: | Pass  Total  Time
test_solution |   11     11  0.0s
-
https://projecteuler.net/problem=2
  0.000008 seconds (12 allocations: 480 bytes)
  0.000009 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000003 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.000002 seconds (21 allocations: 944 bytes)
  0.004699 seconds (26.81 k allocations: 1.436 MiB, 99.61% compilation time)
Test Summary: | Pass  Total  Time
test_solution |   12     12  0.0s
     Testing project-euler tests passed 
|...|

$ julia --eval='import Pkg; Pkg.add("JuliaFormatter")'
|...|

$ julia --module=JuliaFormatter --check --verbose euler.jl src/ test/
|...|

$ rm --verbose Manifest.toml
removed 'Manifest.toml'
```

> MIT License  
> ghislain.bernard@gmail.com
