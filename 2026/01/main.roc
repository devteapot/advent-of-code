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

part1 : Str -> Str
part1 = |input|
	input
		.split_on("\n")
		.keep_oks(U64.from_str)
		.fold(
			Dict.empty(),
			|state, elem|
				state.update(
					elem,
					|existing|
						match existing {
							Ok(count) => Ok(count + 1)
							Err(Missing) => Ok(1.U64)
						},
				),
		)
		.to_list()
		.sort_by_reversed(|(_, value)| value)
		.take_first(3)
		.fold(1, |state, (key, _)| state * key)
		.to_str()

part2 : Str -> Str
part2 = |input|
	input
		.split_on("\n")
		.keep_oks(U64.from_str)
		.fold(
			Dict.empty(),
			|state, elem|
				state.update(
					elem,
					|existing|
						match existing {
							Ok(count) => Ok(count + 1)
							Err(Missing) => Ok(1.U64)
						},
				),
		)
		.to_list()
		.sort_by(|(_, value)| value)
		.take_first(3)
		.fold(1, |state, (key, _)| state * key)
		.to_str()

example_input =
	\\
	\\

expect part1(example_input) == "186276"
expect part2(example_input) == "TODO"
