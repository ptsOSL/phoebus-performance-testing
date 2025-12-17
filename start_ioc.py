import cothread
from softioc import softioc, builder

builder.dbLoadDatabase("performanceTestDbCustom.db")
softioc.iocInit()

softioc.interactive_ioc(globals())
