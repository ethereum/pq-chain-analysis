---
id: contract-27d87c67-signed-shortcut-lost
format: 2
title: Powerswap pair holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  code: bytecode
  code_url: https://etherscan.io/address/0x27d87c679400805f29eb6df5d7ed4e06d90bb94b#code
  copies: 3
  family: 79bdf979e90d47ba6d8cc27682c260ac
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - notes
- id: typehash
  bytecode: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit type
  for:
  - what
- id: ecdsa-gas
  bytecode: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  has: 5afa15801561195f573d6000803e3d6000fd5b50506040
  says: the ecrecover STATICCALL forwards all gas and a failed call reverts
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  has: 6001600160a01b038116158015906119955750886001600160a01b0316816001600160a01b0316145b6119e657
  says: the recovered address must be non-zero and equal the owner argument, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name-string
  bytecode: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  has: 506f776572737761703a20494e56414c49445f5349474e4154555245
  says: 'the failed comparison reverts with ''Powerswap: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: approve-direct
  call: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: totalSupply()(uint256)
  is: '140539450055429'
  says: the pair token's total supply at the block
  for:
  - evidence-2
  - whose
- id: zero-holder
  call: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000-unit minimum liquidity sits at the zero address
  for:
  - evidence-2
- id: signer-holder
  call: '0x27d87c679400805f29eb6df5d7ed4e06d90bb94b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd6289e53f23a0024e40c638caa55d8329373e91'
  is: '11905905111612'
  says: an account that has used permit here holds pair tokens at the block
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27d87c67, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Live supply with a codeless holder; whose users. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; live supply and a codeless holder read at the block"
  claims: "4600061c709e917c263a9828db22a93e3796ccef55a9a9c88ee54f4c84ead9c6"
related: []
---

## What happens

This Powerswap pair's liquidity token sets an allowance by permit when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0x27d87c679400805f29eb6df5d7ed4e06d90bb94b#code) recovers the permit signer with all gas and reverts INVALID_SIGNATURE unless it equals the owner.
- One [holder](https://etherscan.io/token/0x27d87c679400805f29eb6df5d7ed4e06d90bb94b?a=0xcd6289e53f23a0024e40c638caa55d8329373e91) has 11,905,905,111,612 of the 140,539,450,055,429 units in supply.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair with 'Powerswap:' revert strings (creation code's EIP-712 domain name 'Powerswap', version '1'). permit (0xd505accf) checks deadline >= block.timestamp ('Powerswap: EXPIRED'), increments nonces[owner] (slot 4), builds the EIP-712 digest (0x1901, DOMAIN_SEPARATOR from slot 3, PERMIT_TYPEHASH 0x6e71edae...), STATICCALLs the ecrecover precompile forwarding all gas (pc 0x194d-0x194e: GAS STATICCALL), then requires recovered != 0 and recovered == owner (pc 0x196d-0x1999), else reverts 'Powerswap: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets msg.sender's own allowance with no signature. The only recovery in the code is this one (scan n_ec 1). Other functions: setter 0x734ffd15(uint16) writes slot 0x14 only when the caller equals the factory's 0x2d36dcd9() answer (a fee setting); it moves no balance. Use: the dossier's one recovery, tx 0xbec28f54... at block 11,328,179, succeeded (receipt status 1), sent by 0xcd6289e5... to 0xe03b41cc... and logged Approval then Burn on this pair (a liquidity removal with permit); that account still holds 11,905,905,111,612 of 140,539,450,055,429 units. No call in the 90 days before the block (dossier, not on the card).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature(bytes32,bytes) nor the legacy isValidSignature(bytes,bytes) selector is in the code; after the recovery permit only compares with owner (pc 0x196d-0x1999).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x194d), so the higher price breaks nothing by itself.
- Ruled out: a proxy or upgrade path: no upgradeTo/upgradeToAndCall/transferOwnership/owner selector bytes in the code; the tool reads upgradeable 'no'.
- Ruled out: calling this Uniswap's pair: not claimed; the code's revert strings and domain name say Powerswap, and its factory is read only as a lead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
