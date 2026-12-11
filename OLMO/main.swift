import Foundation
import MLX
import MLXRandom

let r = MLXRandom.normal([2])
print(r)

let a = MLXArray(0..<6, [3, 2])
print(a)

let b = a + r
print(b)

matmul(<#T##a: MLXArray##MLXArray#>, <#T##b: MLXArray##MLXArray#>, stream: .)
