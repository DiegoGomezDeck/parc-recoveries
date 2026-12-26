import re

CODES      = str.maketrans({'☞': '"', '⇒': '?', '⇑': '!', '◁': '%', '←': '_', '☺': '@', '‽': '#', '\n': '\r'})
POSSESSIVE = '\x13'
DO_IT      = '\x1e'


def encoded(expression):
    text = re.sub(r"'s\b", POSSESSIVE, expression).translate(CODES)
    return (text + DO_IT + '\r\r').encode('ascii')
