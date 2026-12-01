const std = @import("std");
const help = @import("Commons").help;

pub fn one(common: help.CommonWrapper) !void{
    var lineItr = try help.getFileIterator("\n", "1", &common);
    if(common.runTaskOne) try taskOne(&lineItr) else try taskTwo(&lineItr);
}

fn taskOne(lineItr:*help.StrIterator)!void{
    _ = lineItr;
}

fn taskTwo(lineItr:*help.StrIterator)!void{
    _ = lineItr;
}
