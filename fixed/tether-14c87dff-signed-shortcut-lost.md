---
id: tether-14c87dff-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  name: Tether
  code: verified
  code_url: https://etherscan.io/address/0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve instead of permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: deadline
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 51
  has: if (block.timestamp > deadline) {
  says: the only time guard is the deadline inside each signed permit
  for:
  - notes
- id: nonce
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 55
  has: _useNonce(owner)
  says: each permit uses the owner's next nonce
  for:
  - notes
- id: ecrecover
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with all gas, which EIP-8151 changes
  for:
  - what
- id: approve-twin
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with the same _approve call and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: decl
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: contract-27f35fa0cb.sol
  line: 9
  has: contract Tether is ERC20, ERC20Burnable, ERC20Permit {
  says: the contract inherits no owner, role or pause module
  for:
  - what
- id: ctor
  source: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  file: contract-27f35fa0cb.sol
  line: 10
  has: constructor() ERC20("Tether", "USDT") ERC20Permit("Tether") {}
  says: the constructor has an empty body and mints nothing
  for:
  - notes
- id: code
  code: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: no-proxy
  storage: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - what
- id: no-1271
  bytecode: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form a newer compiler can emit
  for:
  - evidence-1
  - what
- id: supply
  call: '0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no token of this contract exists at the block
  for:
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
- who: r-14c87dff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token named Tether in its code with no mint path, supply 0: permit ECDSA-only, approve the direct
    twin. Filed as an idle token set up at its own address. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter
    agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal owner, no 1271; approve direct; supply 0 read, no owner, pause or proxy in source"
  claims: "2d504e162939bd115772b2ddf47783e72a6e0651781248694109532099fd2b6e"
related: []
---

## What happens

This token lets a holder set an allowance by an ECDSA-signed permit or by calling approve itself. Its total supply is zero at the block, and it has no owner, pause or proxy. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x14c87dffdd1bb91bb0aa832a880d9cda19d045e6#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol 42-65) rejects a passed deadline (51), uses the owner's next nonce (55), recovers the signer with ECDSA.recover (59, which calls ecrecover at ECDSA.sol 190), requires it to equal owner (60) and calls _approve (64). There is no ERC-1271 branch. approve (ERC20.sol 120-124) makes the same _approve call for msg.sender. Guards on the signed path: the per-signature deadline and the per-owner nonce only; the contract declares no owner, role, pause or cap (contract file line 9), so the path is live at the block. The constructor (line 10) mints nothing and the contract adds no mint function; totalSupply reads zero at the block, so no allowance set either way can move a token today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (ERC20Permit.sol 59-62); the code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a proxy or an upgrade path: the EIP-1967 implementation slot is empty and the contract declares no owner.
- Ruled out: PQ-16 or PQ-21: approve does the same act by a direct call, so the holder loses only the signed shortcut.
- Ruled out: a fixed gas amount: ecrecover is called with all gas (ECDSA.sol 190).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
