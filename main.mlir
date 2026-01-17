module {
  llvm.mlir.global private constant @__constant_1xf64(dense<1.000000e-03> : tensor<1xf64>) {addr_space = 0 : i32, alignment = 64 : i64} : !llvm.array<1 x f64>
  llvm.mlir.global private constant @__constant_xf64(1.000000e-03 : f64) {addr_space = 0 : i32, alignment = 64 : i64} : f64
  llvm.mlir.global private constant @__constant_81xf64(dense<[1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.500000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 1.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03, 2.000000e-03]> : tensor<81xf64>) {addr_space = 0 : i32, alignment = 64 : i64} : !llvm.array<81 x f64>
  llvm.func @generate_pwm(f64) attributes {sym_visibility = "private"}
  llvm.func @_GeneratePWM__tf64(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64) {
    %0 = llvm.getelementptr %arg1[%arg2] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %1 = llvm.load %0 : !llvm.ptr -> f64
    llvm.call @generate_pwm(%1) : (f64) -> ()
    llvm.return
  }
  llvm.func @main() -> i64 {
    %0 = llvm.mlir.addressof @__constant_81xf64 : !llvm.ptr
    %1 = llvm.mlir.constant(1.000000e-03 : f64) : f64
    %2 = llvm.mlir.constant(81 : index) : i64
    %3 = llvm.mlir.constant(1 : index) : i64
    %4 = llvm.mlir.constant(0 : index) : i64
    %5 = llvm.getelementptr %0[0, 0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<81 x f64>
    %6 = llvm.alloca %2 x f64 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    llvm.br ^bb1(%4 : i64)
  ^bb1(%7: i64):  // 2 preds: ^bb0, ^bb2
    %8 = llvm.icmp "slt" %7, %2 : i64
    llvm.cond_br %8, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %9 = llvm.getelementptr inbounds|nuw %5[%7] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %10 = llvm.load %9 : !llvm.ptr -> f64
    %11 = llvm.fsub %10, %1 : f64
    %12 = llvm.getelementptr inbounds|nuw %6[%7] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %11, %12 : f64, !llvm.ptr
    %13 = llvm.add %7, %3 : i64
    llvm.br ^bb1(%13 : i64)
  ^bb3:  // pred: ^bb1
    llvm.br ^bb4(%4 : i64)
  ^bb4(%14: i64):  // 2 preds: ^bb3, ^bb5
    %15 = llvm.icmp "slt" %14, %2 : i64
    llvm.cond_br %15, ^bb5, ^bb6
  ^bb5:  // pred: ^bb4
    llvm.call @_GeneratePWM__tf64(%6, %6, %14) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %16 = llvm.add %14, %3 : i64
    llvm.br ^bb4(%16 : i64)
  ^bb6:  // pred: ^bb4
    llvm.return %4 : i64
  }
}

