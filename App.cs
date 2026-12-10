using System;
using System.Collections.Generic;
using System.Linq;

namespace polygontool2026;

public static class BuildInfo
{
    public const string Version = "3ran-4d3fd8";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IReadOnlyList<string> Head()
        => TOPICS.Take(2).ToArray();
}
// 8a6u-d40c
