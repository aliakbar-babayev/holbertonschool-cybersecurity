#!/usr/bin/env python3
import argparse
import logging
import re
import sys

LOG_FORMAT = "%(asctime)s - %(levelname)s - %(message)s"
LINE_PATTERN = re.compile(r"^[^@\s:]+@[^@\s:]+\.[^@\s:]+:\S+$")


def setup_logging() -> logging.Logger:
    logger = logging.getLogger("breach_check")
    logger.setLevel(logging.DEBUG)
    formatter = logging.Formatter(LOG_FORMAT)

    console = logging.StreamHandler()
    console.setLevel(logging.INFO)
    console.setFormatter(formatter)

    file_handler = logging.FileHandler("breach_check.log")
    file_handler.setLevel(logging.DEBUG)
    file_handler.setFormatter(formatter)

    logger.addHandler(console)
    logger.addHandler(file_handler)
    return logger


logger = setup_logging()


def validate_line(line: str) -> bool:
    return LINE_PATTERN.match(line) is not None


def clean_data(lines: list) -> list:
    cleaned = []
    for line in lines:
        line = line.strip()
        if not line:
            continue
        if line.startswith("#"):
            continue
        cleaned.append(line)
    return cleaned


def read_file(filename: str) -> list:
    try:
        with open(filename, "r") as file:
            return file.read().splitlines()
    except FileNotFoundError:
        logger.error("File not found: %s", filename)
        sys.exit(1)
    except PermissionError:
        logger.error("Permission denied: %s", filename)
        sys.exit(1)


def main():
    parser = argparse.ArgumentParser(
        description="BreachCheck: analyze a file for leaked data."
    )
    parser.add_argument(
        "-f", "--file", required=True,
        help="Path to the input file to analyze",
    )
    parser.add_argument(
        "-v", "--verbose", action="store_true",
        help="Enable verbose output",
    )
    parser.add_argument(
        "-o", "--output",
        help="Path to the output report file",
    )
    args = parser.parse_args()

    logger.info("BreachCheck v1.0 startup...")
    logger.info("Processing file...")

    lines = clean_data(read_file(args.file))

    valid = []
    for number, line in enumerate(lines, start=1):
        logger.debug("Starting regex check on line %d...", number)
        if validate_line(line):
            valid.append(line)

    if args.verbose:
        logger.info("%d valid lines found", len(valid))


if __name__ == "__main__":
    main()
