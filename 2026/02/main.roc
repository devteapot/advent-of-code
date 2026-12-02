app [main!] {
	pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.OsStr
import pf.Path
import pf.Stdout

main! : List(OsStr) => Try({}, _)
main! = |args| {
	input_path = match args {
		[first, ..] => Path.from_os_str(first)
		[] => "input.in"
	}

	input = input_path.read_utf8!()?

	Stdout.line!("part 1: ${part1(input)}")?
	Stdout.line!("part 2: ${part2(input)}")?
	Ok({})
}

pattern = ['r', 'o', 'y', 'g', 'b', 'v']

station_count = pattern.len()

station_map = Dict.from_list(pattern.map_with_index(|c, i| (c, i)))

part1 : Str -> Str
part1 = |input| {
	stations = input.to_utf8().keep_oks(|c| station_map.get(c))
	stations
		.prepend(0)
		.map2(
			stations,
			|from, to| if (from == to) station_count else (to + station_count - from) % station_count,
		)
		.sum()
		.to_str()
}

part2 : Str -> Str
part2 = |input| {
	stations = input.to_utf8().keep_oks(|c| station_map.get(c)).sort_by(|s| (station_count - s) % station_count)
	stations
		.prepend(0)
		.map2(
			stations,
			|from, to| if (from == to) station_count else (to + station_count - from) % station_count,
		)
		.sum()
		.to_str()
}

tap = |x| {
	dbg x
	x
}

example_input =
	\\
	\\

expect part1(example_input) == "TODO"
expect part2(example_input) == "TODO"
