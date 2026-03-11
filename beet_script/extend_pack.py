from beet import Context, TagFile, NamespaceFileScope
from beet.contrib.unknown_files import unknown_files, UnknownAsset, UnknownData
from typing import ClassVar
import logging

from .unihex import UnihexZip

LOGGER = logging.getLogger(__name__)

class PotionTag(TagFile):
  scope: ClassVar[NamespaceFileScope] = ("tags", "potion")

def typed_unknown_files(ctx: Context):
  ctx.data.extend_namespace.append(PotionTag)
  ctx.assets.extend_namespace.append(UnihexZip)

# Invoked at "require" stage
def beet_default(ctx: Context):
  ctx.require(typed_unknown_files)
  ctx.require(unknown_files)
  yield

  if len(keys := ctx.data[UnknownData].keys()) > 0:
    LOGGER.warning(f"Loaded unknown data files:\n  {'\n  '.join(keys)}")
  if len(keys := ctx.assets[UnknownAsset].keys()) > 0:
    LOGGER.warning(f"Loaded unknown asset files:\n  {'\n  '.join(keys)}")
