---
id: koreanwoncoin-468b22aa-signed-shortcut-lost
format: 2
title: KRWC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only gasless permit approvals stop for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  name: KoreanWonCoin
  code: verified
  code_url: https://etherscan.io/address/0x468b22aa278c8e019fac7d65ce398346cb2f2e90#code
  copies: 8
  family: 232afbec7656248cd388801aa72451aa
  upgradeable: 'no'
  admin: '0x04b1c20502a77a318a0c49bbcb6ee685548d51e4'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, after moving a holder account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  file: KoreanWonCoin.sol
  lines:
  - 4177
  - 4182
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves the spender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  file: KoreanWonCoin.sol
  lines:
  - 433
  - 435
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: name
  call: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  fn: name()(string)
  is: Korean Won Coin
  says: the token's name
  for:
  - what
- id: owner
  call: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  fn: owner()(address)
  is: '0x04b1c20502a77a318a0c49bbcb6ee685548d51e4'
  says: the owner at the block
  for:
  - what
  - whose
- id: supply
  call: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 base units
  for:
  - what
  - whose
- id: owner-balance
  call: '0x468b22aa278c8e019fac7d65ce398346cb2f2e90'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04b1c20502a77a318a0c49bbcb6ee685548d51e4'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-468b22aa, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit is ECDSA-only; approve stays open; the owner holds the whole supply at the block: PQ-19, INFORMATIONAL."
  claims: "6f1f4ec7f0f0876ce06541646e65967ebce8bf4846b400bcde4a4878d46d9d23"
related: []
---

## What happens

Korean Won Coin lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. At this block the owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x468b22aa278c8e019fac7d65ce398346cb2f2e90#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x468b22aa278c8e019fac7d65ce398346cb2f2e90#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 4160-4183) hashes the EIP-712 Permit struct, recovers the signer with ECDSA.recover (line 4177) and reverts unless it equals the owner argument (line 4178), then calls _approve. Under EIP-8151 a recovered owner with real code returns nothing, so permit reverts for that holder. approve (lines 433-437) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. Nothing in the token is locked by the change. The owner (an EOA at the block, 8 transactions sent) holds the entire 1e27 supply; it can mint, pause and unpause.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector and permit has no code-size branch.
- Ruled out: a path that breaks by itself: the recovery goes through the precompile with all gas forwarded (OpenZeppelin ECDSA), so no fixed gas amount is involved.
- Ruled out: proxy or clone use: the address is not a proxy and, per the full logs up to block 26,720,000, no proxy points at it and no small clone names it.
- Ruled out: unfixed: the token holds no ETH and nothing behind permit or approve leaves by a 2,300-gas transfer; the amended text (a vouching wallet) covers this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
