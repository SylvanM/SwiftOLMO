# SwiftOLMO

Hi! This is a Swift implementation of the OLMO2-1B LLM, purely for educational and fun purposes. The intention is to learn how to run these models locally starting
with a relatively simple model, and then maybe later we'll build some code for running more advanced open-weight models.

This uses Apple's MLX framework for ML-specific array operations.

None of the code or text in this repository was written by AI. This is an artistic, educational, and aesthetic endeavor, not necessarily a practical one.

Helpful MLX docs here:

 - https://www.swift.org/blog/mlx-swift/
 - https://swiftpackageindex.com/ml-explore/mlx-swift/main/documentation/mlx

  Please add this stuff to your `.gitignore`:
  
```
xcuserdata/
.DS_Store
build/
DerivedData/
weights/
```

Eventually, once we download the weights to the model and agree on the path, we'll also ignore those as well.

## Organization

The actual functionality of LLMs or whatever is in the `OlmoKit` library which is a helper library for this project, and I'm anticipating everything we do will mostly go in there, since that's what's easily testable, then we just call all of it from the wrapper that is `SwiftOLMO`.
