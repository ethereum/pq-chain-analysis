---
id: zaiv2-1a9a0f79-signed-shortcut-lost
format: 2
title: ZAIv2 permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  name: ZaiV2
  code: verified
  code_url: https://etherscan.io/address/0x1a9a0f79660c4abda4818d0d215903217016578e#code
  copies: 5
  family: d78606ef42f3876694cf1783916dc343
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit no longer accepts their signatures.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  file: ZaiV2.sol
  lines:
  - 1685
  - 1686
  has: address recovered = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  file: ZaiV2.sol
  line: 1692
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the owner's own tokens
  for:
  - evidence-1
  - what
  - whose
- id: approve-direct
  source: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  file: ZaiV2.sol
  lines:
  - 348
  - 349
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: supply-zero
  call: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ZAIv2 is in circulation at the block
  for:
  - what
- id: swapped-zero
  call: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  fn: oldZaiSwapped()(uint256)
  is: '0'
  says: no old ZAI has ever been swapped into ZAIv2 here
  for:
  - what
- id: old-zai
  storage: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  slot: '0xa'
  is: '0x0000000000000000000000009d1233cc46795e94029fda81aaadc1455d510f15'
  says: the swap burns the mainnet ZAI token 0x9d12...0f15
  for:
  - what
- id: old-zai-supply
  call: '0x9d1233cc46795e94029fda81aaadc1455d510f15'
  fn: totalSupply()(uint256)
  is: '3794499798045641909743504734440'
  says: old ZAI still has holders who could swap
  for:
  - what
- id: swap
  source: '0x1a9a0f79660c4abda4818d0d215903217016578e'
  file: ZaiV2.sol
  lines:
  - 1839
  - 1855
  has: _mint(from, mintAmount);
  says: burnAndSwap, open to anyone, mints ZAIv2 for old ZAI a holder approved
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a9a0f79, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ZAIv2 permit is ECDSA-only, direct approve open; dormant (supply
    0) but anyone holding old ZAI can mint via burnAndSwap. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8e7e50f244446e7e836f0e5b2b2bac30fc85d56ce2da4a7166e1b3c38de4cd81"
related: []
---

## What happens

ZAIv2 lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is dormant: no ZAIv2 exists and no old ZAI was swapped, but any old ZAI holder can still swap in.

## Evidence

- [permit](https://etherscan.io/address/0x1a9a0f79660c4abda4818d0d215903217016578e#code) approves only when the ECDSA-recovered address equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

permit (ZaiV2.sol lines 1662-1693) builds the EIP-712 digest with nonces[owner]++, recovers it with ecrecover (line 1685), requires recovered == owner (line 1686) and calls _approve(owner, spender, value) (line 1692). There is no ERC-1271 path. approve (lines 348-349) sets the caller's allowance with no signature. Supply only enters through burnAndSwap (lines 1839-1855), which burns old ZAI the holder approved (token at storage slot 10, 0x9d12...0f15) and mints ZAIv2 at 100:1 up to MAX_ZAI_SWAPPABLE, or through mint by a minter.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector and permit has none (lines 1685-1692).
- Ruled out: path closed for good: totalSupply and oldZaiSwapped are 0 at the block, but the old ZAI token has a supply and burnAndSwap is open to anyone, so tokens and permits can appear again.
- Ruled out: a gas or rechecked-signature issue: permit uses the plain ecrecover builtin with all gas and checks a fresh signature once.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
