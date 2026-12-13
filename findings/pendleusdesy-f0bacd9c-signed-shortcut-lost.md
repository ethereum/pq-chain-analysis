---
id: pendleusdesy-f0bacd9c-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  name: PendleUSDESY
  code: verified
  code_url: https://etherscan.io/address/0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4#code
  copies: 7
  family: ef8804dd7a84d8b3d61629ef2a0cf397
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 67044
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder sets its own allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  fn: totalSupply()(uint256)
  is: '67071046853325260032656'
  says: total supply at the block
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4'
  fn: symbol()(string)
  is: SY-USDe
  says: the token's symbol
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (PendleERC20Permit.sol:49-50), no ERC-1271 in code, and direct approve remains, matching PQ-19."
  claims: "b7b4890dc9f8c0c16b22f7b669a168de2ce6c3533353f9646df46d5fc9f6c63f"
related: []
---

## What happens

This Pendle SY-USDe token lets a holder approve a spender with a signed permit. It accepts the permit only when the recovered signer is the holder. A holder whose account takes real code loses permit and calls approve itself. About 67,071 shares are in supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 check.
- The token's [totalSupply](https://etherscan.io/address/0xf0bacd9c3d94fc924dbcaaf644208c4e3f4d3bb4#readContract) is 67,071 shares at the block.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-52) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (4.9.0, ecrecover only, no ERC-1271 fallback) and reverts unless it equals the owner named in the call; then it sets the allowance. approve sets the caller's own allowance with no signature. Under EIP-8151 a holder whose account takes real code is no longer recovered, so permit fails for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the final nor the legacy ERC-1271 selector is in the bytecode.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, no fixed gas amount.
- Ruled out: other addresses running the same code, including the parent card's 0x40e6c994..., are not part of this card; their supply and owner differ.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
