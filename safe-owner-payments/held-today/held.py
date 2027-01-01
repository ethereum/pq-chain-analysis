# Share of what a wallet holds today that is the owners' side's, by three accountings.
#   prop: an outflow takes every source in proportion. lifo: newest money leaves first.
#   own:  like prop, but what goes to the owners' side comes off the owners' side first.
# Money is kept in lots [quantity, owners' share]. A swap hands its inputs' share to its outputs. What a contract or an
# account sends back carries the share of what the wallet had sent it; above that value it is new money (untied) when a
# plain account or a Safe sends it, and earnings (same share) when a protocol does.
import sys, json, collections, os, glob, re
sys.path.insert(0, '/tmp/w14/apos')
PX = {}
for q in ('/tmp/w14/pay/b/c_px.json', '/tmp/w14/pay/c_px.json'):
    PX.update({k: v for k, v in json.load(open(q)).items() if v})
E = 1533.7177
Z = '0x' + '0' * 40
WETH = '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
CF = '/tmp/w14/pay/c_code.json'
CODE = json.load(open(CF)) if os.path.exists(CF) else {}


def px(t):
    return E if t == 'ETH' else max(0, PX.get(t, 0))     # debt tokens are priced below zero


class Led:
    def __init__(s, mode):
        s.m = mode
        s.h = collections.defaultdict(list)   # token -> lots [qty, share]
        s.c = collections.defaultdict(list)   # counterparty -> lots [value, share]
        s.unk = 0
        s.ot = collections.Counter()
        s.stake = 0.0                         # owners' share of the stake last paid back
        s.bw = 0                              # validator payouts that no stake of the wallet's own explains
        s.last = {}                           # counterparty -> block of the last payment to it
        s.via = collections.Counter()

    def put(s, L, q, f):
        if q <= 0:
            return
        f = min(1.0, max(0.0, f))
        if s.m == 'lifo' or not L:
            L.append([q, f])
        else:
            a = L[0]
            a[1] = (a[0] * a[1] + q * f) / (a[0] + q)
            a[0] += q

    def take(s, L, q, own=False):
        """take q, return (taken, owners' part of it)"""
        got = o = 0.0
        if own and s.m == 'own' and L:
            a = L[0]
            x = min(q, a[0])
            oq = min(x, a[0] * a[1])
            left = a[0] - x
            a[1] = (a[0] * a[1] - oq) / left if left > 1e-12 else 0
            a[0] = left
            if left <= 1e-12:
                L.pop()
            return x, oq
        while q > 1e-15 and L:
            a = L[-1]
            x = min(q, a[0])
            got += x
            o += x * a[1]
            a[0] -= x
            q -= x
            if a[0] <= 1e-15:
                L.pop()
        return got, o

    def back(s, p, v, b):
        """v comes from contract p (or a mint): what the wallet had sent p, then what it had burned or sent for a redemption,
        a subscription or a bridge that pays out from another address"""
        g, o = s.take(s.c[p], v) if p != Z else (0, 0)
        if g < .97 * v:
            x, y = s.take(s.c[Z], v - g)
            g += x
            o += y
            s.via[Z] += x
        if g < .5 * v:
            r = v - g
            C = []
            for q, L in s.c.items():
                w = sum(l[0] for l in L)
                if q in (p, Z) or w < .85 * r or b - s.last.get(q, 0) > 300000:
                    continue
                if w < 1.15 * r or (proto(q) and w < 20 * r):
                    C.append((abs(w - r), q))
            if C:
                q = min(C)[1]
                x, y = s.take(s.c[q], r)
                g += x
                o += y
                s.via[q] += x
        return g, o

    def mix(s):
        v = o = 0.0
        for t, L in s.h.items():
            for q, f in L:
                v += q * px(t)
                o += q * f * px(t)
        return o / v if v > 1 else None

    def repay(s, p, v, f, d0):
        """v of share f paid back a loan of p: it buys back that much of what the wallet holds"""
        s.take(s.c[p], v)
        V = sum(q * px(t) for t, L in s.h.items() for q, _ in L)
        e = V - d0 if V - d0 > .1 * V else V      # the ledger misses some collateral: blend over all it holds
        for L in s.h.values():
            for a in L:
                a[1] = (a[1] * e + f * v) / (e + v)

    def base(s):
        """share for a protocol's loan: the wallet's own mix, and for an empty wallet no outsider's money until one has paid in"""
        m = s.mix()
        return m if m is not None else (1.0 if sum(s.ot.values()) < 1000 else 0.0)

    def relabel(s, v):
        """the owners took v of others' money: take v off the owners' share elsewhere"""
        tot = sum(q * f * px(t) for t, L in s.h.items() for q, f in L) + sum(q * f for L in s.c.values() for q, f in L)
        if tot <= 0:
            return
        k = max(0, 1 - v / tot)
        for L in list(s.h.values()) + list(s.c.values()):
            for a in L:
                a[1] *= k


def replay(a, d, tied, mode, B=26738500, upto=None):
    """upto: stop just before this transaction"""
    txs = collections.OrderedDict()
    rows = []
    for k in ('tok', 'int', 'tx'):
        for z in d[k]:
            if z.get('isError') == '1' or int(z['blockNumber']) > B:
                continue
            t = z['contractAddress'] if 'tokenSymbol' in z else 'ETH'
            if t == WETH:               # wrapping leaves no transfer row: ETH and WETH are one
                t = 'ETH'
            if t == 'ETH' and WETH in (z['from'], z['to']):
                continue
            q = int(z['value']) / 10 ** int(z.get('tokenDecimal') or 18) if int(z['value']) else 0
            if z['from'] == z['to']:
                continue
            rows.append((int(z['blockNumber']), int(z.get('transactionIndex') or 0) if k != 'int' else -1, z['hash'], z['from'], z['to'], t, q))
    day = collections.Counter()                     # validators' withdrawals, added up by 300 blocks
    for b, q in BW.get(a, []):
        if b <= B:
            day[b // 300 * 300 + 299] += q
    for b, q in day.items():
        rows.append((min(b, B), 99999, 'bw%d' % b, BEACON, a, 'ETH', q))
    eo = collections.defaultdict(list)
    for r in rows:
        if r[3] == a and r[5] == 'ETH' and r[6]:
            eo[r[4]].append(r[6])
    stk = {p for p, L in eo.items() if proto(p) and all(q >= 31.9 and abs(q / 32 - round(q / 32)) < 1e-9 for q in L)}
    idx = {}
    for b, i, h, *_ in rows:
        if i >= 0:
            idx[h] = i
    rows.sort(key=lambda r: (r[0], idx.get(r[2], 0), r[2]))
    snd = {z['hash']: z['from'] for z in d['tx']}
    for r in rows:
        txs.setdefault(r[2], []).append(r)
    S = Led(mode)
    shs = ({p for p, _ in SH} & tied) - KEEP             # Safes of the same owners that are no owners themselves
    debt = collections.defaultdict(float)       # debt token -> owed
    dt = collections.defaultdict(lambda: collections.defaultdict(float))
    for z in d['tok']:
        t = z['contractAddress']
        if (PX.get(t) or 0) < 0 and int(z['blockNumber']) <= B:
            q = int(z['value']) / 10 ** int(z.get('tokenDecimal') or 18)
            dt[z['hash']][t] += q if z['to'] == a else -q
    for h, R in txs.items():
        if h == upto:
            break
        I = collections.defaultdict(float)
        U = collections.defaultdict(float)
        for b, i, _, f, t, tk, q in R:
            if not q or (not px(tk)):
                continue
            if t == a:
                I[(f, tk)] += q
            elif f == a:
                U[(t, tk)] += q
        # net the same token moving both ways
        ni = collections.defaultdict(float)
        for (p, tk), q in I.items():
            ni[tk] += q
        for (p, tk), q in U.items():
            ni[tk] -= q
        iv = sum(q * px(t) for t, q in ni.items() if q > 0)
        uv = sum(-q * px(t) for t, q in ni.items() if q < 0)
        srcs = {p for p, _ in I}
        dsts = {p for p, _ in U}
        d0 = sum(q * -PX[t] for t, q in debt.items())
        for t, q in dt[h].items():
            debt[t] = max(0, debt[t] + q)
        rep = d0 - sum(q * -PX[t] for t, q in debt.items())
        if not I and not U:
            continue
        if I and U:
            # swap, deposit or mixed: inputs' share goes to outputs, the rest in value goes to or comes from the counterparties
            g = o = 0.0
            to_tied = bool(dsts) and dsts <= tied - shs
            for t, q in ni.items():
                if q < 0:
                    x, y = S.take(S.h[t], -q, to_tied)
                    g += x * px(t)
                    o += y * px(t)
            if to_tied and mode == 'own' and g - o > 0 and uv > iv * 1.02:
                S.relabel((g - o) * (uv - iv) / uv)
            f = o / g if g else S.base()
            cp = [p for p in dsts if p != Z] or [Z]
            if uv > iv * 1.02 and (iv < .6 * uv or rep > 500):   # part stays with the counterparty; a smaller gap is only price drift on a swap
                if cp[0] != Z and cp[0] not in tied - shs:
                    S.put(S.c[cp[0]], uv - iv, f)
                    S.last[cp[0]] = R[0][0]
                    if rep > 500:
                        S.repay(cp[0], min(rep, uv - iv), f, d0)
            extra = max(0, iv - uv) if iv > uv * 1.02 else 0
            ef = f
            if extra:
                ex, eo = 0, 0
                for p in list((srcs | dsts) - {Z}):
                    if ex >= extra:
                        break
                    x, y = S.take(S.c[p], extra - ex)
                    ex += x
                    eo += y
                if extra - ex > 1:      # new value: tied payer, untied payer, or a protocol's loan or earnings
                    ps = [p for p in srcs if p != Z and (p in tied or not proto(p) or (CODE.get(p, 0) <= 400 and p not in dsts))]
                    nf = f
                    if ps:
                        nf = min(SH.get((p, h), 1.0) for p in ps) if all(p in tied for p in ps) else 0.0
                        if not nf:
                            S.ot[ps[0]] += extra - ex
                    eo += (extra - ex) * nf
                    ex = extra
                ef = eo / ex if ex else f
            tot = iv or 1
            ff = (f * min(iv, uv) + ef * extra) / (min(iv, uv) + extra) if (min(iv, uv) + extra) > 0 else f
            for t, q in ni.items():
                if q > 0:
                    S.put(S.h[t], q, ff)
        elif I:
            for (p, t), q in I.items():
                v = q * px(t)
                if p in tied:
                    sh = SH.get((p, h), 1.0)
                    g = o = 0
                    if p in shs:                # first what the wallet had sent that Safe, then the Safe's own passing share
                        g, o = S.take(S.c[p], v)
                    S.put(S.h[t], q, (o + (v - g) * sh) / v if v else sh)
                    continue
                if p == BEACON:
                    g = o = 0
                    for s_ in stk:
                        x, y = S.take(S.c[s_], v - g)
                        g += x
                        o += y
                    sh = S.stake if g < .5 * v else o / g       # past the stake: rewards, at the stake's share
                    S.stake = sh
                    S.put(S.h[t], q, sh)
                    if g < .5 * v:
                        S.bw += v
                    continue
                if p == Z:
                    if h in CCTP:           # Circle's message names who burned the USDC on the other chain
                        w = CCTP[h]
                        if w == a:
                            g = o = 0
                            for m_ in MINT:
                                x, y = S.take(S.c[m_], v - g)
                                g += x
                                o += y
                            S.put(S.h[t], q, o / g if g else 0)
                            if g < .9 * v:
                                S.ot['cctp-self'] += v - g
                        else:
                            S.put(S.h[t], q, 1.0 if w in tied else 0.0)
                            if w not in tied:
                                S.ot[w] += v
                        continue
                    g, o = S.back(Z, v, b)
                    if g > .5 * v:
                        S.put(S.h[t], q, o / g)
                        continue
                    if h in snd:        # the wallet's own transaction: a claim or a withdrawal
                        S.put(S.h[t], q, S.base())
                        if v > 1000:
                            S.unk += v
                    elif TXS.get(h) in tied:    # an owner's account supplied it for the wallet
                        S.put(S.h[t], q, 1.0)
                    else:
                        S.ot['mint'] += v
                        S.put(S.h[t], q, (S.mix() or 0) if v < 500 else 0.0)
                    continue
                g, o = S.back(p, v, b) if proto(p) else S.take(S.c[p], v)
                if proto(p):
                    if h in snd or p.startswith(LATE):        # the wallet asked for it: a withdrawal, a loan, earnings
                        f = o / g if g > .01 * v else S.base()
                        if g <= .01 * v and v > 1000:
                            S.unk += v
                    else:               # it came unasked: what it had been sent comes back, the rest is new money
                        x = max(0, v - g) if g < .8 * v else 0
                        f = (o + 0 * x) / (g + x) if g + x else 0
                        S.ot[p] += x
                    S.put(S.h[t], q, f or 0)
                else:
                    S.put(S.h[t], q, o / v if v else 0)
                    S.ot[p] += v - g
        else:
            for (p, t), q in U.items():
                x, y = S.take(S.h[t], q, p in tied and p not in shs)
                if p in tied and p not in shs:
                    if mode == 'own' and x - y > 0:
                        S.relabel((x - y) * px(t))
                    continue
                S.put(S.c[p], x * px(t), y / x if x else 0)
                S.last[p] = b
                if rep > 500 and proto(p):
                    S.repay(p, min(rep, x * px(t)), y / x if x else 0, d0)
    return S


TXS = {}
BW = {}
BEACON = '0xbeac0000000000000000000000000000000000ff'
SH = {}         # (paying Safe under the same owners, transaction) -> its owners' share at that payment, the lower of two accountings
CCTP = {}       # mint transaction -> the account that burned the USDC on the other chain
MINT = ('0xfd78ee919681417d192449715b2594ab58f5d002', '0xc4922d64a24675e16e1586e3e3aa56c06fabe907')
# protocols that pay out later, in a transaction of their own: redemptions, order settlement, bridges' own vaults
# Contracts that pay out money of their own or of other people, and not something the wallet had put in: an exchange's wallet, a bridge,
# a DAO's treasury, another multisig. They count as outsiders, like a person's account. Before 1 January 2027, 12:00 UTC, the replay took a
# payment that the wallet itself had called for as its own earnings, whoever paid it.
OUTSIDE = ('0xa9d1e08c', '0x4aa42145', '0x25f2226b', '0xa1116930', '0x464c71f6', '0x7a3a1c2d', '0xd92023e9', '0xc186fa91', '0x02fbb645')
LATE = ('0x7fc7c91d', '0x0c0d01ab', '0x32a6268f', '0x356b8d89', '0xde76a096', '0x6c96de32', '0x9008d19f', '0x96f6ef95', '0x88ad0951', '0x03b8e0ab', '0x02912516', '0x65661941', '0x4095f064', '0xa195608c', '0xa0d3707c', '0x889edc2e', '0x35fa1647', '0xcf5540ff', '0x62de59c0', '0x1231deb6', '0xdef171fe', '0x11111112', '0xa88800cd', '0xdef1fa4c', '0x3ef3d8ba', '0x37305b1c')


def proto(p):
    """a contract that isn't a Safe or a small wallet proxy"""
    n = CODE.get(p, 0)          # 23: a delegated account; 100: marks a Safe
    if p.startswith(OUTSIDE):
        return False
    return (n > 400 or p[:10] in ('0xce110a8c', '0x06738e4e', '0x51ffd980')) and p not in SAFES          # smaller: a Safe, a wallet proxy, an exchange's hot-wallet contract


SAFES = set()
KEEP = set()    # owners whose payments carry a share in SH but who stay owners
