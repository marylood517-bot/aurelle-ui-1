import re

path = "index_fixed.html"
with open(path, "r", encoding="utf-8") as f:
    s = f.read()

# эвристика: если есть типичные маркеры mojibake, пробуем чинить
bad_markers = ("Рџ", "РЎ", "РЃ", "Р°", "СЂ", "СЏ", "С‚", "Сѓ", "С€", "С„", "С•", "С–")

def fix_chunk(m):
    chunk = m.group(0)
    if any(x in chunk for x in bad_markers):
        try:
            return chunk.encode("cp1251").decode("utf-8")
        except Exception:
            return chunk
    return chunk

# чиним текстовые узлы аккуратно: всё между >...< (не трогаем теги/атрибуты как сырой HTML)
s2 = re.sub(r">([^<]+)<", lambda m: ">" + fix_chunk(m.group(1)) + "<", s)

# дополнительно: чиним значения некоторых атрибутов, где часто есть русское (title, placeholder, alt, aria-label)
def fix_attr(m):
    val = m.group(2)
    if any(x in val for x in bad_markers):
        try:
            val2 = val.encode("cp1251").decode("utf-8")
            return m.group(1) + val2 + m.group(3)
        except Exception:
            return m.group(0)
    return m.group(0)

s2 = re.sub(r'(title=")([^"]+)(")', fix_attr, s2)
s2 = re.sub(r'(placeholder=")([^"]+)(")', fix_attr, s2)
s2 = re.sub(r'(alt=")([^"]+)(")', fix_attr, s2)
s2 = re.sub(r'(aria-label=")([^"]+)(")', fix_attr, s2)

with open(path, "w", encoding="utf-8", newline="\n") as f:
    f.write(s2)

print("OK: fixed encoding mojibake and saved as UTF-8")
