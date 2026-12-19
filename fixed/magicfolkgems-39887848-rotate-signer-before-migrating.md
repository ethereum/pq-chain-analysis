---
id: magicfolkgems-39887848-rotate-signer-before-migrating
format: 2
title: 'MagicFolkGems: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3988784879b3928c23ad51942ab86fa06b737342'
  name: MagicFolkGems
  code: verified
  code_url: https://etherscan.io/address/0x3988784879b3928c23ad51942ab86fa06b737342#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3988784879b3928c23ad51942ab86fa06b737342'
  file: magic-on-chain/contracts/utils/SigVer.sol
  line: 58
  has: return msgHash.toEthSignedMessageHash().recover(signature) == _signer;
  says: _verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3988784879b3928c23ad51942ab86fa06b737342'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3988784879b3928c23ad51942ab86fa06b737342'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3988784879b3928c23ad51942ab86fa06b737342'
  file: magic-on-chain/contracts/tokens/MagicFolkGems.sol
  line: 178
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3988784879b3928c23ad51942ab86fa06b737342'
  fn: _signer()(address)
  is: '0xc80f2f0598db841f48afa998fb70122e37361f4a'
  says: The signer it keeps in storage is 0xc80f2f0598db841f48afa998fb70122e37361f4a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc80f2f0598db841f48afa998fb70122e37361f4a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At SigVer.sol:58, _verifySigner compares an ECDSA recovery with the stored _signer, which has no code. setSignerAddress (:178) is admin-only, and 0x7e97\u2026 holds DEFAULT_ADMIN_ROLE. No 1271 selector."
  claims: "75e7a5d31ce6b21646fdf91ce87bff940c302eeefaf6d5f5289cc468d6fac644"
related: []
---

## What happens

MagicFolkGems checks an ECDSA signature in _verifySigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [_verifySigner](https://etherscan.io/address/0x3988784879b3928c23ad51942ab86fa06b737342#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x3988784879b3928c23ad51942ab86fa06b737342#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xc80f…1f4a](https://etherscan.io/address/0xc80f2f0598db841f48afa998fb70122e37361f4a), an account without code.

## Reviewer notes

### Mechanism

_verifySigner (magic-on-chain/contracts/utils/SigVer.sol, line 53) recovers a signer on line 58 and tests it on line 58 against the signer it keeps in storage (_signer() returns 0xc80f2f0598db841f48afa998fb70122e37361f4a). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (magic-on-chain/contracts/tokens/MagicFolkGems.sol, line 178) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
