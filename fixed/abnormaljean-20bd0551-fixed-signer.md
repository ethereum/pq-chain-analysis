---
id: abnormaljean-20bd0551-fixed-signer
format: 2
title: 'AbnormalJean: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist stage is over. If the owner sets it back, a signer with real code breaks whitelist purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  name: AbnormalJean
  code: verified
  code_url: https://etherscan.io/address/0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x10498372c8c183d6de6d1ec53b5921de258de2f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 111
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  file: contracts/AbnormalJean.sol
  line: 157
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  file: contracts/AbnormalJean.sol
  line: 158
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  file: contracts/AbnormalJean.sol
  line: 72
  has: signerAddress = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  fn: signerAddress()(address)
  is: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  says: A signer fixed at deployment is 0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  file: 'contracts/AbnormalJean.sol'
  line: 115
  has: 'if (currentStatus == Statuses.Whitelist) {'
  says: purchase, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  fn: 'currentStatus()(uint8)'
  is: 3
  says: At the block currentStatus() is 3, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  file: 'contracts/AbnormalJean.sol'
  lines:
  - 174
  - 175
  has: 'function updateSaleStatus(uint256 saleStatus) public onlyOwner {'
  says: The owner can set it back with updateSaleStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8'
  fn: 'owner()(address)'
  is: '0x10498372c8c183d6de6d1ec53b5921de258de2f8'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (currentStatus == Statuses.Whitelist) {') that fails at the block ( fn: 'currentStatus()(uint8)'  is: 3 ); the owner, an account without code, can reopen it ('function updateSaleStatus(uint256 saleStatus) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "8a44dec1defe90152f340e02c418fd69e49dbf3dcd66d69e0ebbc839833468b8"
related: []
---

## What happens

AbnormalJean checks the signer's ECDSA signature for whitelist purchases, but the sale is in its public stage. The owner can set it back; then a signer that takes real code breaks whitelist purchases. EIP-7702 delegations still work.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x20bd0551f05dc40117d6b91dfa9f67d25307d1d8#code) and nothing rewrites it; the whitelist stage is over, and the owner can set it back with updateSaleStatus.
- The signer at the block is [0x3f2c…dffc](https://etherscan.io/address/0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/AbnormalJean.sol, line 153) recovers a signer on line 157 and tests it on line 158 against a signer fixed at deployment (signerAddress() returns 0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc). Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 72 of contracts/AbnormalJean.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentStatus() is 3, Public, so purchase, the signed entry, reverts at line 115. The owner, an account without code that has sent transactions, can set it back with updateSaleStatus (line 174); the path is not closed for good. purchase checks the signature only in the Whitelist stage (lines 115-116).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
