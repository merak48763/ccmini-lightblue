from beet import BinaryFile, NamespaceFileScope
from io import BytesIO
from typing import ClassVar, Iterable
from zipfile import ZipFile, ZIP_DEFLATED

class UnihexZip(BinaryFile):
  scope: ClassVar[NamespaceFileScope] = ()
  extension: ClassVar[str] = ".zip"

def create_unihex_zip(glyphs: dict[int, str | Iterable[str]]):
  """
  :param glyphs:
    A mapping from codepoint to glyph.
    A glyph consists of 16 rows, each contains 8×N pixels.
  """
  bio = BytesIO()
  with ZipFile(bio, "w", compression=ZIP_DEFLATED) as zip:
    lines: list[str] = []
    for codepoint, glyph in glyphs.items():
      if isinstance(glyph, str):
        glyph = glyph.upper()
      else:
        glyph = "".join(glyph).upper()
      lines.append(f"{codepoint:04X}:{glyph}")
    zip.writestr("glyphs.hex", "\n".join(lines))
  return bio.getvalue()
