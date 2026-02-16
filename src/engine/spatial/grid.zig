const std = @import("std");

// ? Grid's Cells Types
/// Lists all grid types available for the Grid Data Type.
/// 
/// This Enum helps you determine the kind of cell which will be used
/// when you create a grid. It'll even determine the maths followed 
/// to display the grid on the environment.
pub const Topology = enum {
    square,
    hex,
};

// ! Grid's Error Types
/// Lists all error that can raise while using this Data Type.
pub const GridError = error{
    XOutOfBounds,
    ZOutOfBounds,
    YOutOfBounds,
};

// * Grid's Initialization Parameter Structure
/// Organizes all parameters needed to initialize a grid.
pub const GridConfig = struct {
    // Grid's Width / X Axis
    width: usize,
    // Grid's Depth / Z Axis
    depth: usize,
    // Grid's Height / Y Axis
    height: usize,
    // Grid's Cells Size
    size: usize,
    // Grid's Cells Size
    kind: Topology,
};

/// Represents a 3D grid stored as a contiguous flat array.
/// 
/// This data type creates a grid in memory, allows you to render it,
/// and let's you set custom parameters for its properties.
/// 
/// Real coordinates and render coordinates are calculated via 
/// internal math procedures.
pub fn Grid() type {
    // * Data
    return struct {
        width: usize,                   // Grid's width
        depth: usize,                   // Grid's depth
        height: usize,                  // Grid's height
        size: usize,                    // Grid's cells size
        kind: Topology,                 // Grid's cells type
        allocator: std.mem.Allocator,   // Grid's memory allocator
        cells: []u8,                    // Total amount of cells

        // * Initialization
        /// Allocates and initializes a grid with the specified dimensions.
        pub fn init(allocator: std.mem.Allocator, config: GridConfig) !@This() {
            const total: usize = config.width * config.depth * config.height;

            return .{
                .width = config.width,
                .depth = config.depth,
                .height = config.height,
                .size = config.size,
                .kind = config.kind,
                .allocator = allocator,
                .cells = try allocator.alloc(u8, total)
            };
        }

        // * Free Memory
        /// Frees the memory currently being used by the grid
        pub fn deinit(self:*@This()) void {
            self.allocator.free(self.cells);
        }

        // * _Index_
        /// Returns the index which is associated to a certain 
        /// location in a space.
        /// 
        /// Displacement goes like this {
        ///     X => parameter.x,
        ///     Z => parameter.z * Grid's Width(X)
        ///     Y => parameter.y * Grid's Width(X) * Grid's Depth(Z)
        /// }
        fn index(self:*@This(), x: usize, z: usize, y: usize) !usize{
            if (x >= self.width) return GridError.XOutOfBounds;
            if (z >= self.depth) return GridError.ZOutOfBounds;
            if (y >= self.height) return GridError.YOutOfBounds;

            return x + (z * self.width) + (y * self.width * self.depth);
        }

        // * Set Entity at XYZ Location
        pub fn setAt(self:*@This(),) !void{

        }

        // * Get Entity at XYZ Location
        pub fn getAt(self:*@This(),) !void{

        }
    };
}

