---
id: sape-47ba2028-signed-shortcut-lost
format: 2
title: sAPE permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit only; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  name: sAPE
  code: verified
  code_url: https://etherscan.io/address/0x47ba20283be4d72d4afb1862994f4203551539c5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with the direct approve call instead of permit before moving the account to real code.
evidence_level: onchain
checks:
- id: name
  call: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  fn: name()(string)
  is: sAPE
  says: the contract reports its name as sAPE
  for:
  - name
- id: decl
  source: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Ape/sAPE.sol
  line: 7
  has: contract sAPE is SYBase
  says: the verified source declares contract sAPE
  for:
  - name
- id: recover
  source: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 54
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: require(signer == owner,
  says: the recovered address must equal owner, with no other branch
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: require(block.timestamp <= deadline
  says: the only other guard on permit is the deadline
  for:
  - evidence-1
- id: live
  call: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '4102444800'
  - '27'
  - '0xbfe6db06e00f31cd2de6f8bd923f05a38ca7cb163898b83c6cb087892f55f924'
  - '0x484c6ae9bb49b5e2d79170be85b8627b6ea0ecbdac6d24f8196883e5cdda3f55'
  says: a valid ECDSA permit from a throwaway key succeeds, so the signed path runs
  is: ''
  for:
  - what
- id: bad
  call: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '4102444800'
  - '27'
  - '0x8fa03f75ae848b49ab19eb2b41c4426522d7e0fc47d854128192f5d9ce33c1c4'
  - '0x69047935e4af725f3b92ae6a414bdccc3f77b67b98ed54b269fb87876d544725'
  says: the same call signed by another key reverts
  reverts_with: 'ERC20Permit: invalid signature'
  for:
  - what
- id: badstub
  call: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '4102444800'
  - '27'
  - '0x8fa03f75ae848b49ab19eb2b41c4426522d7e0fc47d854128192f5d9ce33c1c4'
  - '0x69047935e4af725f3b92ae6a414bdccc3f77b67b98ed54b269fb87876d544725'
  says: 'the same call with ERC-1271-answering code at the owner still reverts: no ERC-1271 is asked'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: direct
  call: '0x47ba20283be4d72d4afb1862994f4203551539c5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 'true'
  says: the holder approves directly with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x47ba2028, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PendleERC20Permit.sol:53-54), only other guard is deadline; badstub reverts like bad, live permit passes, direct approve works."
  claims: "eb6d52707ce002ecc5d3ee409a14bc255930392fd6d33542b6a696b0344d5671"
related: []
---

## What happens

The contract's permit accepts a signature only if ECDSA recovers the owner's own address. It never asks the owner through ERC-1271, so an owner whose account takes real code can no longer approve by signature. The owner can still call approve itself; an EIP-7702 delegation keeps being recovered.

## Evidence

- [permit](https://etherscan.io/address/0x47ba20283be4d72d4afb1862994f4203551539c5#code) recovers with ECDSA and requires the owner to match, before the deadline.

## Reviewer notes

### Mechanism

recover and require: permit recovers with ECDSA and compares to owner. live: a valid signature passes. bad and badstub: the same wrong signature reverts identically with and without ERC-1271-answering code at the owner. direct: approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts the same as bad
- Ruled out: other guards on permit: deadline shows the only one

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
