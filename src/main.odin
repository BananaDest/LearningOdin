package main

import "core:fmt"

main :: proc() {
	fmt.println("Hellope!")
	fmt.println('A')
	fmt.print("Foo")
	fmt.print("Bar")
	fmt.print("\nFooBar\n")
	fmt.println("'commas'")
	fmt.println("\"double quotes\"")
	fmt.println(1)
	x := 1.0
	y: int = 1.0
	fmt.println(x)
	fmt.println(y)
	fmt.println(typeid_of(type_of(x)))
	for i := 0; i < 10; i += 1 {
		fmt.println(i)
	}
	aa: [4]u8 = 0xFF
	ba: [4]u8 = 0x88
	#unroll for i in 0 ..< len(aa) {
		aa[i] ~= ba[i]
	}
	fmt.println(aa)
	fmt.println("-----------------------------SOA---------------------------")
	Vector3 :: struct {
		x, y, z: f32,
	}

	N :: 2
	v_aos: [N]Vector3
	v_aos[0].x = 1
	v_aos[0].y = 4
	v_aos[0].z = 9

	fmt.println(len(v_aos))
	fmt.println(v_aos[0])
	fmt.println(v_aos[0].x)
	fmt.println(&v_aos[0].x)

	v_aos[1] = {0, 3, 4}
	v_aos[1].x = 2
	fmt.println(v_aos[1])
	fmt.println(v_aos)

	v_soa: #soa[N]Vector3

	v_soa[0].x = 1
	v_soa[0].y = 4
	v_soa[0].z = 9


	// Same syntax as AOS and treat as if it was an array
	fmt.println(len(v_soa))
	fmt.println(v_soa[0])
	fmt.println(v_soa[0].x)
	fmt.println(&v_soa[0].x)
	v_soa[1] = {0, 3, 4}
	v_soa[1].x = 2
	fmt.println(v_soa[1])

	// Can use SOA syntax if necessary
	v_soa.x[0] = 1
	v_soa.y[0] = 4
	v_soa.z[0] = 9
	fmt.println(v_soa.x[0])

	// Same pointer addresses with both syntaxes
	assert(&v_soa[0].x == &v_soa.x[0])


	// Same fmt printing
	fmt.println(v_aos)
	fmt.println(v_soa)
	fmt.println("----------------------------------matrix------------------------------")
	a := matrix[2, 3]f32{
		2, 3, 1,
		4, 5, 0,
	}

	b := matrix[3, 2]f32{
		1, 2,
		3, 4,
		5, 6,
	}

	fmt.println("a", a)
	fmt.println("b", b)

	c := a * b
	#assert(type_of(c) == matrix[2, 2]f32)
	str := fmt.tprintln("c = a * b", c)
	fmt.println(str)

}

