---
id: contract-b616cb62-signed-shortcut-lost
format: 2
title: Whitelist admin's signed add is lost if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the relayed signature path breaks; any whitelist admin can still add an address by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  code: bytecode
  code_url: https://etherscan.io/address/0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611#code
  proxy_of: '0x2edcc00d9a77286c506de69f005fcf5dca6ccddf'
  copies: 326
  family: 5184c14bbabb9599ef42d3cfced2c6ea
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each whitelist admin add addresses by calling addWhitelisted directly, before its account takes real
  code.
evidence_level: bytecode
checks:
- id: cloneaddr
  bytecode: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  has: 2edcc00d9a77286c506de69f005fcf5dca6ccddf
  says: the minimal proxy's embedded target is the implementation
  for:
  - notes
- id: clonecode
  code: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  is: contract
  bytes: 45
  says: a 45-byte minimal-proxy clone, not an EIP-7702 delegation
  for:
  - notes
- id: sel-signed
  selector: '0x2edcc00d9a77286c506de69f005fcf5dca6ccddf'
  fn: addSignedWhitelisted(address,bytes)
  says: the code has the signed add function
  for:
  - evidence-1
  - what
- id: sel-direct
  selector: '0x2edcc00d9a77286c506de69f005fcf5dca6ccddf'
  fn: addWhitelisted(address)
  says: the code has the direct add function
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x2edcc00d9a77286c506de69f005fcf5dca6ccddf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an admin's code through ERC-1271
  for:
  - notes
- id: ecrec
  bytecode: '0x2edcc00d9a77286c506de69f005fcf5dca6ccddf'
  has: 5b60018682858560405160008152602001604052604051612dbc94939291906144ce565b6020604051602081039080840390855afa15
  says: the code recovers a signer by calling the ecrecover precompile (address 1)
  for:
  - evidence-1
  - justification
  - what
- id: admin-now
  call: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x9676ee8cb481e095d5c0400ebc1d5b3d1b477479'
  is: true
  says: this account is a whitelist admin at the block
  for:
  - what
- id: admin-code
  code: '0x9676ee8cb481e095d5c0400ebc1d5b3d1b477479'
  is: empty
  says: that admin is a plain account today
  for:
  - what
- id: direct-admin
  call: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  data: '0x10154bad000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9676ee8cb481e095d5c0400ebc1d5b3d1b477479'
  is: 0x
  says: a whitelist admin can call addWhitelisted directly, with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  data: '0x10154bad000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: another caller cannot
  for:
  - justification
  - what
- id: tx-signed
  tx: '0xe57b4124799cb2c5c1d735aba1e91c4b63556c525d66fd7f6dcfd2c11b4e43b4'
  to: '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  ok: true
  says: a relayer's call to the clone succeeded in 2021
  for:
  - evidence-2
- id: dai-at-last-recovery
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  at: 15986847
  is: '2226310000000000'
  says: the clone's DAI balance at the block of its last recovery
  for:
  - what
- id: dai-at-block
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb616cb62c7fdc02d7742a5ba58cd4f9603b8a611'
  is: '2226310000000000'
  says: 'the same DAI balance at the pinned block: nothing moved in 10.4 million blocks'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b616cb62, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/what-1: the card never says the contract is dormant: no call in 90 days, last signed recovery
    at block 15,986,847, DAI balance unchanged since (checks dai-at-last-recovery, dai-at-block); a dormant contract
    a live admin could restart must state it (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Whitelist admin''s signed add is lost if its account takes real code. This clone whitelists an address
    on a whitelist admin''s ECDSA signature (addSignedWhitelisted), or when an admin calls addWhitelisted. An admin
    whose account takes real code loses the signed path, not the direct call; a 7702 delegation works. Its DAI balance
    is the same since block 15,986,847. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose
    None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addSignedWhitelisted recovers via ecrecover for a whitelist admin while addWhitelisted lets the same admin act directly (direct-admin/direct-other checks), matching PQ-19."
  claims: "3fde5c3bad7e23ecc36f339d3895b5a333c3b3865ae931fe647f4e421cec69e7"
related: []
---

## What happens

This clone whitelists an address on a whitelist admin's ECDSA signature (addSignedWhitelisted), or when an admin calls addWhitelisted. An admin whose account takes real code loses the signed path, not the direct call; a 7702 delegation works. Its DAI balance is the same since block 15,986,847.

## Evidence

- [The unverified code](https://etherscan.io/address/0x2edcc00d9a77286c506de69f005fcf5dca6ccddf#code) has the addSignedWhitelisted and addWhitelisted selectors and an ECDSA recovery.
- [A relayed call](https://etherscan.io/tx/0xe57b4124799cb2c5c1d735aba1e91c4b63556c525d66fd7f6dcfd2c11b4e43b4) added an address from a signature in January 2021.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal-proxy clone of an unverified implementation (judged from bytecode). addSignedWhitelisted(address,bytes) hashes the label, the account and the contract's own address, applies the Ethereum signed-message prefix, recovers the signer with ECDSA (65-byte signature, v 27 or 28) and adds the account if the signer is a whitelist admin; addWhitelisted(address) does the same for a whitelist admin calling itself. In the one January 2021 relayed call read, the signature recovers to 0x9676ee8c..., which isWhitelistAdmin at the block, a plain account. Idle: no call in the 90 days to the block (study data, not re-runnable here); the latest recovery in the study's table is block 15,986,847. The contract holds no ETH and about $0.002 of DAI; whose money it protects is not shown. Other admins are unknown (needs logs).

### Checks

- Header facts: this address alone, at block 26,438,999; 326 addresses run this code.
- Ruled out: ERC-1271 for admins with code: the code has no isValidSignature selector, so a migrated admin's new code is never asked.
- Ruled out: key unset: the signer of the 2021 relayed call is a whitelist admin at the block.
- Ruled out: path closed: addWhitelisted stays open to a whitelist admin, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
