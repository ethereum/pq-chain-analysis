---
id: satoshiislandcitizenshipnfts-90c70dc9-fixed-signer
format: 2
title: 'This contract: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  name: SatoshiIslandCitizenshipNFTs
  code: verified
  code_url: https://etherscan.io/address/0x90c70dc9f3fda4a1d78a2b7d90ca087088355717#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8c241f1d51307c25a33e6951c7e8e3a3536597da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 131
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  file: contracts/citizenship/Coupon.sol
  line: 66
  has: return ECDSA.recover(digest, signature) == SIGNER;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  file: contracts/citizenship/Coupon.sol
  line: 36
  has: SIGNER = signerAccount;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  fn: SIGNER()(address)
  is: '0x8c241f1d51307c25a33e6951c7e8e3a3536597da'
  says: A signer fixed at deployment is 0x8c241f1d51307c25a33e6951c7e8e3a3536597da at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8c241f1d51307c25a33e6951c7e8e3a3536597da'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  file: 'Collection.sol'
  line: 194
  has: 'require(active, "sale must be configured");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  fn: 'active()(bool)'
  is: false
  says: 'active at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  file: 'Collection.sol'
  line: 264
  has: 'function setSaleState(bool state)'
  says: 'the owner can turn it on with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x90c70dc9f3fda4a1d78a2b7d90ca087088355717'
  fn: 'owner()(address)'
  is: '0x8c241f1d51307c25a33e6951c7e8e3a3536597da'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x90c70dc9f3fda4a1d78a2b7d90ca087088355717"
  file: "Collection.sol"
  line: 202
  has: "_safeMint(msg.sender, tokenId);"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (active() read; Collection.sol:194); the owner can reopen it with setSaleState (line 264); recovery against the signer, no 1271 selector."
  claims: "2940428107a9d65ee61f687e8d319a858bf1e03ee10e739b15b314ce6d53e3db"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "dfcab209978ef6b7fb148845fcc5e26623fc5b3dc844c75789496a8d3f6b0467"
related: []
---

## What happens

SatoshiIslandCitizenshipNFTs's mint checks the ECDSA signature of a signer fixed at deployment, and at the block mint is shut: active is off. The owner can turn it on; then a signer that takes real code breaks mint. Minters cannot make it vouch. The signer is fixed, so that needs a new contract.

## Evidence

- [verifySignature](https://etherscan.io/address/0x90c70dc9f3fda4a1d78a2b7d90ca087088355717#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block active is off; the owner can turn it on with [setSaleState](https://etherscan.io/address/0x90c70dc9f3fda4a1d78a2b7d90ca087088355717#code).
- The signer at the block is [0x8c24…97da](https://etherscan.io/address/0x8c241f1d51307c25a33e6951c7e8e3a3536597da), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/citizenship/Coupon.sol, line 47) recovers a signer on line 66 and tests it on line 66 against a signer fixed at deployment (SIGNER() returns 0x8c241f1d51307c25a33e6951c7e8e3a3536597da). Neither isValidSignature selector is in the code, so that account is never asked. SIGNER is written on line 36 of contracts/citizenship/Coupon.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: active() is false at the block, so mint reverts (line 194). The owner, an account without code that has sent transactions, can turn it on with setSaleState (line 264); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
