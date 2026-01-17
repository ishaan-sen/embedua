module {
  llvm.mlir.global private constant @__constant_5xf64(dense<[5.000000e-01, 1.000000e+00, 2.000000e+00, 1.000000e+00, 5.000000e-01]> : tensor<5xf64>) {addr_space = 0 : i32, alignment = 64 : i64} : !llvm.array<5 x f64>
  llvm.mlir.global private constant @__constant_xi1_0(false) {addr_space = 0 : i32, alignment = 64 : i64} : i1
  llvm.mlir.global private constant @__constant_xi1(true) {addr_space = 0 : i32, alignment = 64 : i64} : i1
  llvm.func @blink_once(%arg0: f64) {
    %0 = llvm.mlir.addressof @__constant_xi1_0 : !llvm.ptr
    %1 = llvm.mlir.constant(3735928559 : index) : i64
    %2 = llvm.mlir.addressof @__constant_xi1 : !llvm.ptr
    %3 = llvm.mlir.constant(0 : index) : i64
    %4 = llvm.mlir.constant(1 : index) : i64
    %5 = llvm.alloca %4 x f64 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    llvm.store %arg0, %5 : f64, !llvm.ptr
    %6 = llvm.inttoptr %1 : i64 to !llvm.ptr
    llvm.call @_SetLED__tbool(%6, %2, %3) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.call @_DelaySeconds__tf64(%5, %5, %3) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %7 = llvm.inttoptr %1 : i64 to !llvm.ptr
    llvm.call @_SetLED__tbool(%7, %0, %3) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.call @_DelaySeconds__tf64(%5, %5, %3) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.return
  }
  llvm.func @_set_led(i8) attributes {sym_visibility = "private"}
  llvm.func @_SetLED__tbool(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64) {
    %0 = llvm.getelementptr %arg1[%arg2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
    %1 = llvm.load %0 : !llvm.ptr -> i1
    %2 = llvm.zext %1 : i1 to i8
    llvm.call @_set_led(%2) : (i8) -> ()
    llvm.return
  }
  llvm.func @delay_seconds(f64) attributes {sym_visibility = "private"}
  llvm.func @_DelaySeconds__tf64(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64) {
    %0 = llvm.getelementptr %arg1[%arg2] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %1 = llvm.load %0 : !llvm.ptr -> f64
    llvm.call @delay_seconds(%1) : (f64) -> ()
    llvm.return
  }
  llvm.func @_BlinkOnce__tf64(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64) {
    %0 = llvm.mlir.addressof @__constant_xi1_0 : !llvm.ptr
    %1 = llvm.mlir.constant(0 : index) : i64
    %2 = llvm.mlir.constant(3735928559 : index) : i64
    %3 = llvm.mlir.addressof @__constant_xi1 : !llvm.ptr
    %4 = llvm.inttoptr %2 : i64 to !llvm.ptr
    llvm.call @_SetLED__tbool(%4, %3, %1) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.call @_DelaySeconds__tf64(%arg0, %arg1, %arg2) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %5 = llvm.inttoptr %2 : i64 to !llvm.ptr
    llvm.call @_SetLED__tbool(%5, %0, %1) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.call @_DelaySeconds__tf64(%arg0, %arg1, %arg2) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.return
  }
  llvm.func @main() -> i64 {
    %0 = llvm.mlir.constant(3735928559 : index) : i64
    %1 = llvm.mlir.addressof @__constant_5xf64 : !llvm.ptr
    %2 = llvm.mlir.constant(0 : index) : i64
    %3 = llvm.mlir.constant(5 : index) : i64
    %4 = llvm.mlir.constant(1 : index) : i64
    %5 = llvm.getelementptr %1[0, 0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<5 x f64>
    %6 = llvm.inttoptr %0 : i64 to !llvm.ptr
    llvm.br ^bb1(%2 : i64)
  ^bb1(%7: i64):  // 2 preds: ^bb0, ^bb2
    %8 = llvm.icmp "slt" %7, %3 : i64
    llvm.cond_br %8, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    llvm.call @_BlinkOnce__tf64(%6, %5, %7) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %9 = llvm.add %7, %4 : i64
    llvm.br ^bb1(%9 : i64)
  ^bb3:  // pred: ^bb1
    llvm.return %2 : i64
  }
}

