from Crypto.Hash import keccak

def k(b):
    h = keccak.new(digest_bits=256)
    h.update(b)
    return h.digest()

data = "0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4"
raw = bytes.fromhex(data[10:])
words = [int.from_bytes(raw[i:i+32], "big") for i in range(0, len(raw), 32)]
print("words", len(words))
for i, w in enumerate(words):
    print(i, hex(w))
a1_off = words[1]
a2_off = words[2]
print("a1_off", hex(a1_off), "a2_off", hex(a2_off))
n1 = int.from_bytes(raw[a1_off:a1_off+32], "big")
print("n1", n1)
addrs = [int.from_bytes(raw[a1_off+32+32*i:a1_off+64+32*i], "big") for i in range(n1)]
print("addrs", [hex(x) for x in addrs])
n2 = int.from_bytes(raw[a2_off:a2_off+32], "big")
print("n2", n2)
vals = [raw[a2_off+32+32*i:a2_off+64+32*i] for i in range(n2)]
for i, v in enumerate(vals):
    print("sig", i, v.hex())
caller = (0xbeef).to_bytes(20, "big")
packed = b"".join(x.to_bytes(20, "big") for x in [addrs[1], addrs[2], addrs[3]]) + caller
print("packed", packed.hex())
h = k(packed).hex()
print("hash", h)
signer = bytes.fromhex("f39fd6e51aad88f6f4ce6ab8827279cfffb92266")
mapkey = k(signer.rjust(32, b"\0") + (5).to_bytes(32, "big")).hex()
print("mapkey", mapkey)
print("author key match", mapkey == "a216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794")
own = bytes.fromhex("570ae8d640c882f1320e5cade5bc8b6224188aef")
print("adminkey", k(own.rjust(32, b"\0") + (2).to_bytes(32, "big")).hex())
