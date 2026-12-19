---
id: collateral-330adbac-signed-shortcut-lost
format: 2
title: Tarot collateral permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for holders who move to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  name: Collateral
  project: tarot
  code: verified
  code_url: https://etherscan.io/address/0x330adbac6f135871756d9514da3ebe4eb9e2f832#code
  copies: 5
  family: 1a7898b3e8db4f4fb938759f7f082e8b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve by direct call, not by signed permit, once your account takes real code.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  file: contracts/TarotERC20.sol
  lines:
  - 137
  - 141
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the signature is recovered with ecrecover and must equal the owner named in the call; there is no ERC-1271
    path
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  file: contracts/TarotERC20.sol
  lines:
  - 148
  - 168
  has: _approve(owner, spender, value);
  says: permit sets the token allowance after the signature check
  for:
  - what
- id: approve
  source: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  file: contracts/TarotERC20.sol
  lines:
  - 84
  - 87
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  file: contracts/PoolToken.sol
  lines:
  - 52
  - 70
  has: _mint(minter, mintTokens);
  says: deposits of the underlying mint pool shares to the depositor, so what the pool holds is its depositors'
  for:
  - whose
- id: supply
  call: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  fn: totalSupply()(uint256)
  is: '12036667777684615'
  says: pool shares are outstanding at the block
  for:
  - whose
- id: factory
  call: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  fn: factory()(address)
  is: '0x1cafcb9f3b5a152b1553bc2c688ba6a18054b653'
  says: the pool was initialized by its factory
  for:
  - notes
- id: underlying
  call: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  fn: underlying()(address)
  is: '0x9c66a692d13b0ecc9f06f3b4a5794d79dac829ce'
  says: the pool's underlying token is a Tarot vault token
  for:
  - what
- id: vault-pair
  call: '0x9c66a692d13b0ecc9f06f3b4a5794d79dac829ce'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the vault token's pair includes WETH
  for:
  - what
- id: held
  call: '0x9c66a692d13b0ecc9f06f3b4a5794d79dac829ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  is: '12036667777684620'
  says: the pool holds vault tokens at the block
  for:
  - what
- id: name
  call: '0x330adbac6f135871756d9514da3ebe4eb9e2f832'
  fn: name()(string)
  is: Tarot Collateral
  says: the contract names itself a Tarot collateral pool on chain
  for:
  - project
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
- who: r-330adbac, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); Tarot Collateral pool in use (shares outstanding), permit
    ecrecover only, approve stays; path live; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (TarotERC20.sol:148-168) needs ecrecover == owner (137-141) with no ERC-1271 path, unguarded and live; approve (84-87) does the same act directly; pool initialized with shares outstanding."
  claims: "658bc8e65ae98e03468e31cf3076460082644d116316dcc35ffd764c19a65ab8"
related: []
---

## What happens

This Tarot collateral pool holds vault tokens of a WETH pair and lets a holder grant an allowance by a signed permit, checked with plain ecrecover against the named owner. A holder whose account takes real code loses the permit; approve by direct call still works, as does an EIP-7702 delegation.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x330adbac6f135871756d9514da3ebe4eb9e2f832#code) requires the ecrecover result to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x330adbac6f135871756d9514da3ebe4eb9e2f832#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (TarotERC20.sol 148-168) calls _checkSignature (109-142), which requires deadline >= block.timestamp, builds the EIP-712 digest with the owner's nonce, calls ecrecover and requires the result to be non-zero and equal to the owner named in the call; then it sets the allowance. No pause, owner or factory flag guards permit, so the signed path is live at the block; its only guards are the deadline and the nonce, both supplied by the signer. approve (84-87) sets the same mapping for msg.sender. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit fails for that owner only. Nothing is locked: transfer, redeem through the pool and approve take no signature. The address is initialized: factory, underlying and borrowables are set, and shares are outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an unused implementation or idle copy: the address is initialized by its factory, with an underlying vault token it holds and a non-zero totalSupply at the block (calls factory, underlying, held, supply); this is the address users hold, not a proxy implementation.
- Ruled out: an ERC-1271 or code-size branch: _checkSignature uses raw ecrecover only (TarotERC20.sol 137-141).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.
- Ruled out: a signature re-checked later: the permit is checked in the same call that sets the allowance.
- Ruled out: other signed paths in Collateral.sol: it adds no signature check of its own; other addresses running this code are separate rows and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
