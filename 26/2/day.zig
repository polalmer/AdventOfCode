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
    while(lineItr.next())|readonly|{
        const programm = try sort(alloc, readonly);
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

fn sort(alloc:std.mem.Allocator, programm:[]const u8) ![]u8{
    var sortedList:std.ArrayList(u8) = .empty;
    //find the next longest hop and take all of them
    var current:?u8 = null;
    while(findNextChar(programm, current, sortedList.items))|next|{
        const count = countOccurence(programm, next);
        try sortedList.appendNTimes(alloc, next, count);
        current = next;
    }
    return sortedList.items;
}

fn findNextChar(programm:[]const u8, current:?u8, sorted:[]u8) ?u8{
    if(current)|parsed|{
        var found:?u8 = null;
        for(programm)|char|{
            if(countOccurence(sorted, char) != 0)continue;
            if(found == null){
                found = char;
                continue;
            }
            else{
                if(getDistanceToNext(parsed, char) > getDistanceToNext(parsed, found.?)){
                    found = char;
                }
            }
        }
        return found;
    }
    else{
        return 'r';
    }
}

fn countOccurence(programm:[]const u8, search:u8)usize{
    var count:usize = 0;
    for(programm)|char|{
        if(char == search) count += 1;
    }
    return count;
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
