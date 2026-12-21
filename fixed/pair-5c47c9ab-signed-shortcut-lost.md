---
id: pair-5c47c9ab-signed-shortcut-lost
format: 2
title: Fractional token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; approve by direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  name: Pair
  code: verified
  code_url: https://etherscan.io/address/0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e#code
  copies: 69
  family: 029dd84e708de49a39113be1b533ccda
  upgradeable: 'no'
value:
  usd: 4614
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: approve sets an allowance by direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reserves
  source: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  file: src/Pair.sol
  lines:
  - 602
  - 606
  has: address(this).balance
  says: the ETH held is the pool's reserve
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  is: '2556853578163894292'
  says: the pool holds about 2.56 ETH
  for:
  - whose
- id: closed
  call: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  fn: closeTimestamp()(uint256)
  is: '0'
  says: the pool has not been closed
  for:
  - what
- id: supply
  call: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  fn: totalSupply()(uint256)
  is: '160000000000000000000'
  says: fractional supply at the block
  for:
  - what
- id: supply-old
  call: '0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e'
  fn: totalSupply()(uint256)
  at: 25800000
  is: '160000000000000000000'
  says: the same supply at block 25,800,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c47c9ab-s, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Caviar-style NFT pool Pair (verified): its fractional token''s permit (solmate ERC20) recovers
    with ecrecover against the named holder, with no ERC-1271 path, while approve sets the same allowance directly.
    A holder whose account takes real code loses only permit: a migration notice (PQ-19), re-rated from the old
    LOW to INFORMATIONAL. The pool is open (closeTimestamp 0) and dormant (supply equal at block 25,800,000 and
    at the block); the 2.56 ETH held is the pool''s reserve. The Reservoir oracle signature wrap checks lives in
    the separate filter contract 0xa030cbd4, a row of its own. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pair inherits solmate ERC20 unchanged: permit (ERC20.sol 130, 154) requires ecrecover to equal owner, and approve (line 68) sets the same allowance by direct call"
  claims: "f378f9afa50a80fc4d283a6aadee99356b7e5b96f2a8a88c451f733fe4e4c7f3"
related: []
---

## What happens

This NFT pool's fractional token takes a signed permit, checked by ECDSA against the holder. A holder whose account takes real code loses permit; a direct approve still works, as does an EIP-7702 delegation. The pool is open, and its supply did not change for months before the block.

## Evidence

- [permit](https://etherscan.io/address/0x5c47c9ab05716d26d6e339eb19d2be3a0b0b097e#code) recovers the signer with ecrecover and requires it to be the owner; approve sets the same allowance by direct call.

## Reviewer notes

### Mechanism

Pair inherits solmate ERC20 for its fractional token. permit (ERC20.sol lines 116-159) recovers the signer of an EIP-2612 message with ecrecover (line 130) and requires it to equal owner (line 154), then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing and permit reverts. approve (line 68) sets the same allowance from msg.sender. The pool's ETH reserve is address(this).balance (Pair.sol lines 602-606) and backs LP and fractional holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 69 addresses run this code.
- Ruled out: The Reservoir oracle signature in wrap is checked by a separate filter contract called externally, not by this address; that signer belongs to the filter's own row.
- Ruled out: A fixed gas amount: the recovery is a plain ecrecover call forwarding all gas.
- Ruled out: Pool closed: closeTimestamp is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
