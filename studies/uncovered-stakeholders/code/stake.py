"""Accounts with something at stake in the cards of PQ-15, 20, 22, 23, 26 and 35, at block $LENS_BLOCK.

Inputs: cards.tsv (pattern, card, address, ...) and the XATU extracts in desk/ (see the study's README).
Output: out/rows-<family>.csv (one row per card and account) and out/summary.csv.
"""
import csv, glob, gzip, io, json, os, sys
from collections import defaultdict
from eth_abi import encode, decode
import lens

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
OUT = os.path.join(ROOT, "out")
os.makedirs(OUT, exist_ok=True)

CARDS = [l.rstrip("\n").split("\t") for l in open(os.path.join(ROOT, "cards.tsv"))]
BY_PATTERN = defaultdict(list)
for c in CARDS:
    BY_PATTERN[c[0]].append(c)

FIELDS = ["pattern", "card", "contract", "account", "role", "stake", "amount", "unit", "account_kind", "delegate", "method"]


def desk(name):
    """Rows of every desk/<name>*.csv[.gz] file, as dicts."""
    rows = []
    for f in sorted(glob.glob(os.path.join(ROOT, "desk", name + "*"))):
        op = gzip.open if f.endswith(".gz") else open
        with op(f, "rt") as fh:
            rows.extend(csv.DictReader(fh))
    return rows


def write(family, rows):
    """Add each account's code status, then write the family's rows."""
    kinds = lens.accounts(sorted({r["account"] for r in rows}))
    for r in rows:
        k = kinds[r["account"]]
        r["account_kind"], r["delegate"] = k[1], k[2]
    path = os.path.join(OUT, f"rows-{family}.csv")
    with open(path, "w", newline="") as fh:
        w = csv.DictWriter(fh, FIELDS)
        w.writeheader()
        w.writerows(sorted(rows, key=lambda r: (r["card"], r["account"])))
    print(family, len(rows), "rows", file=sys.stderr)


def addr_word(b):
    return "0x" + b[-20:].hex()


def channels_vector():
    """Connext Vector channels (ChannelMastercopy proxies): the two participants of each channel."""
    rows = []
    for p, card, a, *_ in BY_PATTERN["PQ-15"]:
        if not card.startswith("channelmastercopy-"):
            continue
        res = lens.calls(a, [lens.sel("getAlice()"), lens.sel("getBob()")])
        for (ok, ret), role in zip(res, ["alice", "bob"]):
            if ok and len(ret) == 32:
                rows.append(dict(pattern=p, card=card, contract=a, account=addr_word(ret), role=role,
                                 stake="channel participant", amount="", unit="",
                                 method="getAlice()/getBob() at the block"))
    return rows


def card_of(pattern, address):
    for c in BY_PATTERN[pattern]:
        if c[2].lower() == address.lower():
            return c[1]
    return None


def pq20():
    """EIP-7702 accounts whose delegation at the block points to a PQ-20 delegate (candidates: pq20_accounts_raw.txt,
    from XATU code_diffs); the lens re-reads each account's code, and only a confirmed delegation is kept."""
    delegates = {c[2].lower(): c[1] for c in BY_PATTERN["PQ-20"]}
    cand = [l.split() for l in open(os.path.join(ROOT, "pq20_accounts_raw.txt"))]
    kinds = lens.accounts([a for _, a in cand])
    rows = []
    for _, a in cand:
        size, kind, d, bal = kinds[a.lower()]
        if kind == "delegation" and d in delegates:
            rows.append(dict(pattern="PQ-20", card=delegates[d], contract=d, account=a.lower(), role="delegated account",
                             stake="ETH held by the account", amount=str(bal), unit="wei",
                             method="code_diffs candidate; code and balance read at the block"))
    return rows


def pq23():
    """EntryPoint deposits: the 25 largest per EntryPoint (candidates from XATU), re-read with balanceOf at the block."""
    cand = [l.split() for l in open(os.path.join(ROOT, "pq23_top_raw.txt"))]
    by_ep = defaultdict(list)
    for ep, a in cand:
        by_ep[ep].append(a)
    rows = []
    for ep, accs in by_ep.items():
        res = lens.calls(ep, [lens.sel("balanceOf(address)") + encode(["address"], [a]) for a in accs])
        for a, (ok, ret) in zip(accs, res):
            amt = decode(["uint256"], ret)[0] if ok else None
            if amt:
                rows.append(dict(pattern="PQ-23", card=card_of("PQ-23", ep), contract=ep, account=a, role="depositor",
                                 stake="EntryPoint deposit", amount=str(amt), unit="wei",
                                 method="Deposited topic1 + deposits slot (XATU), top 25; balanceOf at the block"))
    return rows


FOMO = {"fomo3dlong-", "fomo3dshort-", "fomo3dlightning-", "fomogame-", "f3dplus-", "star3dlong-", "readyplayerone-",
        "supercard-"}


def pq26_fomo():
    """FoMo3D-style games: every player id, read with plyr_(id) and getPlayerVaults(id) at the block; a player with
    win + gen + aff > 0 has ETH here that only withdraw(), which refuses a caller with code, pays out."""
    rows = []
    for p, card, a, *_ in BY_PATTERN["PQ-26"]:
        if not any(card.startswith(f) for f in FOMO):
            continue
        pid, empty, players = 1, 0, 0
        while empty < 5:
            ids = list(range(pid, pid + 300))
            pl = lens.calls(a, [lens.sel("plyr_(uint256)") + encode(["uint256"], [i]) for i in ids])
            va = lens.calls(a, [lens.sel("getPlayerVaults(uint256)") + encode(["uint256"], [i]) for i in ids])
            seen = 0
            for i, (ok1, r1), (ok2, r2) in zip(ids, pl, va):
                if not ok1 or len(r1) < 32:
                    continue
                who = addr_word(r1[:32])
                if who == "0x" + "00" * 20:
                    continue
                seen += 1
                vault = sum(decode(["uint256", "uint256", "uint256"], r2)) if ok2 and len(r2) >= 96 else 0
                if vault:
                    rows.append(dict(pattern=p, card=card, contract=a, account=who, role=f"player {i}",
                                     stake="unwithdrawn win + gen + aff", amount=str(vault), unit="wei",
                                     method="plyr_(id) and getPlayerVaults(id) for every id, at the block"))
            players += seen
            empty = empty + 1 if seen == 0 else 0
            pid += 300
        print(card, "ids to", pid, "players", players, file=sys.stderr)
    return rows


def pq26_other():
    """The other PQ-26 cards. Candidates: tx senders that hold an EIP-7702 delegation at the block (XATU), and the
    CryptoCyte tokens' Transfer recipients. DCBVault shares (users(0, a)) and CryptoCyte balances are read at the
    block; the unverified games have no per-player getter, so their delegated players are listed without an amount."""
    pref = {c[2][2:6]: (c[1], c[2]) for c in BY_PATTERN["PQ-26"] if not any(c[1].startswith(f) for f in FOMO)}
    cand = []
    for tok in open(os.path.join(ROOT, "pq26_other_delegated.txt")).read().split():
        cand.append((pref[tok[:4]], "0x" + tok[4:]))
    for tok in open(os.path.join(ROOT, "pq26_a926.txt")).read().split()[1:]:
        cand.append((pref["a926"], "0x" + tok))
    rows = []
    for (card, a), acc in cand:
        amt, stake, unit = "", "player, delegated at the block (balance not readable)", ""
        if card.startswith("dcbvault-"):
            (ok, ret), = lens.calls(a, [lens.sel("users(uint256,address)") + encode(["uint256", "address"], [0, acc])])
            amt, stake, unit = str(decode(["uint256"], ret[:32])[0]) if ok else "", "staker, pool 0 shares", "shares"
        if card.startswith("cryptocyte-"):
            continue
        rows.append(dict(pattern="PQ-26", card=card, contract=a, account=acc, role="tx sender", stake=stake,
                         amount=amt, unit=unit, method="XATU tx senders delegated at the block; lens"))
    for card, a in [(c[1], c[2]) for c in BY_PATTERN["PQ-26"] if c[1].startswith("cryptocyte-")]:
        accs = ["0x" + t for t in open(os.path.join(ROOT, "cryptocyte_recipients.txt")).read().split()]
        res = lens.calls(a, [lens.sel("balanceOf(address)") + encode(["address"], [x]) for x in accs])
        for x, (ok, ret) in zip(accs, res):
            b = decode(["uint256"], ret)[0] if ok and len(ret) == 32 else 0
            if b:
                rows.append(dict(pattern="PQ-26", card=card, contract=a, account=x, role="holder", stake="token balance",
                                 amount=str(b), unit="token base units", method="Transfer recipients (XATU); balanceOf"))
    return rows


def named():
    """PQ-15 (other than the Vector channels), PQ-22 and PQ-35: addresses named in an indexed topic of the contract's
    own logs (XATU), listed in full for a card that names at most 30, and otherwise only those delegated at the block.
    A name in a log is a lead (a party, a token, a counterparty), not a stake; the lens adds each one's code."""
    pref = {}
    for p in ("PQ-15", "PQ-22", "PQ-35"):
        for c in BY_PATTERN[p]:
            pref[c[2][2:10]] = (p, c[1], c[2])
    rows = []
    for tok in open(os.path.join(ROOT, "named_raw.txt")).read().split():
        p, card, a = pref[tok[:8]]
        if card.startswith("channelmastercopy-"):
            continue
        rows.append(dict(pattern=p, card=card, contract=a, account="0x" + tok[8:], role="named in an indexed log topic",
                         stake="", amount="", unit="", method="XATU logs of the contract, topics 1-3"))
    return rows


if __name__ == "__main__":
    fam = sys.argv[1]
    rows = globals()[fam]()
    write(fam, rows)
