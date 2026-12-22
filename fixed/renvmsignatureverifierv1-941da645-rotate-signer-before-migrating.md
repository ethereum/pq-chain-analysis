---
id: renvmsignatureverifierv1-941da645-rotate-signer-before-migrating
format: 2
title: RenVM's mint authority must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the mint authority moves to real code; it or the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x941da64542688928c1a81b7e5d4459f844811f9d'
  name: RenVMSignatureVerifierV1
  code: verified
  code_url: https://etherscan.io/address/0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5#code
  proxy_of: '0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5'
  copies: 2
  family: dc515aec00997fb613d7fe2649307a42
  upgradeable: 'yes'
  admin: '0x86958f5692126af5f682f1e79ae037a7533c713f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint authority with updateMintAuthority before moving that key's account to real code.
evidence_level: source
checks:
- id: stored
  source: '0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5'
  file: src/Gateways/RenVMSignatureVerifier.sol
  line: 96
  has: address mintAuthority_ = getMintAuthority();
  says: isValidSignature reads the stored mint authority
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5'
  file: src/Gateways/RenVMSignatureVerifier.sol
  line: 98
  has: if (mintAuthority_ == ECDSA.recover(sigHash, signature)) {
  says: the signer is recovered with ECDSA and compared with the mint authority
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5'
  file: src/Gateways/RenVMSignatureVerifier.sol
  lines:
  - 85
  - 89
  has: _mintAuthority = nextMintAuthority;
  says: updateMintAuthority stores a new mint authority
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5'
  file: src/Gateways/RenVMSignatureVerifier.sol
  line: 78
  has: _msgSender() == owner() || _msgSender() == getMintAuthority()
  says: the owner or the current mint authority may call updateMintAuthority
  for:
  - action
  - evidence-2
  - justification
- id: ma
  call: '0x941da64542688928c1a81b7e5d4459f844811f9d'
  fn: getMintAuthority()(address)
  args: []
  is: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  says: the mint authority at the block
  for:
  - action
  - justification
  - what
- id: ma-code
  code: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  is: empty
  says: the mint authority has no code at the block
  for:
  - justification
  - what
- id: ma-nonce
  nonce: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  is: 264
  says: the mint authority has sent 264 transactions
  for:
  - what
- id: owner
  call: '0x941da64542688928c1a81b7e5d4459f844811f9d'
  fn: owner()(address)
  args: []
  is: '0x938f72c034f0e1b5df98c6bf6d336c33ade5fb56'
  says: the owner at the block, a contract
  for:
  - action
  - justification
- id: owner-code
  code: '0x938f72c034f0e1b5df98c6bf6d336c33ade5fb56'
  is: contract
  says: the owner is a contract at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-941da645, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the RenVM signature verifier checks one stored mint authority with plain
    ECDSA; the owner or the mint authority itself can replace it with updateMintAuthority. Not PQ-15: the authority
    can already void unused approvals without migrating.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (line 98) compares ECDSA.recover with the stored mint authority, a codeless account with nonce 264; updateMintAuthority (lines 78, 85-89) lets owner or it rotate"
  claims: "3581ebabbbcebc83afa45aedd0400dd72309fb7950f1cd86f5e4db6e9303af68"
related: []
---

## What happens

This verifier answers signature checks with ECDSA against one stored key, the mint authority, an account with no code that has sent 264 transactions. If that account moves to real code, its signatures stop being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5#code) recovers the signer with ECDSA and compares it with the stored mint authority.
- [updateMintAuthority](https://etherscan.io/address/0x9fd132a7f93e6ad2f3e792776a898564a35cd1b5#code) lets the owner or the mint authority install a new key.

## Reviewer notes

### Mechanism

The proxy runs RenVMSignatureVerifierV1. isValidSignature (lines 95-103) reads the stored mint authority (line 96), recovers the signer of sigHash with OpenZeppelin ECDSA.recover (line 98) and returns the ERC-1271 magic value only when they match. There is no ERC-1271 call to the mint authority and no code-size branch. updateMintAuthority (lines 85-89) stores a new non-zero key and is callable by owner() or the current mint authority (modifier, line 78). At the block the mint authority is an account with no code and nonce 264, and owner() is a contract; the proxy admin can also upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a mint authority with code: isValidSignature has none (lines 95-103).
- Ruled out: a rated issue: no gas amount is fixed in this code (ECDSA.recover uses Solidity's ecrecover), and this verifier only answers a check made in the same call by its caller, so nothing breaks unless the key holder migrates.
- Ruled out: whether gateways that call this verifier let users keep mint signatures to submit later (which could make it a rechecked signature) is not in this code; those callers are other contracts, which I could not list without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
