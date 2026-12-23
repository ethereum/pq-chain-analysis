---
id: zecswap-eb3a00bc-signed-shortcut-lost
format: 2
title: ZecSwap escrow keys that take real code lose the relayed ready signature
status: confirmed
severity: INFORMATIONAL
justification: An escrow key that moves its account to real code loses the signed ready but can still call ready
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  name: ZecSwap
  code: verified
  code_url: https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 138
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell escrowing users to have a signed Ready land on chain, or call ready from the escrow key itself, before
  that key takes real code.
evidence_level: source
checks:
- id: reverse-maker
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 295
  has: terms.user,
  says: openReverse stores the escrowing user's key as the swap's maker
  for:
  - what
- id: rws-only-reverse
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 320
  has: if (reverseFunding[id].refundNote == 0) revert WrongStage();
  says: readyWithSig acts only on reverse escrows
  for:
  - what
- id: rws-check
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 321
  has: _checkSignature(terms.maker, keccak256(abi.encode(READY_TYPEHASH, id, deadline)), signature);
  says: readyWithSig needs the stored maker's signature over Ready
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 536
  has: if (recovered == address(0) || recovered != signer) revert BadSignature();
  says: the ecrecover result must equal the named signer; there is no other check
  for:
  - evidence-1
  - justification
  - what
- id: ready-direct
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 347
  has: if (msg.sender != terms.maker) revert Unauthorized();
  says: ready lets the stored maker mark the swap ready by calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: railgun
  call: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  fn: RAILGUN()(address)
  is: '0xFA7093CDD9EE6932B4eb2c9e1cde7CE00B1FA4b9'
  says: Railgun is set, so reverse escrows can still be opened
  for:
  - what
- id: tx-r2
  tx: '0x6b477676bc90f6e64b83a55e34865bbd34f929a148c13e1690a3fc433aedf93d'
  to: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  ok: true
  says: readyWithSig (selector 0xc144f12b) from relayer 0xc175f598, block 26,386,764, for key 0xcbf3e63d
  for:
  - evidence-2
- id: key2
  code: '0xcbf3e63d28d70ff5765cfbe682ab377536e810cf'
  is: empty
  says: the escrow key that signed that Ready has no code
  for:
  - evidence-2
- id: key2-nonce
  nonce: '0xcbf3e63d28d70ff5765cfbe682ab377536e810cf'
  is: 0
  says: that key has never sent a transaction
  for:
  - evidence-2
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  is: '137839301'
  says: ZecSwap holds 137.84 USDC at the block
  for:
  - whose
- id: maker-bal
  call: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x4370eeaa6becf1daef21deeb0379eb7f6caef7ef'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '137839301'
  says: all of it is the inventory of 0x4370eeaa
  for:
  - whose
- id: deploy
  tx: '0x9a1f10e785f6bed8c9e3dbe17d85adc9e70844ee8694468b991d688518bea7ee'
  ok: true
  says: 0x4370eeaa's transaction that created this contract, block 26,250,774
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb3a00bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/justification: the escrow key''s refund exit (refundPayout, rescue) is signature-only
    with no direct call, so this contract''s root issue is PQ-16, not a lost shortcut beside a direct ready.; impact:
    a key that takes code while its escrow is unreadied can only be refunded, and the refund cannot leave without
    its signature: funds-locked, not liveness.; action: signing Ready early is useless, ecrecover runs at execution;
    the signed Ready (and any refundPayout) must land on chain before the k (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZecSwap (verified): in a reverse escrow, readyWithSig accepts only the escrow key''s ECDSA signature,
    with no ERC-1271 path, and the key can do the same by calling ready directly. A key whose account takes real
    code loses only the relayed ready: PQ-19, INFORMATIONAL (was LOW), liveness; whose operator (the held USDC is
    the deployer''s inventory). Refuter objections, resolved by me: (1) pattern and impact: the refuter showed that
    money a refund returns leaves only through refundPayout or rescue, which need the key''s own signature, so a
    migrated key locks it. That is true and is exactly the filed own-signature-only-exit card on this address (PQ-16),
    so this card keeps the ready step only; I added that to ruled_out. (2) action: a Ready signed earlier but relayed
    after the key takes code fails, since the signature is checked when readyWithSig runs; reworded the action to
    say the signed Ready must land on chain, or ready be called directly, before the key takes real code. openReverse
    (entry by own signature, no direct twin) is noted in ruled_out and is not filed here. Refuter''s answer kept
    as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readyWithSig requires an exact ecrecover match of terms.maker (ZecSwap.sol:321, 536), while ready lets that key do the same _ready directly (347)"
  claims: "e1b3a7a762e80f5b97e0dd2ceae78449c119028138f258912e5437fd92194ddd"
related: []
---

## What happens

In a reverse escrow, ZecSwap lets the escrowing user's key mark the escrow ready with an ECDSA signature a relayer sends, or by calling ready itself. If that key's account takes real code, the signature stops counting and only the direct call is left; an EIP-7702 delegation keeps working.

## Evidence

- [readyWithSig](https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code) accepts only an exact ecrecover match of the escrow key; ready accepts a direct call from that key.
- [A readyWithSig on 2026-11-10](https://etherscan.io/tx/0x6b477676bc90f6e64b83a55e34865bbd34f929a148c13e1690a3fc433aedf93d) was relayed for an escrow key that has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

openReverse (lines 262-313) checks the escrowing user's signature and opens a swap whose stored maker is that user's key (Terms(terms.user, ...), lines 294-295), and records a refund note (line 307). readyWithSig (315-323) requires such a reverse escrow (line 320) and calls _checkSignature on terms.maker (line 321); _checkSignature (528-537) builds the EIP-712 digest, recovers with ecrecover and reverts unless the result equals that key. ready (345-349) does the same state change (_ready, 351-356) when msg.sender is terms.maker. Under EIP-8151 a key whose account has real code no longer recovers, so only the direct ready call is left; a delegation still recovers. At the block RAILGUN is set, so reverse escrows can still be opened; the last readyWithSig found (0x6b477676, block 26,386,764) was sent by relayer 0xc175f598 for key 0xcbf3e63d, which has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for keys with code: _checkSignature has none (lines 528-537).
- Ruled out: a signature others relied on and that is checked later: Ready attests the counterparty's ZEC deposit, but the escrowing user can already refund an escrow that is not ready (line 523) without migrating, so migrating adds nothing.
- Ruled out: a closed path: RAILGUN() is set at the block, and openReverse can still open reverse escrows.
- Ruled out: payout, refundPayout and rescue: no direct call does the same; they are the separate own-signature-only-exit card on this address. openReverse has no direct twin (only it writes reverseFunding, line 307), so it is not a shortcut either; it is an entry by the user's own signature and is not folded here.
- Ruled out: a break with nobody migrating: the recovery takes all gas; the tight relayer gas limits on readyWithSig are the separate sender-gas-limits card on this address. The dossier's replay (0x01481d8c) is a payout, not a readyWithSig, and is not cited.
- Ruled out: funds locked for this key: in a reverse escrow, money that a refund returns leaves only through refundPayout or rescue, which need the escrow key's own ECDSA signature (lines 337-338, 424-425); that loss is the own-signature-only-exit card on this address, and this card covers only the ready step.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
