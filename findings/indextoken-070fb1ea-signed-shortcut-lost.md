---
id: indextoken-070fb1ea-signed-shortcut-lost
format: 2
title: The OG Index share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder's signed approval is lost after its own move to real code; approve() still works directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  name: IndexToken
  code: verified
  code_url: https://etherscan.io/address/0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2#code
  copies: 2
  family: 1c255fc9f72cb9f2cf179ce448dd2a21
  upgradeable: config-only
  admin: '0x2e2f67a0cb2bdcbfefe88b5af5635e315e9dc27e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to grant allowances with approve() instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, passing all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
- id: permit-allowance
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 366
  has: sstore(keccak256(0x2c, 0x34), value)
  says: a valid permit sets an allowance over the holder's own shares
  for:
  - whose
- id: approve-direct
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  lines:
  - 172
  - 179
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: name-src
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: src/IndexToken.sol
  line: 57
  has: contract IndexToken is ERC20,
  says: the code this clone runs is the verified contract IndexToken
  for:
  - name
- id: clone
  bytecode: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  has: 363d3d37363d7344dd3790b838b0616f5db0a2d389dad24d1892665af4
  says: the address is a minimal clone that delegate-calls the fixed implementation 0x44dd3790...
  for:
  - evidence-2
  - upgradeable
- id: clone-size
  code: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  is: contract
  bytes: 44
  says: the clone is 44 bytes and has no function of its own to change its target
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgrade function
  for:
  - upgradeable
- id: permit-live
  call: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: permit runs at the block and rejects a signature that does not recover the owner
  for:
  - what
- id: supply
  call: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  fn: totalSupply()(uint256)
  is: '995612385680388'
  says: the index has shares in circulation at the block
  for:
  - evidence-2
  - what
  - whose
- id: last-use
  tx: '0x5a8f7a40dd60df15c70bd99da15ea53ba5573dd9d53a05d6adb9f6d87768aa3f'
  to: '0x2e2f67a0cb2bdcbfefe88b5af5635e315e9dc27e'
  ok: true
  says: a transaction through the index's factory succeeded at block 26,146,423 (2026-10-08)
  for:
  - what
- id: last-log
  logs: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  topic: '0x60fceeded4d15d0e0516c691f31f6fd8b5c73957ad2bfd260934558477360541'
  from: 26145000
  to: 26146423
  min: 1
  says: the index itself emitted an event in that transaction's block
  for:
  - what
- id: set-paused
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: src/IndexToken.sol
  lines:
  - 246
  - 247
  has: if (msg.sender != factory) revert CallerIsNotFactory();
  says: only the factory can pause or resume mints (setMintsPaused)
  for:
  - admin
  - upgradeable
- id: set-blend
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: src/IndexToken.sol
  lines:
  - 267
  - 268
  has: if (msg.sender != factory) revert CallerIsNotFactory();
  says: only the factory can change the liquidity blend (setBlend)
  for:
  - admin
  - upgradeable
- id: set-plan
  source: '0x44dd3790b838b0616f5db0a2d389dad24d189266'
  file: src/IndexToken.sol
  lines:
  - 288
  - 289
  has: if (msg.sender != factory) revert CallerIsNotFactory();
  says: only the factory can swap the liquidity plan (setPlan)
  for:
  - admin
  - upgradeable
- id: factory
  call: '0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2'
  fn: factory()(address)
  is: '0x2e2f67a0cb2bdcbfefe88b5af5635e315e9dc27e'
  says: the factory that alone can reconfigure this index
  for:
  - admin
- id: factory-owner
  call: '0x2e2f67a0cb2bdcbfefe88b5af5635e315e9dc27e'
  fn: owner()(address)
  is: '0x498e93bc04955fcbac04bcf1a3ba792f01dbaa96'
  says: the factory's owner at the block
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-070fb1ea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: admin is not none and upgradeable is config-only: the immutable factory 0x2e2f67a0cb2bdcbfefe88b5af5635e315e9dc27e
    (owner 0x498e93bc04955fcbac04bcf1a3ba792f01dbaa96) can pause mints, change blend and swap the liquidity plan;
    the card''s text and rating otherwise hold (the card was edited after this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IndexToken clone: permit accepts only ECDSA, no ERC-1271; approve stays open. Live. Migration
    notice: INFORMATIONAL (PQ-19), from LOW. Refuter''s objection (admin) resolved: upgradeable is config-only and
    the admin is the factory 0x2e2f67a0, backed by checks.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4cf50da11b3733ab868b49c67b0717c328f01fdd7cebc2ba267855fba7ef1aab"
related: []
---

## What happens

This index token, in use at the block, lets a holder grant an allowance by an ECDSA-signed permit, a path with no pause. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve() still works.

## Evidence

- [permit](https://etherscan.io/address/0x44dd3790b838b0616f5db0a2d389dad24d189266#code) recovers the signer with ecrecover and reverts unless it is the owner; it never asks the owner's code.
- [The address](https://etherscan.io/address/0x070fb1eae1a4c6a09a50cca0ce9c79a682f630e2#code) is a fixed clone of that code, with shares in circulation at the block.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegate-calls the fixed implementation 0x44dd3790b838b0616f5db0a2d389dad24d189266 (IndexToken, verified). IndexToken inherits Solady's ERC20 and does not override permit. permit (ERC20.sol, lines 303-371) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 351), reverts with InvalidPermit unless the result equals owner (line 357), then sets the allowance (line 366). There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; approve() (line 172) sets the caller's allowance with no signature. The factory 0x2e2f67a0 (owner 0x498e93bc) alone can pause mints, change the blend and swap the liquidity plan (IndexToken.sol lines 247, 268, 289); none of these touches permit. The clone was initialized (name The OG Index, supply above zero) and its factory called it at block 26,146,423.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol lines 303-371) and IndexToken does not override it.
- Ruled out: a fixed gas amount: the recovery passes gas() (line 351), so nothing breaks with nobody migrating.
- Ruled out: a pause on permit: mintsPaused guards only minting (IndexToken.sol line 1110); the call check shows permit runs at the block and rejects a bad signature with InvalidPermit.
- Ruled out: an unused address: the clone is initialized, has shares in supply and was called through its factory in transaction 0x5a8f7a40dd60df15c70bd99da15ea53ba5573dd9d53a05d6adb9f6d87768aa3f.
- Ruled out: the other address of this code family is not reviewed here; it is its own row if it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
