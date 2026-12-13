---
id: contract-e5701ffa-signed-shortcut-lost
format: 2
title: KirbyCoin holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve and delegate.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  code: bytecode
  code_url: https://etherscan.io/address/0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790#code
  copies: 15
  family: 8ab37fd8ebad8805f39258d84ca3f923
  upgradeable: 'no'
  admin: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve and delegate directly, not permit or delegateBySig.
evidence_level: bytecode
checks:
- id: name
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: name()(string)
  args: []
  is: KirbyCoin
  says: the token's name is KirbyCoin
  for:
  - what
- id: permit-ok
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0xd505accf000000000000000000000000b044aad8c9b3937c0cd8d50a7f3ff8875f03d6b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cababc290cd9c3701014649bca55f628562646d8a433d1145f626ef6e3674cbc42a3bfa479ff836bbed19cb695b6d34fc1dc7285600f5e07ce161ba4be4d01473'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: permit accepts an approval signed with ECDSA by a fresh key at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0xd505accf000000000000000000000000b044aad8c9b3937c0cd8d50a7f3ff8875f03d6b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cababc290cd9c3701014649bca55f628562646d8a433d1145f626ef6e3674cbc42a3bfa479ff836bbed19cb695b6d34fc1dc7285600f5e07ce161ba4be4d01473'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x4b800e46000000000000000000000000f284ba54c2f575deb3abd1829f2adf3be2e3459e000000000000000000000000b044aad8c9b3937c0cd8d50a7f3ff8875f03d6b3'
  says: the same signature over another value recovers another address and is refused with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - what
- id: dbs-ok
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c70d187cfcb43274e8972b11f137b9bedd8506756533c2d403fa700cc3018f549177a5015e7fca60b3545420ab9bca979b81311a1a085269e952e96ab01661ebf'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: delegateBySig accepts a delegation signed with ECDSA by a fresh key at the block
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x1702ed8cd090dec6ef63fdc33c0b9bed8769ed23'
  is: true
  says: the holder can approve by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1702ed8cd090dec6ef63fdc33c0b9bed8769ed23'
  is: 0x
  says: the holder can delegate by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: no-1271
  bytecode: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature
  for:
  - what
- id: ecr-gas
  bytecode: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL forwards all remaining gas (GAS, STATICCALL)
  for:
  - notes
- id: supply
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000'
  says: 100 KIRB exist
  for:
  - evidence-2
  - what
- id: cap
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: cap()(uint256)
  args: []
  is: '100000000000000000000'
  says: the cap is 100 KIRB, already reached
  for:
  - notes
- id: holder-balance
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1702ed8cd090dec6ef63fdc33c0b9bed8769ed23'
  is: '100000000000000000000'
  says: one account holds the whole supply
  for:
  - evidence-2
  - what
- id: holder-nonce
  nonce: '0x1702ed8cd090dec6ef63fdc33c0b9bed8769ed23'
  is: 0
  says: that account has never sent a transaction
  for:
  - evidence-2
- id: holder-code
  code: '0x1702ed8cd090dec6ef63fdc33c0b9bed8769ed23'
  is: empty
  says: that account has no code
  for:
  - notes
- id: mint-log
  logs: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24801061
  to: 24801061
  has: 1702ed8cd090dec6ef63fdc33c0b9bed8769ed23
  says: the token's creation block minted to that account
  for:
  - evidence-2
- id: owner
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  fn: owner()(address)
  args: []
  is: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
  says: the owner is 0x46382b95
  for:
  - notes
- id: owner-burn
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0x9dc29fac0000000000000000000000001702ed8cd090dec6ef63fdc33c0b9bed8769ed230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
  is: 0x
  says: the owner can burn the holder's tokens without its signature
  for:
  - notes
- id: other-burn
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0x9dc29fac0000000000000000000000001702ed8cd090dec6ef63fdc33c0b9bed8769ed230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: 'another account cannot burn: OwnableUnauthorizedAccount'
  for:
  - notes
- id: owner-pause
  call: '0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790'
  data: '0x8456cb59'
  from: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
  is: 0x
  says: the owner can pause the token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5701ffa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KirbyCoin (unverified): permit and delegateBySig ECDSA-only and live; approve and delegate work
    directly. PQ-19 INFORMATIONAL candidate (whose open). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KirbyCoin (unverified): permit and delegateBySig ECDSA-only and live; approve and delegate work directly. Call checks back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "43eb3bb5891c0ec9a9ecc4fe2fc03d3e2c66c9fee83fa1c2499bbc68b2e7dff5"
related: []
---

## What happens

This unverified KirbyCoin token accepts an ECDSA-signed permit or delegateBySig from a holder; both are live at the block. A holder whose account takes real code loses both and can still call approve and delegate; an EIP-7702 delegation keeps working. One account holds the whole supply.

## Evidence

- [The code](https://etherscan.io/address/0xe5701ffae4cf2c8bab19ad2a09d03b8d0cffe790#code) accepts a fresh key's signed permit and delegateBySig; the permit with another value reverts with ERC2612InvalidSigner.
- [The creation](https://etherscan.io/tx/0x0e81effef2246684bff20f3254e7c09fd059a1106a4cc05802bd23f0aeb3f6fa) minted all 100 KIRB to one account that still holds them and has never sent a transaction.

## Reviewer notes

### Mechanism

Judged from the bytecode (unverified); the selectors and revert data match OpenZeppelin 5's ERC20Permit and Votes (timestamp clock). permit (0xd505accf) and delegateBySig (0xc3cda520) hash the EIP-712 message and recover the signer with the ecrecover precompile through one STATICCALL that forwards all remaining gas, then compare it with the owner argument (ERC2612InvalidSigner on mismatch) or use it as the delegator. Nothing asks the signer's code (no ERC-1271 selector). Guards read at the block: paused() is false; the permit deadline and delegateBySig expiry are arguments; the holder's permit nonce is 0. eth_calls at the block of a permit and a delegateBySig signed by a fresh key succeed; the same permit with value 2 reverts. approve and delegate succeed as direct calls from the holder. The owner 0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe (an EOA, nonce 182) can call pause and burn(address,uint256), which removes the holder's tokens without its signature (eth_call from the owner succeeds, from another account reverts with OwnableUnauthorizedAccount); mint is blocked because supply equals the cap of 100 KIRB.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL in the code forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a closed path: paused() is false and a fresh signed permit and delegateBySig succeed by eth_call at the block.
- Ruled out: use of the signed path by the holder: its permit nonce is 0, and nothing called the address in the 90 days to the block (dossier lead).
- Ruled out: other copies: the dossier lists 14 more addresses running this code; this card covers this address alone.

### Questions

- Who controls 0x1702ed8cd090dec6ef63fdc33c0b9bed8769ed23, which holds the whole supply: the deployer's team or another party? It decides whose money this is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
