from hq4 import *
V='0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b'; il=b'LSEV2-SKY-A'.ljust(32,b'\0'); OS='0x511485bbd96e7e3a056a8d1b84c5071071c52d6f'; SP='0x65c79fcb50ca1594b025960e539ed7a9a6d434a3'; DOG='0x135954d155898d42c90d2a57824c690e0c7bef1b'; CL='0x836f56750517b1528b5078cba4ac4b94fbe4a399'
U='0xfb33a5f083ac457d1aacecf06447bb6e4529e7b3 0xbf0269ccadc350687d73ed39a219a86296cd4123 0x60ac29917be15ca276ee8e6b168858d688a41b24 0x2db5420c55f793812e525144921951364705ae86 0x2208a5751d811659ed4fd6e83bb3c0593c590a44 0x3a5668c232f4ecf5943436ccbc972fd72ac72755 0x0809a8bbfc981a05d90168d1bc80fb1511acda6f 0x9d55f07bab122cda49ff11a9470edb47ec42764d 0x6c9a368bfe55e414e8de900f8fad349eb8be4ea8 0x4e31d3b7864b732fa2a1293ae7963c739004579c 0x997473d3db08ea22109cc0d32758fae17f8e9827 0x86af17698cc9d3993ccd4f3bb39de16de4c4af1e'.split()
S2='0x2222222222222222222222222222222222222222'
def push(b): return bytes([0x5f+len(b)])+b
def blk(t,d):
    o=b''
    for i in range(0,len(d),32): o+=push(d[i:i+32].ljust(32,b'\0'))+push(i.to_bytes(3,'big'))+b'\x52'
    return o+b'\x5f\x5f'+push(len(d).to_bytes(3,'big'))+b'\x5f\x5f'+push(bytes.fromhex(t[2:]))+b'\x5a\xf1'
bub=b'\x3d\x5f\x5f\x3e\x3d\x5f\xf3'
