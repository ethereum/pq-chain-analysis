---
id: bullpair-0adbb603-signed-shortcut-lost
format: 2
title: LP holders lose signed permit approvals once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still approve with a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  name: BullPair
  code: verified
  code_url: https://etherscan.io/address/0x0adbb60377faa9b71be36e43f8a96363092eb30d#code
  copies: 3
  family: da56d4885ec3703061c1bb37131b7593
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once a holder's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  file: BullPair.sol
  line: 406
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  file: BullPair.sol
  lines:
  - 407
  - 411
  has: recoveredAddress == owner
  says: the recovered address must be the owner named in the call, then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  file: BullPair.sol
  lines:
  - 356
  - 359
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  file: BullPair.sol
  lines:
  - 641
  - 661
  has: _mint(to, liquidity);
  says: mint is external with no access gate and gives LP tokens to the liquidity provider
  for:
  - what
  - whose
- id: supply
  call: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: listed
  call: '0x5e7cfe3db397d3df3f516d79a072f4c2ae5f39bb'
  fn: getPair(address,address)(address)
  args:
  - '0x7d3258c5f0ef16598458c99b8af2154e74aeb5b0'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x0adbb60377faa9b71be36e43f8a96363092eb30d'
  says: the factory lists this address as the pair of its two tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0adbb603, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullPair LP permit is ECDSA-only and approve does the same by direct call: INFORMATIONAL under
    PQ-19 (was LOW). Empty pair at the block, mint open to anyone. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (BullPair.sol:406-411) with no ERC-1271 branch; approve (356-359) remains; totalSupply 0 and getPair re-read on node"
  claims: "9c5cfa05987d00e60f0d040ae22f6c050bcd703afe28b08e35b03c3dd826f29b"
related: []
---

## What happens

This pair's LP token lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. The pair is empty at this block: no LP tokens exist, and anyone can add liquidity.

## Evidence

- [permit](https://etherscan.io/address/0x0adbb60377faa9b71be36e43f8a96363092eb30d#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x0adbb60377faa9b71be36e43f8a96363092eb30d#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (BullPair.sol lines 380-415) builds the EIP-712 digest over owner, spender, value, the owner's nonce and the deadline, recovers it with ecrecover (line 406), requires the result to be nonzero and equal to owner (lines 407-410), and calls _approve(owner, spender, value). approve (lines 356-359) calls _approve(msg.sender, spender, value) directly. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner while approve still works. The pair is registered in its factory (getPair returns this address) but its LP supply is zero at the block; mint (lines 641-665) is open to anyone who sends both tokens, so LP holders can appear later.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch in permit: there is none (lines 380-415); a holder with real code simply loses the permit.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (plain ecrecover forwards all gas), and nobody relies on a permit signature after the fact.
- Ruled out: unused implementation: the address is initialized (factory, token0 and token1 are set) and the factory lists it as its pair; it is not a proxy.
- Ruled out: path closed: mint and permit have no pause or owner gate, so the path stays open although the supply is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
