#!/usr/bin/env python3
import argparse
import sys
import re

def validate_line(line:str) -> bool:
    LINE_PATTERN = re.compile(r"^[^@\s:]+@[^@\s:]+\.[^@\s:]+:\S+$")
    return LINE_PATTERN.match(line) is not None

def clean_data(lines:list) -> list:
    cleaned = []

    for line in lines:
        line = line.strip()
        if not line:
            continue
        if line.startswith("#"):
            continue
        cleaned.append(line)
    return cleaned

def read_file(filename:str) -> list:
    try:
        with open(filename,"r") as file:
            return file.read().splitlines()
    except FileNotFoundError:
        print(f"[ERROR] File not found:{filename}", file=sys.stderr)
        sys.exit(1)
    except PermissionError:
        print(f"[ERROR] Permission denied:{filename}", file=sys.stderr)
        sys.exit(1)

def main():

    parser = argparse.ArgumentParser(description="BreachCheck: analyze a file for leaked data.")

    parser.add_argument("-f","--file",required=True,help="Path to the input file to analyze",)
    parser.add_argument("-v","--verbose",action="store_true",help="Enable verbose output",)
    parser.add_argument("-o","--output",help="Path to the output report file",)

    args = parser.parse_args()

    print("BreachCheck v1.0 startup...")

    lines = read_file(args.file)
    lines = clean_data(lines)
    lines = [line for line in lines if validate_line(line)]
    if args.verbose:
        print(f"{len(lines)} usable lines after cleaning")


if __name__ == "__main__":
    main()
