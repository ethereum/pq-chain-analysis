import sys
from Crypto.Hash import keccak

code = bytes.fromhex(open(sys.argv[1]).read().strip().removeprefix("0x"))
calldata = bytes.fromhex(open(sys.argv[2]).read().strip().removeprefix("0x"))
CALLER = 0x000000000000000000000000000000000000beef

MASK = (1 << 256) - 1

class Halt(Exception):
    pass

STORAGE = {}
FAKE_SIGNER = 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
last_ret = b""

def run(code, calldata, maxsteps=200000):
    global last_ret
    stack = []
    mem = bytearray()
    pc = 0
    steps = 0
    def ensure(n):
        if len(mem) < n:
            mem.extend(b"\0" * (n - len(mem)))
    def mload(off):
        ensure(off + 32)
        return int.from_bytes(mem[off:off+32], "big")
    def mstore(off, val):
        ensure(off + 32)
        mem[off:off+32] = (val & MASK).to_bytes(32, "big")
    while steps < maxsteps:
        steps += 1
        op = code[pc]
        pc += 1
        if op == 0x00:
            print("STOP at", hex(pc-1)); break
        elif op == 0x01:
            a = stack.pop(); b = stack.pop(); stack.append((a + b) & MASK)
        elif op == 0x02:
            a = stack.pop(); b = stack.pop(); stack.append((a * b) & MASK)
        elif op == 0x03:
            a = stack.pop(); b = stack.pop(); stack.append((a - b) & MASK)
        elif op == 0x04:
            a = stack.pop(); b = stack.pop(); stack.append(0 if b == 0 else a // b)
        elif op == 0x05:
            a = stack.pop(); b = stack.pop()
            if b == 0: stack.append(0)
            else:
                sa = a - (1 << 256) if a >> 255 else a
                sb = b - (1 << 256) if b >> 255 else b
                r = abs(sa) // abs(sb)
                if (sa < 0) != (sb < 0): r = -r
                stack.append(r & MASK)
        elif op == 0x06:
            a = stack.pop(); b = stack.pop(); stack.append(0 if b == 0 else a % b)
        elif op == 0x10:
            a = stack.pop(); b = stack.pop(); stack.append(1 if a < b else 0)
        elif op == 0x11:
            a = stack.pop(); b = stack.pop(); stack.append(1 if a > b else 0)
        elif op == 0x12:
            a = stack.pop(); b = stack.pop()
            sa = a - (1 << 256) if a >> 255 else a
            sb = b - (1 << 256) if b >> 255 else b
            stack.append(1 if sa < sb else 0)
        elif op == 0x13:
            a = stack.pop(); b = stack.pop()
            sa = a - (1 << 256) if a >> 255 else a
            sb = b - (1 << 256) if b >> 255 else b
            stack.append(1 if sa > sb else 0)
        elif op == 0x14:
            a = stack.pop(); b = stack.pop(); stack.append(1 if a == b else 0)
        elif op == 0x15:
            a = stack.pop(); stack.append(1 if a == 0 else 0)
        elif op == 0x16:
            a = stack.pop(); b = stack.pop(); stack.append(a & b)
        elif op == 0x17:
            a = stack.pop(); b = stack.pop(); stack.append(a | b)
        elif op == 0x18:
            a = stack.pop(); b = stack.pop(); stack.append(a ^ b)
        elif op == 0x19:
            a = stack.pop(); stack.append((~a) & MASK)
        elif op == 0x1b:
            a = stack.pop(); b = stack.pop(); stack.append((b << a) & MASK if a < 256 else 0)
        elif op == 0x1c:
            a = stack.pop(); b = stack.pop(); stack.append((b >> a) if a < 256 else 0)
        elif op == 0x1d:
            a = stack.pop(); b = stack.pop()
            sb = b - (1 << 256) if b >> 255 else b
            if a >= 256:
                r = -1 if sb < 0 else 0
            else:
                r = sb >> a
            stack.append(r & MASK)
        elif op == 0x20:
            off = stack.pop(); size = stack.pop()
            ensure(off + size)
            h = keccak.new(digest_bits=256)
            h.update(bytes(mem[off:off+size]))
            stack.append(int.from_bytes(h.digest(), "big"))
        elif op == 0x30:
            stack.append(0x0000000000000000000000000000000000000abc)
        elif op == 0x33:
            stack.append(CALLER)
        elif op == 0x34:
            stack.append(0)
        elif op == 0x35:
            off = stack.pop()
            chunk = calldata[off:off+32]
            chunk = chunk + b"\0" * (32 - len(chunk))
            stack.append(int.from_bytes(chunk, "big"))
        elif op == 0x36:
            stack.append(len(calldata))
        elif op == 0x37:
            dest = stack.pop(); off = stack.pop(); size = stack.pop()
            ensure(dest + size)
            chunk = calldata[off:off+size]
            chunk = chunk + b"\0" * (size - len(chunk))
            mem[dest:dest+size] = chunk
        elif op == 0x38:
            stack.append(len(code))
        elif op == 0x3b:
            a = stack.pop()
            stack.append(1 if a != 0 else 0)
        elif op == 0x3d:
            stack.append(len(last_ret))
        elif op == 0x3e:
            dest = stack.pop(); off = stack.pop(); size = stack.pop()
            ensure(dest + size)
            chunk = last_ret[off:off+size]
            chunk = chunk + b"\0" * (size - len(chunk))
            mem[dest:dest+size] = chunk
        elif op == 0x50:
            stack.pop()
        elif op == 0x51:
            off = stack.pop(); stack.append(mload(off))
        elif op == 0x52:
            off = stack.pop(); val = stack.pop(); mstore(off, val)
        elif op == 0x54:
            slot = stack.pop()
            print("SLOAD", hex(slot), file=sys.stderr)
            stack.append(STORAGE.get(slot, 0))
        elif op == 0x55:
            slot = stack.pop(); val = stack.pop()
            print("SSTORE", hex(slot), hex(val), file=sys.stderr)
            STORAGE[slot] = val
        elif op == 0x56:
            dest = stack.pop(); pc = dest
        elif op == 0x57:
            dest = stack.pop(); cond = stack.pop()
            if cond != 0: pc = dest
        elif op == 0x5a:
            stack.append(10000000)
        elif op == 0x5b:
            pass
        elif op == 0x5f:
            stack.append(0)
        elif 0x60 <= op <= 0x7f:
            n = op - 0x5f
            val = int.from_bytes(code[pc:pc+n], "big")
            pc += n
            stack.append(val)
        elif 0x80 <= op <= 0x8f:
            n = op - 0x7f
            stack.append(stack[-n])
        elif 0x90 <= op <= 0x9f:
            n = op - 0x8f
            stack[-1], stack[-1-n] = stack[-1-n], stack[-1]
        elif 0xa0 <= op <= 0xa4:
            n = op - 0xa0
            off = stack.pop(); size = stack.pop()
            for _ in range(n): stack.pop()
        elif op == 0xf1:
            gas = stack.pop(); addr = stack.pop(); val = stack.pop()
            argsOff = stack.pop(); argsSize = stack.pop(); retOff = stack.pop(); retSize = stack.pop()
            ensure(argsOff + argsSize)
            print("CALL", hex(addr), "val", hex(val), "sel", mem[argsOff:argsOff+4].hex(), "args", bytes(mem[argsOff:argsOff+argsSize]).hex(), "retSize", hex(retSize))
            last_ret = b"\x00" * 96
            ensure(retOff + retSize)
            mem[retOff:retOff+retSize] = last_ret[:retSize]
            stack.append(1)
        elif op == 0xfa:
            gas = stack.pop(); addr = stack.pop()
            argsOff = stack.pop(); argsSize = stack.pop(); retOff = stack.pop(); retSize = stack.pop()
            ensure(argsOff + argsSize)
            inp = bytes(mem[argsOff:argsOff+argsSize])
            print("STATICCALL addr", hex(addr), "argsOff", hex(argsOff), "argsSize", hex(argsSize), "retOff", hex(retOff), "retSize", hex(retSize))
            print("input:", inp.hex())
            if addr == 1:
                # stub ecrecover: return chosen address
                out = (FAKE_SIGNER & ((1 << 160) - 1)).to_bytes(32, "big")
                ensure(retOff + retSize)
                mem[retOff:retOff+retSize] = out[:retSize]
                last_ret = out
                stack.append(1)
            else:
                last_ret = b""
                stack.append(1)
        elif op == 0xfd:
            off = stack.pop(); size = stack.pop()
            ensure(off + size)
            print("REVERT at", hex(pc-1), "data:", bytes(mem[off:off+size]).hex(), "stack:", [hex(x) for x in stack[-5:]], file=sys.stderr)
            raise Halt()
        elif op == 0xf3:
            off = stack.pop(); size = stack.pop()
            ensure(off + size)
            print("RETURN data:", bytes(mem[off:off+size]).hex())
            raise Halt()
        elif op == 0xfe:
            print("INVALID at", hex(pc-1)); raise Halt()
        else:
            print("unhandled op", hex(op), "at", hex(pc-1)); raise Halt()
    print("maxsteps reached")

STORAGE[0] = 0x570ae8d640c882f1320e5cade5bc8b6224188aef
STORAGE[4] = 0x000000000000000000000000000000000000dbdb
from Crypto.Hash import keccak as _k
_h = _k.new(digest_bits=256); _h.update(FAKE_SIGNER.to_bytes(32,'big') + (5).to_bytes(32,'big'))
STORAGE[int.from_bytes(_h.digest(),'big')] = 1
run(code, calldata)
