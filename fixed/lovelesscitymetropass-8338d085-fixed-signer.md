---
id: lovelesscitymetropass-8338d085-fixed-signer
format: 2
title: 'LovelessCityMetropass: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: The signature check is off. If the owner reopens it, a signer with real code breaks whitelist purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  name: LovelessCityMetropass
  code: verified
  code_url: https://etherscan.io/address/0x8338d085aae3ac048b9e1de285fdef508ce73e45#code
  copies: 1
  upgradeable: 'no'
  admin: '0x10498372c8c183d6de6d1ec53b5921de258de2f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 117
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  file: contracts/LovelessCityMetropass.sol
  line: 116
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  file: contracts/LovelessCityMetropass.sol
  line: 117
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  file: contracts/LovelessCityMetropass.sol
  line: 72
  has: signerAddress = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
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
  source: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  file: 'contracts/LovelessCityMetropass.sol'
  line: 96
  has: 'if (whitelistOnly && _msgSender() != owner()) {'
  says: 'purchase, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  fn: 'whitelistOnly()(bool)'
  is: false
  says: 'At the block whitelistOnly() is false, so purchase skips the signature check'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  file: 'contracts/LovelessCityMetropass.sol'
  lines:
  - 210
  - 211
  has: 'function triggerWhitelist(bool _whitelistOnly) public onlyOwner {'
  says: 'The owner can turn the whitelist stage on with triggerWhitelist'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8338d085aae3ac048b9e1de285fdef508ce73e45'
  fn: 'owner()(address)'
  is: '0x10498372c8c183d6de6d1ec53b5921de258de2f8'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (whitelistOnly && _msgSender() != owner()) {') that fails at the block ( fn: 'whitelistOnly()(bool)'  is: false ); the owner, an account without code, can reopen it ('function triggerWhitelist(bool _whitelistOnly) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "9bdce0efd3fe58f67bac0c9a6ce0baa767ce2bc75855cc724b96520854cd6f2b"
related: []
---

## What happens

LovelessCityMetropass checks the signer's ECDSA signature for whitelist purchases, but the whitelist-only stage is off, so purchases skip the signature check. The owner can turn the whitelist stage on; then a signer that takes real code breaks whitelist purchases. EIP-7702 delegations still work.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x8338d085aae3ac048b9e1de285fdef508ce73e45#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x8338d085aae3ac048b9e1de285fdef508ce73e45#code) and nothing rewrites it; the whitelist-only stage is off, and the owner can turn it on with triggerWhitelist.
- The signer at the block is [0x3f2c…dffc](https://etherscan.io/address/0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/LovelessCityMetropass.sol, line 112) recovers a signer on line 116 and tests it on line 117 against a signer fixed at deployment (signerAddress() returns 0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc). Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 72 of contracts/LovelessCityMetropass.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistOnly() is false, so purchase, the signed entry, skips the signature check at line 96. The owner, an account without code that has sent transactions, can turn the whitelist stage on with triggerWhitelist (line 210); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
