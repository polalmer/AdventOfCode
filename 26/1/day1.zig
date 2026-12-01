const std = @import("std");
const help = @import("Commons").help;

pub fn one(common: help.CommonWrapper) !void{
    var lineItr = try help.getFileIterator("\n", "1", &common);
    if(common.runTaskOne) try taskOne(&lineItr, common.alloc) else try taskTwo(&lineItr, common.alloc);
}

const Crate = struct{
    id:u16,
    count:u16 = 1
};

fn greaterThan(context: void, this:Crate, other:Crate) bool{
    _ = context;
    return this.count > other.count;
}

fn lessThan(context: void, this:Crate, other:Crate) bool{
    _ = context;
    return this.count < other.count;
}

fn taskOne(lineItr:*help.StrIterator, alloc:std.mem.Allocator)!void{
    const list = try getCrateList(lineItr, alloc);

    //find three most commom ids
    std.mem.sort(Crate, list, {}, greaterThan);
    var result:u32 = 1;
    for(0..3)|index|{
        const item = list[index];
        std.log.debug("Item{d}: {d}", .{item.id, item.count});
        result *= @as(u32, item.id);
    }
    std.log.debug("result {d}", .{result});
}

fn taskTwo(lineItr:*help.StrIterator, alloc: std.mem.Allocator)!void{
    const list = try getCrateList(lineItr, alloc);

    //find three most commom ids
    std.mem.sort(Crate, list, {}, lessThan);
    var result:u32 = 1;
    for(0..3)|index|{
        const item = list[index];
        std.log.debug("Item{d}: {d}", .{item.id, item.count});
        result *= @as(u32, item.id);
    }
    std.log.debug("result {d}", .{result});
}

fn getCrateList(lineItr:*help.StrIterator, alloc: std.mem.Allocator) ![]Crate{
    var list:std.ArrayList(Crate) = .empty;
    while(lineItr.next())|line|{
        const num = try std.fmt.parseInt(u16, line, 10);
        const index = findCrateById(list.items, num);
        if(index)|found|{
           list.items[found].count += 1;
        }
        else{
            try list.append(alloc, Crate{.id = num});
        }
    }
    return list.items;
}

fn findCrateById(list:[]Crate, num:u16) ?usize{
    for(list, 0..)|item, index|{
        if(item.id == num) return index;
    }
    return null;
}

