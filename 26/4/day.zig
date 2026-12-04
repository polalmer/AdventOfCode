const std = @import("std");
const help = @import("Commons").help;

pub fn four(common: help.CommonWrapper) !void{
    var lineItr = try help.getFileIterator("\n", "4", &common);
    if(common.runTaskOne) try taskOne(&lineItr, common.alloc) else try taskTwo(&lineItr, common.alloc);
}

fn taskOne(lineItr:*help.StrIterator, alloc:std.mem.Allocator)!void{
    var result:usize = 0;
    while(lineItr.next())|line|{
        result += try findPrintInstruction(alloc, line);
    }
    std.log.info("Result:{d}", .{result});

}

fn taskTwo(lineItr:*help.StrIterator, alloc: std.mem.Allocator)!void{
    var long:std.ArrayList(u8) = .empty;
    while(lineItr.next())|line|{
        try long.appendSlice(alloc, line);
    }

    const result = try findPrintInstruction(alloc, long.items);
    std.log.info("result:{d}", .{result});
}

fn findPrintInstruction(alloc:std.mem.Allocator, barCode:[]const u8) !usize{
    for(1..barCode.len)|i|{
        var cpy:std.ArrayList(u8) = .empty;
        try cpy.appendSlice(alloc, barCode[0..i]);

        const pattern = cpy.items;
        if(!checkPattern(pattern, barCode)) continue;
        std.log.info("pattern:{s} len:{d}",.{pattern, pattern.len});
        return pattern.len;
    }

    std.log.info("pattern:{s} len:{d}",.{barCode, barCode.len});
    return barCode.len;
}

fn checkPattern(pattern:[]u8, barCode:[]const u8) bool{
    std.log.debug("Check:{s}", .{pattern});
    var start:usize = 0;
    while(start < barCode.len):(start += pattern.len){
        for(pattern,0..)|char,i|{
            if(start+i == barCode.len) return true;
            const compare = barCode[start+i];
            if(char != '?'){
                if(compare == '?') continue;
                if(compare != char) return false;
            }
            else{
                if(compare == '?') continue;
                pattern[i] = compare;
                if(checkPattern(pattern, barCode)) return true;
            }
        }
    }

    return true;
}
