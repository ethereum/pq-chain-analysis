---
id: contract-f89da81a-signed-shortcut-lost
format: 2
title: TTTTest holders whose accounts take real code lose permit, not approve
status: candidate
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed permit; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  code: bytecode
  code_url: https://etherscan.io/address/0xf89da81a58bc0e6db8d03dc656716d177a0176f8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0f9747cbffcd166eb4b01e60b20c5a03e5b12ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to use approve instead of permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: name()(string)
  args: []
  is: TTTTest
  says: the token's name() returns TTTTest
  for:
  - what
- id: permit-ok
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc85cc1d44bb7b77235bf99219104a7e0991f0bfb513ec801e1363a44a8a3549262f5902e79005f428673cacbe52b566e3b1ef704c7139d920f9e17f55f2e38de'
  is: 0x
  says: permit accepts an approval signed with ECDSA by the owner's key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc85cc1d44bb7b77235bf99219104a7e0991f0bfb513ec801e1363a44a8a3549262f5902e79005f428673cacbe52b566e3b1ef704c7139d920f9e17f55f2e38de'
  reverts_with: INVALID_SIGNER
  says: a signature that does not recover to the owner is refused with INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 'true'
  says: approve sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token's total supply at the block
  for:
  - evidence-2
  - what
- id: bal-pm
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '999999999999999999999996457'
  says: the first holder contract's balance of the token
  for:
  - evidence-2
  - what
- id: bal-f
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xAf49C5db98F897AF848FDFD81765BF4087e8e38F'
  is: '3543'
  says: the second holder contract's balance, which with the first makes the supply
  for:
  - evidence-2
  - what
- id: code-pm
  code: '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: contract
  says: the first holder is a contract with real code, not a key
  for:
  - evidence-2
  - what
- id: code-f
  code: '0xaf49c5db98f897af848fdfd81765bf4087e8e38f'
  is: contract
  says: the second holder is a contract with real code, not a key
  for:
  - evidence-2
  - what
- id: xfer-pm
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: 'true'
  says: the first holder can send tokens to another address
  for:
  - what
- id: xfer-f
  call: '0xf89da81a58bc0e6db8d03dc656716d177a0176f8'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0xAf49C5db98F897AF848FDFD81765BF4087e8e38F'
  is: 'true'
  says: the second holder can send tokens to another address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f89da81a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant while two contracts hold the supply, reopens for any key
    that receives tokens; direct approve remains. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show ECDSA-only permit, no1271 shows no ERC-1271 selector, approve works by direct call; supply checks show both holders are contracts, so permit is dormant"
  claims: "b1a3729e2c642a40cc055c24f74a3f47e0595ac902be5b65b9aea376d377bea5"
related: []
---

## What happens

TTTTest's permit takes only the holder's ECDSA signature; approve does the same by a direct call. Permit is dormant: two contracts hold the whole supply; it reopens for any key they send tokens to. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xf89da81a58bc0e6db8d03dc656716d177a0176f8#code) accepts a valid ECDSA signature, reverts with INVALID_SIGNER otherwise, and has no ERC-1271 check.
- [Holders](https://etherscan.io/token/0xf89da81a58bc0e6db8d03dc656716d177a0176f8#balances): two contracts with real code hold the whole supply at the block.

## Reviewer notes

### Mechanism

The code is unverified. permit (0xd505accf) checks the deadline, recovers the signer with ECDSA and reverts with INVALID_SIGNER unless it equals the owner argument: a permit signed by a test key is accepted, one with a changed value is refused. The code has no isValidSignature selector, so an owner with real code is never asked through ERC-1271. approve (0x095ea7b3) sets the same allowance for the caller with no signature. At the block the whole supply sits in two contracts with real code, and both can transfer tokens out, which would give a key something to permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a live permit today: no key holds tokens; the two holders are contracts with real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
