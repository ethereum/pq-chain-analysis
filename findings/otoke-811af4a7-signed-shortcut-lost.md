---
id: otoke-811af4a7-signed-shortcut-lost
format: 2
title: Otoke holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x811af4a79f44a05db833ee446c928c25897cc90c'
  name: Otoke
  code: verified
  code_url: https://etherscan.io/address/0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0#code
  proxy_of: '0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0'
  copies: 2
  family: 824821d633c51aa5347442f813e905fc
  upgradeable: 'yes'
  admin: '0x58e67b536265aea2b1620598981ca15c077ebb80'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that move their accounts to real code to set allowances with approve instead of signed permits.
evidence_level: source
checks:
- id: name
  call: '0x811af4a79f44a05db833ee446c928c25897cc90c'
  fn: name()(string)
  is: Otoke
  says: the proxy answers as the Otoke token
  for:
  - what
- id: supply
  call: '0x811af4a79f44a05db833ee446c928c25897cc90c'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000'
  says: the proxy is initialized and 50 million tokens exist
  for:
  - notes
- id: not-paused
  call: '0x811af4a79f44a05db833ee446c928c25897cc90c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-recover
  source: '0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-direct
  source: '0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-811af4a7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Otoke proxy: permit accepts only the holder''s ECDSA signature (no ERC-1271); approve stays open
    and the pause blocks neither; 50,000,000 supply. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "c4e835a7e61e1b207c151c59c42216878f5cb6db458ac1ae82fa04cfda145e12"
related: []
---

## What happens

Otoke is an upgradeable ERC-20 token whose permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; approve by a direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0#code) recovers the signer with ECDSA and reverts unless it is the holder.
- [approve](https://etherscan.io/address/0xb6a1f4f26e52b921f3d2ffa81df4f335367105d0#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the Otoke implementation (OpenZeppelin v5 ERC20PermitUpgradeable). permit checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover (ecrecover) and reverts with ERC2612InvalidSigner unless it equals the owner argument, then calls _approve. No ERC-1271 branch exists. approve sets the caller's own allowance through the same _approve. Neither permit nor approve is gated by the pause flag: whenNotPaused sits only on _update (transfers, mint, burn); the token is not paused at the block. The owner can pause, unpause and mint up to the cap, but cannot approve on a holder's behalf.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none; the sources hold no isValidSignature.
- Ruled out: a closed path: the token is not paused at the block, and permit is not gated by the pause flag anyway.
- Ruled out: an unused implementation: the proxy itself answers name() Otoke and a total supply of 50,000,000 tokens at the block.
- Ruled out: a rated issue: the recovery goes through the library with no fixed gas, and a permit is spent once when submitted, so no other party relies on a signature checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
