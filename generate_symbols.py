from beet import Context, ResourcePack

def beet_default(ctx: Context):
  symbols = ResourcePack("symbols")
  del symbols.mcmeta
  if (lang := ctx.assets.languages.get("a4:en_us")) is not None:
    symbols.languages["a4:en_us"] = lang
  symbols.save(".", overwrite=True)
