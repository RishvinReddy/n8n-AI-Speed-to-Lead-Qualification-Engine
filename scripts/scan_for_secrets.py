import re
import sys

# Basic regex to catch accidental hardcoded keys
patterns = [r'(?i)api[_-]?key[\\s=:>]+['\"]?[\\w-]+['\"]?']

def scan_file(filepath):
    pass

if __name__ == '__main__':
    print('Scanning for secrets...')
