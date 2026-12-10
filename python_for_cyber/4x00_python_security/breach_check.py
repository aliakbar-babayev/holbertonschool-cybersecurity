#!/usr/bin/env python3
import argparse

def main():

    parser = argparse.ArgumentParser(description="BreachCheck: analyze a file for leaked data.")

    parser.add_argument("-f","--file",required=True,help="Path to the input file to analyze",)
    parser.add_argument("-v","--verbose",action="store_true",help="Enable verbose output",)
    parser.add_argument("-o","--output",help="Path to the output report file",)

    args = parser.parse_args()

    print("BreachCheck v1.0 startup...")

    if args.verbose:
        print(f"Input file: {args.file}")
        print(f"Output file: {args.output}")


if __name__ == "__main__":
    main()
