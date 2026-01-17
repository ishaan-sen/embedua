module {
  llvm.mlir.global private constant @__constant_xi1(true) {addr_space = 0 : i32, alignment = 64 : i64} : i1
  llvm.mlir.global private constant @__constant_8xi1(dense<true> : tensor<8xi1>) {addr_space = 0 : i32, alignment = 64 : i64} : !llvm.array<8 x i1>
  llvm.mlir.global private constant @__constant_8xi16(dense<[1500, 1750, 2000, 1750, 1500, 1250, 1000, 1250]> : tensor<8xi16>) {addr_space = 0 : i32, alignment = 64 : i64} : !llvm.array<8 x i16>
  llvm.func @uiua_main() {
    %0 = llvm.mlir.addressof @__constant_xi1 : !llvm.ptr
    %1 = llvm.mlir.constant(3735928559 : index) : i64
    %2 = llvm.mlir.addressof @__constant_8xi16 : !llvm.ptr
    %3 = llvm.mlir.constant(0 : index) : i64
    %4 = llvm.mlir.constant(8 : index) : i64
    %5 = llvm.mlir.constant(1 : index) : i64
    %6 = llvm.getelementptr %2[0, 0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<8 x i16>
    %7 = llvm.inttoptr %1 : i64 to !llvm.ptr
    llvm.call @_ServoInit__() : () -> ()
    llvm.br ^bb1(%3 : i64)
  ^bb1(%8: i64):  // 2 preds: ^bb0, ^bb2
    %9 = llvm.icmp "slt" %8, %4 : i64
    llvm.cond_br %9, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %10 = llvm.inttoptr %1 : i64 to !llvm.ptr
    llvm.call @_ServoHold__tbool_tu16(%10, %0, %3, %7, %6, %8) : (!llvm.ptr, !llvm.ptr, i64, !llvm.ptr, !llvm.ptr, i64) -> ()
    %11 = llvm.add %8, %5 : i64
    llvm.br ^bb1(%11 : i64)
  ^bb3:  // pred: ^bb1
    llvm.return
  }
  llvm.func @servo_init() attributes {sym_visibility = "private"}
  llvm.func @_ServoInit__() {
    llvm.call @servo_init() : () -> ()
    llvm.return
  }
  llvm.func @servo_set(i16) attributes {sym_visibility = "private"}
  llvm.func @_ServoSet__tu16(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64) {
    %0 = llvm.getelementptr %arg1[%arg2] : (!llvm.ptr, i64) -> !llvm.ptr, i16
    %1 = llvm.load %0 : !llvm.ptr -> i16
    llvm.call @servo_set(%1) : (i16) -> ()
    llvm.return
  }
  llvm.func @delay(f64) attributes {sym_visibility = "private"}
  llvm.func @_Delay__tbool(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64) {
    %0 = llvm.getelementptr %arg1[%arg2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
    %1 = llvm.load %0 : !llvm.ptr -> i1
    %2 = llvm.uitofp %1 : i1 to f64
    llvm.call @delay(%2) : (f64) -> ()
    llvm.return
  }
  llvm.func @_ServoHold__tbool_tu16(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64, %arg3: !llvm.ptr, %arg4: !llvm.ptr, %arg5: i64) {
    llvm.call @_ServoSet__tu16(%arg3, %arg4, %arg5) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.call @_Delay__tbool(%arg0, %arg1, %arg2) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    llvm.return
  }
}

