from beet import Context, Function, configurable
from hashlib import md5
from pydantic import BaseModel, BeforeValidator, AfterValidator, StringConstraints
from typing import Annotated, Literal, Optional

type Identifier = Annotated[str, StringConstraints(pattern=r"^(?:[a-z0-9._-]+:)?[a-z0-9./_-]+$")]
"""
Validates identifier (resource location) format.
"""
type CompactList[T] = Annotated[list[T], BeforeValidator(lambda v: v if v is None or isinstance(v, list) else [v])]
"""
Accepts `T | list[T]` and wraps the value into `list[T]`.
"""
type SNBT = Annotated[str, AfterValidator(lambda v: v if len(v) > 0 and v[0] in ("{", "[", '"', "'") else repr(v))]
"""
Wraps unquoted string with quotation marks.
"""

type EnchantmentComponent = Literal["enchantments", "stored_enchantments"]

class CatBookEnchantment(BaseModel):
  archive: Identifier
  supports: Optional[Identifier] = None
  level_dependent: bool = True
  related_keywords: CompactList[SNBT] = []
  extra_entries: CompactList[SNBT] = []

class CatBookConfig(BaseModel):
  # function output base path
  output: Optional[Identifier] = None
  # enchantment ID -> config
  enchantments: dict[Identifier, CatBookEnchantment] = {}

def dispatched_function_id(component: EnchantmentComponent, ench_id: Identifier, func_id_base: Identifier):
  func_name = md5((component + "|" + ench_id).encode()).hexdigest()[0:7]
  return func_id_base + "generated/" + func_name

def dispatched_function(component: EnchantmentComponent, ench_id: Identifier, config: CatBookEnchantment):
  lines: list[str] = []
  related: list[SNBT] = [*config.related_keywords]
  if component == "stored_enchantments" and config.supports is not None:
    related.append('"' + config.supports + '"')

  # simple function
  if len(related) == 0 and not config.level_dependent:
    lines.append('data modify storage codex:description_keys values append value "{}"'.format(config.archive))
  # full function
  else:
    lines.append(
      'data modify storage codex:description_keys values append value {{id: "{a}"{r}}}'.format(
        a=config.archive,
        r="" if len(related) == 0 else ', related_keywords: [{}]'.format(",".join(related))
      )
    )
    if config.level_dependent:
      lines.append(
        'data modify storage codex:description_keys values[-1].context_number set from storage codex:inspecting_item root.components."minecraft:{c}"."{e}"'.format(
          c=component, e=ench_id
        )
      )
  # extra entries
  for entry in config.extra_entries:
    lines.append('data modify storage codex:description_keys values append value {}'.format(entry))
  return lines

def dispatcher_command(component: EnchantmentComponent, ench_id: Identifier, func_id_base: Identifier):
  return 'execute if items entity @s contents *[{c}~[{{enchantments: "{e}"}}]] run function {f}'.format(
    c=component, e=ench_id, f=dispatched_function_id(component, ench_id, func_id_base)
  )

@configurable("codex", validator=CatBookConfig)
def beet_default(ctx: Context, opts: CatBookConfig):
  if opts.output is None:
    return
  func_id_base: Identifier = opts.output.rstrip("/") + "/"

  enchantment_dispatcher: list[str] = []
  stored_enchantment_dispatcher: list[str] = []

  for ench_id, config in opts.enchantments.items():
    enchantment_dispatcher.append(dispatcher_command("enchantments", ench_id, func_id_base))
    stored_enchantment_dispatcher.append(dispatcher_command("stored_enchantments", ench_id, func_id_base))

    ctx.data.functions[dispatched_function_id("enchantments", ench_id, func_id_base)] = Function(dispatched_function("enchantments", ench_id, config))
    ctx.data.functions[dispatched_function_id("stored_enchantments", ench_id, func_id_base)] = Function(dispatched_function("stored_enchantments", ench_id, config))

  ctx.data.functions[func_id_base + "dispatch_enchantment"] = Function(enchantment_dispatcher)
  ctx.data.functions[func_id_base + "dispatch_stored_enchantment"] = Function(stored_enchantment_dispatcher)
