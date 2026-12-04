from functools import lru_cache
import re
from PySide6.QtCore import QObject, Slot
try:
    import pyphen
    dictionary = pyphen.Pyphen(lang='en_US', left=1, right=1)
except ImportError:
    dictionary = None
EXAMPLES = {'goodbye': 'good-bye', 'tonight': 'to-night', 'forever': 'for-ev-er', 'beautiful': 'beau-ti-ful', 'remember': 're-mem-ber'}

@lru_cache(maxsize=4096)
def split(word):
    if not re.fullmatch('[A-Za-z]{4,}', word):
        return word
    pattern = EXAMPLES.get(word.lower())
    if pattern:
        result = []
        i = 0
        for c in pattern:
            if c == '-':
                result.append(c)
            else:
                result.append(word[i])
                i += 1
        return ''.join(result)
    return dictionary.inserted(word) if dictionary else word

class Karaoke(QObject):

    @Slot(str, result=str)
    def hyphenate(self, word):
        return split(word)
