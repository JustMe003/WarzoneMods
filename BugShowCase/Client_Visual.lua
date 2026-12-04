local function createRectangle(r)
    r = r * math.pi * 2;
    local vs = {{-100, -100}, {-100, 100}, {100, -100}, {100, 100}};
    local rect = {};
    for _, v in ipairs(vs) do
        table.insert(rect, {
            v[1] * math.cos(r) - v[2] * math.sin(r),
            v[1] * math.sin(r) + v[2] * math.cos(r)
        })
    end
    return rect;
end

local function createAnimation(numFrames)
    local frames = {};
    for i = 0, 1, 1 / (numFrames - 1) do
        table.insert(frames, {
            t = i;
            Vertices = createRectangle(i);
            Colors = {"#FF0000", "#00FF00", "#0000FF", "#000000"}
        });
    end
    print(string.format("Using %d frames", #frames));
    return frames
end

---Client_Visual
---@param game GameClientHook
---@param order GameOrder
---@param visual Visual
function Client_Visual(game, order, visual)
    visual.SetTriangles({1, 2, 3, 2, 3, 4})
        .SetAnchorPoint(400, 400)
        .SetFrames(createAnimation(17))
        .SetDuration(4000)
        -- .SetVertices(g:GetVertices())
        -- .SetColors(g:GetColors());

end
