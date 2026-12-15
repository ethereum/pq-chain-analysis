from Crypto.Hash import keccak
# decode revert strings from PUSH constants
def s(hexstr):
    b=bytes.fromhex(hexstr)
    print(repr(b))
# from disasm: PUSH14 0x1958dc9958dbdd995c8819985a5b << 0x92 (shift left 146 bits -> total 112+146=258? wait)
# error strings constructed with PUSHn ... SHL
def build(val, bits, shift):
    return (val << shift).to_bytes(bits,"big")
print(build(0x1958dc9958dbdd995c8819985a5b, 32, 0x92))
print(build(0x7a65726f2061646472657373, 32, 0xa0))
print(build(0x32b9391d10212a219030b232391031b7b63634b9b4b7b7, 32, 0x49))
print(build(0x63616e6e6f742075706461746520726566756e64206164647265737320696e20, 64, 0))
