module {
  llvm.mlir.global private constant @__constant_xi8_4(7 : i8) {addr_space = 0 : i32, alignment = 64 : i64} : i8
  llvm.mlir.global private constant @__constant_xi8_3(6 : i8) {addr_space = 0 : i32, alignment = 64 : i64} : i8
  llvm.mlir.global private constant @__constant_xi8_2(5 : i8) {addr_space = 0 : i32, alignment = 64 : i64} : i8
  llvm.mlir.global private constant @__constant_xi8_1(4 : i8) {addr_space = 0 : i32, alignment = 64 : i64} : i8
  llvm.mlir.global private constant @__constant_xi8_0(3 : i8) {addr_space = 0 : i32, alignment = 64 : i64} : i8
  llvm.mlir.global private constant @__constant_xi8(2 : i8) {addr_space = 0 : i32, alignment = 64 : i64} : i8
  llvm.func @set_led(i64, !llvm.ptr) attributes {sym_visibility = "private"}
  llvm.func @main() -> i64 {
    %0 = llvm.mlir.constant(0 : index) : i64
    %1 = llvm.mlir.constant(1 : index) : i64
    %2 = llvm.mlir.zero : !llvm.ptr
    %3 = llvm.getelementptr %2[%1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %4 = llvm.ptrtoint %3 : !llvm.ptr to i64
    %5 = llvm.mlir.addressof @__constant_xi8 : !llvm.ptr
    %6 = llvm.getelementptr %5[0] : (!llvm.ptr) -> !llvm.ptr, i8
    %7 = llvm.mlir.constant(3735928559 : index) : i64
    %8 = llvm.inttoptr %7 : i64 to !llvm.ptr
    %9 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %10 = llvm.insertvalue %8, %9[0] : !llvm.struct<(ptr, ptr, i64)> 
    %11 = llvm.insertvalue %6, %10[1] : !llvm.struct<(ptr, ptr, i64)> 
    %12 = llvm.mlir.constant(0 : index) : i64
    %13 = llvm.insertvalue %12, %11[2] : !llvm.struct<(ptr, ptr, i64)> 
    %14 = llvm.mlir.constant(1 : index) : i64
    %15 = llvm.alloca %14 x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %16 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %17 = llvm.insertvalue %15, %16[0] : !llvm.struct<(ptr, ptr, i64)> 
    %18 = llvm.insertvalue %15, %17[1] : !llvm.struct<(ptr, ptr, i64)> 
    %19 = llvm.mlir.constant(0 : index) : i64
    %20 = llvm.insertvalue %19, %18[2] : !llvm.struct<(ptr, ptr, i64)> 
    %21 = llvm.mlir.constant(1 : index) : i64
    %22 = llvm.mlir.zero : !llvm.ptr
    %23 = llvm.getelementptr %22[1] : (!llvm.ptr) -> !llvm.ptr, i8
    %24 = llvm.ptrtoint %23 : !llvm.ptr to i64
    %25 = llvm.mul %21, %24 : i64
    %26 = llvm.extractvalue %13[1] : !llvm.struct<(ptr, ptr, i64)> 
    %27 = llvm.extractvalue %13[2] : !llvm.struct<(ptr, ptr, i64)> 
    %28 = llvm.getelementptr %26[%27] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %29 = llvm.extractvalue %20[1] : !llvm.struct<(ptr, ptr, i64)> 
    %30 = llvm.extractvalue %20[2] : !llvm.struct<(ptr, ptr, i64)> 
    %31 = llvm.getelementptr %29[%30] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    "llvm.intr.memcpy"(%31, %28, %25) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %32 = llvm.mlir.constant(1 : index) : i64
    %33 = llvm.alloca %32 x !llvm.struct<(ptr, ptr, i64)> : (i64) -> !llvm.ptr
    llvm.store %20, %33 : !llvm.struct<(ptr, ptr, i64)>, !llvm.ptr
    %34 = llvm.mlir.constant(0 : index) : i64
    %35 = llvm.mlir.poison : !llvm.struct<(i64, ptr)>
    %36 = llvm.insertvalue %34, %35[0] : !llvm.struct<(i64, ptr)> 
    %37 = llvm.insertvalue %33, %36[1] : !llvm.struct<(i64, ptr)> 
    %38 = llvm.extractvalue %37[0] : !llvm.struct<(i64, ptr)> 
    %39 = llvm.extractvalue %37[1] : !llvm.struct<(i64, ptr)> 
    llvm.call @set_led(%38, %39) : (i64, !llvm.ptr) -> ()
    %40 = llvm.mlir.constant(1 : index) : i64
    %41 = llvm.mlir.zero : !llvm.ptr
    %42 = llvm.getelementptr %41[%40] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %43 = llvm.ptrtoint %42 : !llvm.ptr to i64
    %44 = llvm.mlir.addressof @__constant_xi8_0 : !llvm.ptr
    %45 = llvm.getelementptr %44[0] : (!llvm.ptr) -> !llvm.ptr, i8
    %46 = llvm.mlir.constant(3735928559 : index) : i64
    %47 = llvm.inttoptr %46 : i64 to !llvm.ptr
    %48 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %49 = llvm.insertvalue %47, %48[0] : !llvm.struct<(ptr, ptr, i64)> 
    %50 = llvm.insertvalue %45, %49[1] : !llvm.struct<(ptr, ptr, i64)> 
    %51 = llvm.mlir.constant(0 : index) : i64
    %52 = llvm.insertvalue %51, %50[2] : !llvm.struct<(ptr, ptr, i64)> 
    %53 = llvm.mlir.constant(1 : index) : i64
    %54 = llvm.alloca %53 x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %55 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %56 = llvm.insertvalue %54, %55[0] : !llvm.struct<(ptr, ptr, i64)> 
    %57 = llvm.insertvalue %54, %56[1] : !llvm.struct<(ptr, ptr, i64)> 
    %58 = llvm.mlir.constant(0 : index) : i64
    %59 = llvm.insertvalue %58, %57[2] : !llvm.struct<(ptr, ptr, i64)> 
    %60 = llvm.mlir.constant(1 : index) : i64
    %61 = llvm.mlir.zero : !llvm.ptr
    %62 = llvm.getelementptr %61[1] : (!llvm.ptr) -> !llvm.ptr, i8
    %63 = llvm.ptrtoint %62 : !llvm.ptr to i64
    %64 = llvm.mul %60, %63 : i64
    %65 = llvm.extractvalue %52[1] : !llvm.struct<(ptr, ptr, i64)> 
    %66 = llvm.extractvalue %52[2] : !llvm.struct<(ptr, ptr, i64)> 
    %67 = llvm.getelementptr %65[%66] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %68 = llvm.extractvalue %59[1] : !llvm.struct<(ptr, ptr, i64)> 
    %69 = llvm.extractvalue %59[2] : !llvm.struct<(ptr, ptr, i64)> 
    %70 = llvm.getelementptr %68[%69] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    "llvm.intr.memcpy"(%70, %67, %64) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %71 = llvm.mlir.constant(1 : index) : i64
    %72 = llvm.alloca %71 x !llvm.struct<(ptr, ptr, i64)> : (i64) -> !llvm.ptr
    llvm.store %59, %72 : !llvm.struct<(ptr, ptr, i64)>, !llvm.ptr
    %73 = llvm.mlir.constant(0 : index) : i64
    %74 = llvm.mlir.poison : !llvm.struct<(i64, ptr)>
    %75 = llvm.insertvalue %73, %74[0] : !llvm.struct<(i64, ptr)> 
    %76 = llvm.insertvalue %72, %75[1] : !llvm.struct<(i64, ptr)> 
    %77 = llvm.extractvalue %76[0] : !llvm.struct<(i64, ptr)> 
    %78 = llvm.extractvalue %76[1] : !llvm.struct<(i64, ptr)> 
    llvm.call @set_led(%77, %78) : (i64, !llvm.ptr) -> ()
    %79 = llvm.mlir.constant(1 : index) : i64
    %80 = llvm.mlir.zero : !llvm.ptr
    %81 = llvm.getelementptr %80[%79] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %82 = llvm.ptrtoint %81 : !llvm.ptr to i64
    %83 = llvm.mlir.addressof @__constant_xi8_1 : !llvm.ptr
    %84 = llvm.getelementptr %83[0] : (!llvm.ptr) -> !llvm.ptr, i8
    %85 = llvm.mlir.constant(3735928559 : index) : i64
    %86 = llvm.inttoptr %85 : i64 to !llvm.ptr
    %87 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %88 = llvm.insertvalue %86, %87[0] : !llvm.struct<(ptr, ptr, i64)> 
    %89 = llvm.insertvalue %84, %88[1] : !llvm.struct<(ptr, ptr, i64)> 
    %90 = llvm.mlir.constant(0 : index) : i64
    %91 = llvm.insertvalue %90, %89[2] : !llvm.struct<(ptr, ptr, i64)> 
    %92 = llvm.mlir.constant(1 : index) : i64
    %93 = llvm.alloca %92 x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %94 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %95 = llvm.insertvalue %93, %94[0] : !llvm.struct<(ptr, ptr, i64)> 
    %96 = llvm.insertvalue %93, %95[1] : !llvm.struct<(ptr, ptr, i64)> 
    %97 = llvm.mlir.constant(0 : index) : i64
    %98 = llvm.insertvalue %97, %96[2] : !llvm.struct<(ptr, ptr, i64)> 
    %99 = llvm.mlir.constant(1 : index) : i64
    %100 = llvm.mlir.zero : !llvm.ptr
    %101 = llvm.getelementptr %100[1] : (!llvm.ptr) -> !llvm.ptr, i8
    %102 = llvm.ptrtoint %101 : !llvm.ptr to i64
    %103 = llvm.mul %99, %102 : i64
    %104 = llvm.extractvalue %91[1] : !llvm.struct<(ptr, ptr, i64)> 
    %105 = llvm.extractvalue %91[2] : !llvm.struct<(ptr, ptr, i64)> 
    %106 = llvm.getelementptr %104[%105] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %107 = llvm.extractvalue %98[1] : !llvm.struct<(ptr, ptr, i64)> 
    %108 = llvm.extractvalue %98[2] : !llvm.struct<(ptr, ptr, i64)> 
    %109 = llvm.getelementptr %107[%108] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    "llvm.intr.memcpy"(%109, %106, %103) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %110 = llvm.mlir.constant(1 : index) : i64
    %111 = llvm.alloca %110 x !llvm.struct<(ptr, ptr, i64)> : (i64) -> !llvm.ptr
    llvm.store %98, %111 : !llvm.struct<(ptr, ptr, i64)>, !llvm.ptr
    %112 = llvm.mlir.constant(0 : index) : i64
    %113 = llvm.mlir.poison : !llvm.struct<(i64, ptr)>
    %114 = llvm.insertvalue %112, %113[0] : !llvm.struct<(i64, ptr)> 
    %115 = llvm.insertvalue %111, %114[1] : !llvm.struct<(i64, ptr)> 
    %116 = llvm.extractvalue %115[0] : !llvm.struct<(i64, ptr)> 
    %117 = llvm.extractvalue %115[1] : !llvm.struct<(i64, ptr)> 
    llvm.call @set_led(%116, %117) : (i64, !llvm.ptr) -> ()
    %118 = llvm.mlir.constant(1 : index) : i64
    %119 = llvm.mlir.zero : !llvm.ptr
    %120 = llvm.getelementptr %119[%118] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %121 = llvm.ptrtoint %120 : !llvm.ptr to i64
    %122 = llvm.mlir.addressof @__constant_xi8_2 : !llvm.ptr
    %123 = llvm.getelementptr %122[0] : (!llvm.ptr) -> !llvm.ptr, i8
    %124 = llvm.mlir.constant(3735928559 : index) : i64
    %125 = llvm.inttoptr %124 : i64 to !llvm.ptr
    %126 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %127 = llvm.insertvalue %125, %126[0] : !llvm.struct<(ptr, ptr, i64)> 
    %128 = llvm.insertvalue %123, %127[1] : !llvm.struct<(ptr, ptr, i64)> 
    %129 = llvm.mlir.constant(0 : index) : i64
    %130 = llvm.insertvalue %129, %128[2] : !llvm.struct<(ptr, ptr, i64)> 
    %131 = llvm.mlir.constant(1 : index) : i64
    %132 = llvm.alloca %131 x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %133 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %134 = llvm.insertvalue %132, %133[0] : !llvm.struct<(ptr, ptr, i64)> 
    %135 = llvm.insertvalue %132, %134[1] : !llvm.struct<(ptr, ptr, i64)> 
    %136 = llvm.mlir.constant(0 : index) : i64
    %137 = llvm.insertvalue %136, %135[2] : !llvm.struct<(ptr, ptr, i64)> 
    %138 = llvm.mlir.constant(1 : index) : i64
    %139 = llvm.mlir.zero : !llvm.ptr
    %140 = llvm.getelementptr %139[1] : (!llvm.ptr) -> !llvm.ptr, i8
    %141 = llvm.ptrtoint %140 : !llvm.ptr to i64
    %142 = llvm.mul %138, %141 : i64
    %143 = llvm.extractvalue %130[1] : !llvm.struct<(ptr, ptr, i64)> 
    %144 = llvm.extractvalue %130[2] : !llvm.struct<(ptr, ptr, i64)> 
    %145 = llvm.getelementptr %143[%144] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %146 = llvm.extractvalue %137[1] : !llvm.struct<(ptr, ptr, i64)> 
    %147 = llvm.extractvalue %137[2] : !llvm.struct<(ptr, ptr, i64)> 
    %148 = llvm.getelementptr %146[%147] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    "llvm.intr.memcpy"(%148, %145, %142) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %149 = llvm.mlir.constant(1 : index) : i64
    %150 = llvm.alloca %149 x !llvm.struct<(ptr, ptr, i64)> : (i64) -> !llvm.ptr
    llvm.store %137, %150 : !llvm.struct<(ptr, ptr, i64)>, !llvm.ptr
    %151 = llvm.mlir.constant(0 : index) : i64
    %152 = llvm.mlir.poison : !llvm.struct<(i64, ptr)>
    %153 = llvm.insertvalue %151, %152[0] : !llvm.struct<(i64, ptr)> 
    %154 = llvm.insertvalue %150, %153[1] : !llvm.struct<(i64, ptr)> 
    %155 = llvm.extractvalue %154[0] : !llvm.struct<(i64, ptr)> 
    %156 = llvm.extractvalue %154[1] : !llvm.struct<(i64, ptr)> 
    llvm.call @set_led(%155, %156) : (i64, !llvm.ptr) -> ()
    %157 = llvm.mlir.constant(1 : index) : i64
    %158 = llvm.mlir.zero : !llvm.ptr
    %159 = llvm.getelementptr %158[%157] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %160 = llvm.ptrtoint %159 : !llvm.ptr to i64
    %161 = llvm.mlir.addressof @__constant_xi8_3 : !llvm.ptr
    %162 = llvm.getelementptr %161[0] : (!llvm.ptr) -> !llvm.ptr, i8
    %163 = llvm.mlir.constant(3735928559 : index) : i64
    %164 = llvm.inttoptr %163 : i64 to !llvm.ptr
    %165 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %166 = llvm.insertvalue %164, %165[0] : !llvm.struct<(ptr, ptr, i64)> 
    %167 = llvm.insertvalue %162, %166[1] : !llvm.struct<(ptr, ptr, i64)> 
    %168 = llvm.mlir.constant(0 : index) : i64
    %169 = llvm.insertvalue %168, %167[2] : !llvm.struct<(ptr, ptr, i64)> 
    %170 = llvm.mlir.constant(1 : index) : i64
    %171 = llvm.alloca %170 x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %172 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %173 = llvm.insertvalue %171, %172[0] : !llvm.struct<(ptr, ptr, i64)> 
    %174 = llvm.insertvalue %171, %173[1] : !llvm.struct<(ptr, ptr, i64)> 
    %175 = llvm.mlir.constant(0 : index) : i64
    %176 = llvm.insertvalue %175, %174[2] : !llvm.struct<(ptr, ptr, i64)> 
    %177 = llvm.mlir.constant(1 : index) : i64
    %178 = llvm.mlir.zero : !llvm.ptr
    %179 = llvm.getelementptr %178[1] : (!llvm.ptr) -> !llvm.ptr, i8
    %180 = llvm.ptrtoint %179 : !llvm.ptr to i64
    %181 = llvm.mul %177, %180 : i64
    %182 = llvm.extractvalue %169[1] : !llvm.struct<(ptr, ptr, i64)> 
    %183 = llvm.extractvalue %169[2] : !llvm.struct<(ptr, ptr, i64)> 
    %184 = llvm.getelementptr %182[%183] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %185 = llvm.extractvalue %176[1] : !llvm.struct<(ptr, ptr, i64)> 
    %186 = llvm.extractvalue %176[2] : !llvm.struct<(ptr, ptr, i64)> 
    %187 = llvm.getelementptr %185[%186] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    "llvm.intr.memcpy"(%187, %184, %181) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %188 = llvm.mlir.constant(1 : index) : i64
    %189 = llvm.alloca %188 x !llvm.struct<(ptr, ptr, i64)> : (i64) -> !llvm.ptr
    llvm.store %176, %189 : !llvm.struct<(ptr, ptr, i64)>, !llvm.ptr
    %190 = llvm.mlir.constant(0 : index) : i64
    %191 = llvm.mlir.poison : !llvm.struct<(i64, ptr)>
    %192 = llvm.insertvalue %190, %191[0] : !llvm.struct<(i64, ptr)> 
    %193 = llvm.insertvalue %189, %192[1] : !llvm.struct<(i64, ptr)> 
    %194 = llvm.extractvalue %193[0] : !llvm.struct<(i64, ptr)> 
    %195 = llvm.extractvalue %193[1] : !llvm.struct<(i64, ptr)> 
    llvm.call @set_led(%194, %195) : (i64, !llvm.ptr) -> ()
    %196 = llvm.mlir.constant(1 : index) : i64
    %197 = llvm.mlir.zero : !llvm.ptr
    %198 = llvm.getelementptr %197[%196] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %199 = llvm.ptrtoint %198 : !llvm.ptr to i64
    %200 = llvm.mlir.addressof @__constant_xi8_4 : !llvm.ptr
    %201 = llvm.getelementptr %200[0] : (!llvm.ptr) -> !llvm.ptr, i8
    %202 = llvm.mlir.constant(3735928559 : index) : i64
    %203 = llvm.inttoptr %202 : i64 to !llvm.ptr
    %204 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %205 = llvm.insertvalue %203, %204[0] : !llvm.struct<(ptr, ptr, i64)> 
    %206 = llvm.insertvalue %201, %205[1] : !llvm.struct<(ptr, ptr, i64)> 
    %207 = llvm.mlir.constant(0 : index) : i64
    %208 = llvm.insertvalue %207, %206[2] : !llvm.struct<(ptr, ptr, i64)> 
    %209 = llvm.mlir.constant(1 : index) : i64
    %210 = llvm.alloca %209 x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %211 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %212 = llvm.insertvalue %210, %211[0] : !llvm.struct<(ptr, ptr, i64)> 
    %213 = llvm.insertvalue %210, %212[1] : !llvm.struct<(ptr, ptr, i64)> 
    %214 = llvm.mlir.constant(0 : index) : i64
    %215 = llvm.insertvalue %214, %213[2] : !llvm.struct<(ptr, ptr, i64)> 
    %216 = llvm.mlir.constant(1 : index) : i64
    %217 = llvm.mlir.zero : !llvm.ptr
    %218 = llvm.getelementptr %217[1] : (!llvm.ptr) -> !llvm.ptr, i8
    %219 = llvm.ptrtoint %218 : !llvm.ptr to i64
    %220 = llvm.mul %216, %219 : i64
    %221 = llvm.extractvalue %208[1] : !llvm.struct<(ptr, ptr, i64)> 
    %222 = llvm.extractvalue %208[2] : !llvm.struct<(ptr, ptr, i64)> 
    %223 = llvm.getelementptr %221[%222] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %224 = llvm.extractvalue %215[1] : !llvm.struct<(ptr, ptr, i64)> 
    %225 = llvm.extractvalue %215[2] : !llvm.struct<(ptr, ptr, i64)> 
    %226 = llvm.getelementptr %224[%225] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    "llvm.intr.memcpy"(%226, %223, %220) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %227 = llvm.mlir.constant(1 : index) : i64
    %228 = llvm.alloca %227 x !llvm.struct<(ptr, ptr, i64)> : (i64) -> !llvm.ptr
    llvm.store %215, %228 : !llvm.struct<(ptr, ptr, i64)>, !llvm.ptr
    %229 = llvm.mlir.constant(0 : index) : i64
    %230 = llvm.mlir.poison : !llvm.struct<(i64, ptr)>
    %231 = llvm.insertvalue %229, %230[0] : !llvm.struct<(i64, ptr)> 
    %232 = llvm.insertvalue %228, %231[1] : !llvm.struct<(i64, ptr)> 
    %233 = llvm.extractvalue %232[0] : !llvm.struct<(i64, ptr)> 
    %234 = llvm.extractvalue %232[1] : !llvm.struct<(i64, ptr)> 
    llvm.call @set_led(%233, %234) : (i64, !llvm.ptr) -> ()
    llvm.return %0 : i64
  }
}

