---
id: contract-30a25cc9-signed-shortcut-lost
format: 2
title: PTB token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only gasless approval is lost, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3#code
  proxy_of: '0x7cca229893b10aaa3b304ea2e5eceb0329907382'
  copies: 2
  family: fb730a3a7d1ba3e2dca2c293722d940d
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12411
impact: liveness
action: Approve spenders with a direct approve call before moving a holder account to real code; permit then stops.
evidence_level: bytecode
checks:
- id: name
  call: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  fn: name()(string)
  is: Portal To Bitcoin
  says: the token's on-chain name is Portal To Bitcoin
  for:
  - what
- id: paused
  call: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  fn: totalSupply()(uint256)
  is: 8389797955025996392726974109
  says: the token has a supply held by its holders
  for:
  - whose
- id: permit-ok
  call: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  data: '0xd505accf00000000000000000000000045b5b779137eb8d3ac00be8cc097250c21fd00f000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0e8653e9fd7e5734bd4043c88ff4333b867c3730d628ca362e320482d317338124e83d1f8c8baa29bbc747212339637c481637d6cc8d72b867da2c90f7daaf35'
  is: 0x
  says: permit succeeds for an EIP-2612 signature of owner 0x45b5…00f0 (a throwaway ECDSA key) signed over the domain
    separator at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0e8653e9fd7e5734bd4043c88ff4333b867c3730d628ca362e320482d317338124e83d1f8c8baa29bbc747212339637c481637d6cc8d72b867da2c90f7daaf35'
  reverts_with: '0x4b800e46'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x7cca229893b10aaa3b304ea2e5eceb0329907382'
  has: 60015afa
  says: the implementation calls the ECDSA precompile (address 1) with all remaining gas
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x7cca229893b10aaa3b304ea2e5eceb0329907382'
  has: 1626ba7e
  absent: true
  says: the implementation never calls ERC-1271 isValidSignature
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000000000000000000
  from: '0x45b5b779137eb8d3ac00be8cc097250c21fd00f0'
  is: true
  says: a holder sets an allowance by calling approve itself, with no signature
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30a25cc9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Portal To Bitcoin token (EIP-1967 proxy, unverified implementation): permit is the only signed
    function, ECDSA only with no ERC-1271 call; approve stays open and the token is not paused. A PQ-19 migration
    notice, INFORMATIONAL (was LOW); it stays a candidate because the code is bytecode evidence. The refuter agreed;
    no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-owner calls show ECDSA permit with owner match, bytecode has 60015afa and no 1626ba7e, approve from holder returns true; no other card for this address"
  claims: "e6a0251a92977927dc2d0faf1ea0894318a9d87d11a44c8c2a3d4e4f851fadf9"
related: []
---

## What happens

The Portal To Bitcoin token accepts an ECDSA-signed permit that sets a holder's allowance. It recovers the signer and never asks a holder's account, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. A direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x30a25cc9c9eade4d4d9e9349be6e68c3411367d3#code) accepts a holder's ECDSA signature and rejects one that recovers to another address.
- The [implementation code](https://etherscan.io/address/0x7cca229893b10aaa3b304ea2e5eceb0329907382#code) calls the ECDSA precompile and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0x7cca…7382 (UUPS, AccessControl, Pausable, ERC20 with EIP-2612 permit; selectors read from the bytecode). permit(owner, spender, value, deadline, v, r, s) hashes the EIP-2612 Permit struct with the stored domain separator, recovers the signer through the precompile at address 1 with all remaining gas (PUSH1 0x01, GAS, STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner. The bytecode has no ERC-1271 isValidSignature selector, so an owner whose account has real code cannot be asked another way. Under EIP-8151 the recovery returns nothing for such an owner, so permit reverts for it; approve, called by the holder itself, sets the same allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the implementation bytecode.
- Ruled out: a fixed gas amount on the recovery: the call to the precompile forwards GAS, not a constant.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: a rated finding: permit only sets an allowance the holder can also set by a direct call, and nobody else holds a signature this contract rechecks later; no replays are listed for this code.
- Ruled out: the decompiler's output was not usable (every function decompiled to the same body); judged from the bytecode and eth_call simulations with a throwaway key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
