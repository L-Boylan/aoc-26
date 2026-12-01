package main

import "core:os"
import "core:fmt"
import "core:strings"
import "core:strconv"

main :: proc(){
    data, err := os.read_entire_file("input.txt", context.allocator)
    defer delete(data)
    if err != nil {
        fmt.printf("failed to read file")
        return
    }

    s := string(data)
    nums : [dynamic]int

    for line in strings.split_lines_iterator(&s) {
        num, parsed := strconv.parse_int(line)
        if parsed {
            append(&nums, num)
        }
    }

    fmt.printf("parsed length: %v", len(nums))

    counts := make(map[int]int)

    for i in nums{
        for j in nums {
            if i == j {
                counts[i] += 1
            }
        }
    }

    count : int
    most : [dynamic]int
    least : [dynamic]int

    for key, value in counts {
        if value > 25 {
            count += 1
            fmt.printfln("id: %v appears %v times", key, value)
            append(&most, key)
        }
        if value < 9 {
            count += 1
            fmt.printfln("id: %v appears %v times", key, value)
            append(&least, key)
        }
    }

    fmt.printfln("%d ids appear more than twenty five in the list", count)

    mResult : int
    lResult : int
    for id in most {
        if mResult == 0 {
            mResult += id
        }
        else {
            mResult *= id
        }
    }

    for id in least {
        if lResult == 0 {
            lResult += id
        }
        else {
            lResult *= id
        }
    }

    fmt.printfln("Result: %v", mResult)
    fmt.printfln("Result: %v", lResult)

}