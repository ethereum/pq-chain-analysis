---
id: contract-7e4b6f2b-entry-by-own-signature-only
format: 2
title: Perpetual WETH traders whose accounts take real code can open no positions
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a trader moves its own account to real code; the 1 WETH held is the owner's.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  label: Perpetual | WETH (its name())
  code: bytecode
  code_url: https://etherscan.io/address/0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a#code
  copies: 1
  admin: '0xdee5fd8f1eeab5e6b9a474b27267ae924c6045e0'
value:
  usd: 1805
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders to keep an EIP-7702 delegation or open positions before their accounts take real code; the
  owner needs to do nothing.
evidence_level: bytecode
checks:
- id: enter1
  bytecode: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  has: 63959f04d1
  says: signed position entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: enter2
  bytecode: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  has: 635efb4f8e
  says: second signed position entry
  for:
  - action
  - what
- id: no1271
  bytecode: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271
  for:
  - notes
- id: paused
  call: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  is: '1000000000000000000'
  says: holds 1 WETH
  for:
  - justification
  - whose
- id: owner-wd
  call: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  data: '0x560b65f70000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xdee5fd8f1eeab5e6b9a474b27267ae924c6045e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner withdraws the WETH by a direct call
  for:
  - justification
  - whose
- id: owner-wd-other
  call: '0x7e4b6f2bd727cee88e59bb5c57234dee8d2c612a'
  data: '0x560b65f70000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: nobody else can
  for:
  - justification
  - whose
- id: owner-live
  nonce: '0xdee5fd8f1eeab5e6b9a474b27267ae924c6045e0'
  min: 53
  says: owner EOA is live
  for:
  - action
- id: tx
  tx: '0x49f74c450793453e2ea711554da5c7823b517291800292b6a991dc653a2da484'
  ok: true
  says: a signed entry succeeded
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e4b6f2b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified positions contract (read from a decompile). A whitelisted operator opens a position only
    with the trader''s own ECDSA signature: no ERC-1271 path and no direct call. Moved signed-shortcut-lost LOW
    -> entry-by-own-signature-only INFORMATIONAL PQ-21. Exits are not signature-only: 0x7446da65 and 0xf2cef5fb
    pay WETH out to the stored trader on its signature, but 0x2a33bfeb and 0xbb6ea4c7 pay the same trader with no
    signature (operator only, while not paused). The 1 WETH held is the owner''s, who withdraws it directly. No
    call in 90 days and recoveries date from 2019, but it is not paused and was never retired. Candidate on decompiled
    evidence. The refuter agreed and settled the author''s open question about the exits.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed entry 0x959f04d1/0x5efb4f8e present, no ERC-1271, not paused, entry tx succeeded; no direct entry; owner withdraws the WETH directly (checks enter1, enter2, owner-wd)"
  claims: "4810e9bcfaaabf196740b4c57504539dbe1df8829852645796b3ef2b3a24878d"
related: []
---

## What happens

This unverified contract opens a position only when a whitelisted operator submits it with the trader's ECDSA signature. A trader whose account takes real code can open no position; an EIP-7702 delegation keeps working. The contract is not paused and nobody called it in the last 90 days.

## Evidence

- [Entry](https://etherscan.io/tx/0x49f74c450793453e2ea711554da5c7823b517291800292b6a991dc653a2da484) by an operator through 0x959f04d1, which requires the signature to recover the named trader.

## Reviewer notes

### Mechanism

0x5efb4f8e and 0x959f04d1 require msg.sender to be whitelisted (map at slot 1, set by owner-only 0xd1f8ad91) and the contract unpaused, recover the order hash with ecrecover, require it to equal the named trader (first argument), then call userTransfer on the vault 0xd0eabb51 (slot 15) for the trader's amount. No function opens a position by the trader's own call. The owner 0xdee5fd8f (an EOA, nonce 53) withdraws this contract's WETH with 0x560b65f7. Read from the decompiled bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct entry: every position-opening function requires a whitelisted caller and the trader's signature.
- Ruled out: an ERC-1271 path: no 0x1626ba7e selector in the code.
- Ruled out: locked funds here: the 1 WETH is withdrawn by the live owner directly; others revert.

### Questions

- 0x7446da65 and 0xf2cef5fb also recover a signature and compare it with the position's stored trader; the decompiler did not resolve what they do after the check. If they release a trader's funds and the operator-only settle paths (0x2a33bfeb, 0xbb6ea4c7) do not cover the same act, an own-signature exit notice may also apply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
