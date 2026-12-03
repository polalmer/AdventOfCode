const std = @import("std");
const help = @import("Commons").help;

pub fn three(common: help.CommonWrapper) !void{
    var lineItr = try help.getFileIterator("\n", "3", &common);
    if(common.runTaskOne) try taskOne(&lineItr, common.alloc) else try taskTwo(&lineItr, common.alloc);
}

fn taskOne(lineItr:*help.StrIterator, alloc:std.mem.Allocator)!void{
    const map = try readMap(alloc, lineItr);

    //fugly
    var count:usize = 0;
    for(0..map.len)|y|{
        const line = map[y];
        for(0..line.len)|checkEntryIndex|{
            const x = line[checkEntryIndex];
            std.log.debug("{d}/{d}", .{x, y});
            //check all possible squares right of the current one
            for(checkEntryIndex..line.len)|nextIndex|{
                const distance = line[nextIndex] - x;
                //skip if outside
                if((y + distance) >= map.len) continue;
                const checkLine = map[y+distance];
                var foundC3 = false;
                var foundC4 = false;
                for(checkLine)|entry|{
                    if(x == entry){
                        foundC3 = true;
                    }
                    else if(line[nextIndex] == entry){
                        foundC4 = true;
                    }
                }
                if(foundC3 and foundC4){
                    count += 1;
                }
            }
        }
    }

    std.log.debug("Result {d}", .{count});
}

fn taskTwo(lineItr:*help.StrIterator, alloc: std.mem.Allocator)!void{
    const map = try readMap(alloc, lineItr);

    var count:usize = 0;

    for(0..map.len)|y|{
        const line = map[y];
        for(0..line.len)|checkEntryIndex|{
            const x = line[checkEntryIndex];
            count += findSquares(x,y, &map);
        }
    }

    std.log.debug("Result {d}", .{count});
}

fn findSquares(x:usize, y:usize, map:*const[][]usize) usize{
    var found:usize = 0;
    for(y..map.*.len)|possible_y|{
        const line = map.*[possible_y];
        for(0..line.len)|possibleXIndex|{
            const possible_x = line[possibleXIndex];
            //ignore if rightcorner is below or left of the start x,y
            if(possible_x <= x) continue;
            
            //find other two corners
            const _i = help._i64;
            if(!corner3Exists(.{_i(x),_i(y)}, .{_i(possible_x), _i(possible_y)},map)) continue;
            if(!corner4Exists(.{_i(x),_i(y)}, .{_i(possible_x), _i(possible_y)},map)) continue;
            found += 1;
        }
    }

    return found;
}

const Corner = @Vector(2, i64);

fn corner3Exists(start:Corner, other:Corner, map:*const[][]usize) bool{
    const y = other[1] + (other[0] - start[0]);
    if(y >= map.*.len) return false;
    const x = other[0] - (other[1] - start[1]);
    if(x < 0) return false;
    for(map.*[help._u64(y)])|check|{
        if(check == x)  return true;
    }
    return false;
}

fn corner4Exists(start:Corner, other:Corner, map:*const[][]usize) bool{
    const y = start[1] + (other[0] - start[0]);
    if(y >= map.*.len) return false;
    const x = start[0] - (other[1] - start[1]);
    if(x < 0) return false;
    for(map.*[help._u64(y)])|check|{
        if(check == x)  return true;
    }
    return false;
}

fn readMap(alloc:std.mem.Allocator, lineItr:*help.StrIterator) ![][]usize{
    var map:std.ArrayList([]usize) = .empty;
    while(lineItr.next())|line|{
        var newLine:std.ArrayList(usize) = .empty;
        for(0..line.len)|index|{
            if(line[index] != '#') continue;
            try newLine.append(alloc, index);
        }
        try map.append(alloc, newLine.items);
    }
    return map.items;
}
