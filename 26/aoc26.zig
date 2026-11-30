const std = @import("std");
const days = @import("days.zig");

const help = @import("../common/helper.zig");

pub fn main(init:std.process.Init)!void{
    var args_iter = try init.minimal.args.iterateAllocator(init.gpa);
    defer args_iter.deinit();

    //The first argument is the executable path.
    _ = args_iter.next();

    //ask if example or real
    const io = init.io;
    var buffer:[1024]u8 = undefined;

    var writer = std.Io.File.stdout().writer(io, &buffer);
    var reader = std.Io.File.stdin().reader(io, &buffer);

    const stdout = &writer.interface;
    const stdin = &reader.interface;

    //todo read userInput
    const useExample = try help.askYesOrNo(stdout, stdin, "Use example"); 
    const taskOne = try help.askYesOrNo(stdout, stdin, "Run task one");

    const commons = help.CommonWrapper{
        .useExample = useExample,
        .runTaskOne = taskOne,
        .io = io,
        .alloc = init.arena.allocator()
    };

    if(args_iter.next())|dayArg|{
        switch(help.getDay(dayArg)){
            1 => try days.one(commons),
            //2 => try days.two(commons), 
            //3 => try days.three(commons),
            //4 => try days.four(commons),
            //5 => try days.five(commons),
            //6 => try days.six(commons),
            //7 => try days.seven(commons),
            //8 => try days.eight(commons),
            //9 => try days.nine(commons),
            //10 => try days.ten(commons),
            else => return
        }
    }
}

