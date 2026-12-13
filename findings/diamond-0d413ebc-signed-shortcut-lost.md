---
id: diamond-0d413ebc-signed-shortcut-lost
format: 2
title: DIAMOND token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d413ebc6644018e3424aa11bb328e0944309b3c'
  name: DIAMOND
  code: verified
  code_url: https://etherscan.io/address/0x4ee451bd985732ddaa683f9f37449193903d42c5#code
  proxy_of: '0x4ee451bd985732ddaa683f9f37449193903d42c5'
  copies: 5
  family: c4d5a4a8569c96d743dd88d0ef628d6e
  upgradeable: 'yes'
  admin: '0x56ebff2a945ccba7b5239bcfa59705a60fd5ab12'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit
  source: '0x4ee451bd985732ddaa683f9f37449193903d42c5'
  file: DIAMOND.sol
  lines:
  - 1925
  - 1926
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the token holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4ee451bd985732ddaa683f9f37449193903d42c5'
  file: DIAMOND.sol
  lines:
  - 575
  - 578
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x4ee451bd985732ddaa683f9f37449193903d42c5'
  file: DIAMOND.sol
  lines:
  - 552
  - 554
  has: _transfer(owner, to, amount);
  says: each holder moves its own balance, so the tokens belong to their holders
  for:
  - whose
- id: no1271
  bytecode: '0x4ee451bd985732ddaa683f9f37449193903d42c5'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271oz
  bytecode: '0x4ee451bd985732ddaa683f9f37449193903d42c5'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 selector either
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0d413ebc6644018e3424aa11bb328e0944309b3c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no DIAMOND tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d413ebc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DIAMOND proxy running a verified OpenZeppelin permit token: permit accepts only the holder''s
    ECDSA signature, with no ERC-1271 selector in either form in the proxy or the implementation, beside a direct
    approve; not paused. A holder whose account takes real code loses only permit: a migration notice under PQ-19,
    INFORMATIONAL (re-rated from the study''s LOW). The total supply is 0 at the block and the card says so. The
    deployer still holds the admin and minter roles and is a live key, so the token is dormant and in use, not a
    retired copy. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DIAMOND.sol 1925-1926 permit requires ECDSA signer == owner; approve (575-578) uses the caller; no ERC-1271 selector; totalSupply 0 and paused() false on the node"
  claims: "e7d57a28a02a3222d905a9f4cbd7da9f59c75e6a6f2b04dbefcbcf03ef2c5e18"
related: []
---

## What happens

DIAMOND is a token whose holders approve a spender either by an ECDSA-signed permit or by calling approve themselves. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No DIAMOND tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x4ee451bd985732ddaa683f9f37449193903d42c5#code) recovers the signer with ECDSA and requires it to be the holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x4ee451bd985732ddaa683f9f37449193903d42c5#code) sets an allowance from the caller's own tokens with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot holds 0x4ee451bd…42c5 (DIAMOND, OpenZeppelin ERC20PermitUpgradeable 4.x). permit (DIAMOND.sol lines 1910-1929) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 1925) and requires signer == owner (line 1926), then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (lines 575-578) sets the caller's allowance directly and stays open. _approve has no pause guard; the token is not paused at the block. totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: erc1271: neither the implementation nor the proxy code contains 0x1626ba7e or the OpenZeppelin 5.6 shifted form 0x0b135d3f; permit compares only the recovered address.
- Ruled out: unused-implementation: the address is the initialized proxy (name() returns DIAMOND through it, implementation slot points to 0x4ee451bd…), not the bare implementation.
- Ruled out: path-closed: totalSupply is 0 at the block, but mint (MINTER_ROLE) can add tokens and permit sets allowances regardless of balance, so the path is not closed for good; the card states the zero supply.
- Ruled out: breaks-by-itself: the recovery forwards all gas (OpenZeppelin ECDSA uses the ecrecover builtin); no replay is listed for this family.
- Ruled out: copies: four other addresses run this implementation's family; they are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
