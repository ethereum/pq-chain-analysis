---
id: terrapingenesis-f68f9bf3-rotate-signer-before-migrating
format: 2
title: 'TerrapinGenesis: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is off. If the operator turns it on, a signer with real code breaks mint; a new signer can be granted first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  name: TerrapinGenesis
  code: verified
  code_url: https://etherscan.io/address/0xf68f9bf35312c228c9d213f31c477c92032d80b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc329d2dc3685ed3be3209b33daf37f60347c969d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  file: contracts/TerrapinGenesis.sol
  line: 94
  has: address signer = ECDSA.recover(digest, sig);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  file: contracts/TerrapinGenesis.sol
  line: 95
  has: if (hasRole(MINT_SIGNER_ROLE, signer) != true)
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dormant-condition
  source: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  file: 'contracts/TerrapinGenesis.sol'
  line: 87
  has: 'if (mintActive != true) revert MintNotActive();'
  says: 'mint runs only while mintActive is true'
  for:
  - what
  - evidence-1
  - justification
- id: dormant-active
  call: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  fn: 'mintActive()(bool)'
  is: 'false'
  says: 'mintActive is false at the block'
  for:
  - evidence-3
  - justification
- id: dormant-setter
  source: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  file: 'contracts/TerrapinGenesis.sol'
  line: 128
  has: 'function setMintActive(bool mintActive_) external onlyRole(OPERATOR_ROLE) {'
  says: 'An operator-role holder can turn minting on'
  for:
  - action
  - evidence-2
  - what
- id: dormant-owner-role
  call: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xc329d2dc3685ed3be3209b33daf37f60347c969d'
  is: 'true'
  says: 'The owner holds the OPERATOR_ROLE needed to turn minting on'
  for:
  - action
  - evidence-3
  - notes
- id: dormant-owner
  call: '0xf68f9bf35312c228c9d213f31c477c92032d80b7'
  fn: 'owner()(address)'
  is: '0xc329d2dc3685ed3be3209b33daf37f60347c969d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xc329d2dc3685ed3be3209b33daf37f60347c969d'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xc329d2dc3685ed3be3209b33daf37f60347c969d'
  min: 1
  says: 'The owner has sent transactions by the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintActive false; owner holds OPERATOR_ROLE to reopen; ECDSA.recover must hold MINT_SIGNER_ROLE, grantRole present; checks ok"
  claims: "9d0cec3e776fe4f76d0ab7db3683a2d5af5c93164a7942acbde08c6e93330460"
related: []
---

## What happens

TerrapinGenesis' mint is dormant: mintActive is false. The owner, who also holds the operator role, can turn it on; mint then needs an EIP-712 signature from a holder of its signing role and fails if that signer takes real code. The owner can grant a new signer first.

## Evidence

- [mint](https://etherscan.io/address/0xf68f9bf35312c228c9d213f31c477c92032d80b7#code) runs only while mintActive is true, then checks an EIP-712 signature against its signing role.
- [setMintActive](https://etherscan.io/address/0xf68f9bf35312c228c9d213f31c477c92032d80b7#code) turns minting on; only an operator-role holder can call it.
- mintActive is false; the owner is [0xc329…969d](https://etherscan.io/address/0xc329d2dc3685ed3be3209b33daf37f60347c969d), an account without code holding the operator role.

## Reviewer notes

### Mechanism

mint (contracts/TerrapinGenesis.sol, line 86) recovers a signer on line 94 and tests it on line 95 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive is false, so mint fails at line 87. The owner, an account without code that has sent transactions, holds OPERATOR_ROLE and can turn minting on with setMintActive (line 128), or grant a new signer with grantRole; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the inactive mintActive flag and the owner's operator-role setMintActive that reopens it; migration notice and rating stand.
