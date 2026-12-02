const std = @import("std");
const help = @import("Commons").help;

pub fn two(common: help.CommonWrapper) !void{
    var lineItr = try help.getFileIterator("\n", "2", &common);
    if(common.runTaskOne) try taskOne(&lineItr, common.alloc) else try taskTwo(&lineItr, common.alloc);
}

fn taskOne(lineItr:*help.StrIterator, alloc:std.mem.Allocator)!void{
    _ = alloc;
    while(lineItr.next())|programm|{
        std.log.debug("{s}",.{programm});
        var distance:usize = 0;
        var current:u8 = 'r';
        for(programm)|next|{
            const calc = getDistanceToNext(current, next);
            std.log.debug("travel:{d}", .{calc});
            distance += calc;
            current = next;

        }
        std.log.debug("distance:{d}", .{distance});
    }
}

fn taskTwo(lineItr:*help.StrIterator, alloc: std.mem.Allocator)!void{
    _ = .{lineItr, alloc};
}

fn getDistanceToNext(current:u8, next:u8) usize{
    const curVal = getPos(current);
    const nxtVal = getPos(next);

    if(curVal < nxtVal){
        return nxtVal - curVal;
    }
    else if(curVal > nxtVal){
        return 6 - (curVal - nxtVal);
    }
    else{
        return 6;
    }
}

fn getPos(char:u8) usize{
    return switch(char){
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        else => 5,
    };
}
