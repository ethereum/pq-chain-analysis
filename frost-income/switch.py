"""The custodians as a second lock: once new accounts replace the two custodians, the forger's payout is refused and the
stakers are still paid. Same setup as run.py, on a fresh fork at block 26,720,000.

The new custodians are contract accounts: the registry asks only who sends an acknowledgement, so such an account can
check any signature scheme. The group's approvals are written into storage here too: the real group can give them."""
from pathlib import Path
src = (Path(__file__).parent / "run.py").read_text().split('print("block"')[0]; exec(src)
STAKE, TOKEN, RICH = "0x336c3df2db91ab8641bd22c11a05d52b5ad2844d", "0x553de912f23b5df3cab1ca2597ad703d1c616299", "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"
STAKER, NEW = "0xcb8ab2c047b43c5ca9974d6b9580af20a9c17a77", ("0x" + "d1" * 20, "0x" + "d2" * 20)
slot = lambda op, i: "0x" + keccak(bytes.fromhex(op[2:]) + i.to_bytes(32, "big")).hex()
def approve(op, to): rpc("anvil_setStorageAt", DAO, slot(op, 5), "0x" + w(1)); rpc("anvil_setStorageAt", DAO, slot(op, 4), "0x" + w(to))
def ack(op, who): return [send(c, REG, "0xb49c4d26" + op[2:]) for c in who]
def calls(t):
    yield t
    for c in t.get("calls") or []: yield from calls(c)
def registry(sel, arg, who):
    """one change of the registry, approved by the group and acknowledged by WHO"""
    probe = "0x" + "11" * 32; approve(probe, REG)
    t = rpc("debug_traceCall", {"from": THIEF, "to": REG, "data": sel + w(arg) + probe[2:]}, "latest", {"tracer": "callTracer"})
    op = next(c["output"] for c in calls(t) if c.get("input", "").startswith("0x1368f95e"))
    approve(op, REG); a = ack(op, who); return a, send(THIEF, REG, sel + w(arg) + op[2:])
def pay(day, debts, who):
    s = distribution(day, [190550000000 if day == paid else 0] + [0] * 7, debts)
    op = rpc("eth_call", {"to": VAULT, "data": "0x8e4e5881" + w(32) + s}, "latest"); approve(op, VAULT)
    a = ack(op, who); r = send(THIEF, VAULT, "0xa18a7cec" + w(64) + op[2:] + s)
    return a, r, send(THIEF, VAULT, cd("processDay(uint256)", 10)) if r == "ok" else "-"
first, paid = 20797, 20803
print("block", int(rpc("eth_blockNumber"), 16))
for n in NEW:
    rpc("anvil_setCode", n, "0x00")
    print("new custodian stakes", send(RICH, TOKEN, cd("transfer(address,uint256)", n, 20 * 10**24)), send(n, TOKEN, cd("approve(address,uint256)", STAKE, 20 * 10**24)), send(n, STAKE, cd("stake(uint256)", 20 * 10**24)))
print("add the first, approval alone", registry("0x35e50a00", NEW[0], ()))
print("add the first, with both custodians", registry("0x35e50a00", NEW[0], CUST))
print("add the second", registry("0x35e50a00", NEW[1], CUST))
print("remove the first old one", registry("0x1b2eb6cb", CUST[0], CUST))
print("remove the second old one", registry("0x1b2eb6cb", CUST[1], (CUST[1], *NEW)))
print("custodians", rpc("eth_call", {"to": REG, "data": cd("getCustodians()")}, "latest")[130:])
print("forged payout with the old custodians' keys", pay(first, [[THIEF, int("77" * 32, 16), 10**30]], CUST))
for day in range(first, paid + 1): print("day", day, "with the new custodians", pay(day, [], NEW))
print("staker before", bal(STAKER), "claim", send(STAKER, VAULT, cd("claim(address,uint256[])", BTCY, [paid])), "after", bal(STAKER), "| thief claims", send(THIEF, VAULT, cd("claimReimbursement(address)", BTCY)), bal(THIEF))
