---
id: metamoose-080632ee-fixed-signer
format: 2
title: 'MetaMoose: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the private mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  name: MetaMoose
  code: verified
  code_url: https://etherscan.io/address/0x080632eeb199b94e835fff3348d6bf58d1c0b2ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d77d9841612b499f012b683e1447a10c9b72919'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  file: contracts/MetaMoose.sol
  line: 299
  has: address signatory = ecrecover(digest, v, r, s);
  says: privateMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  file: contracts/MetaMoose.sol
  line: 300
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  file: contracts/MetaMoose.sol
  line: 60
  has: address private constant admin = 0x719deC089084C98d505695A2cdC82238024D0bAD;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x719dec089084c98d505695a2cdc82238024d0bad'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  file: 'contracts/MetaMoose.sol'
  line: 291
  has: 'require(privateSaleIsEnabled, "Private sale must be enabled");'
  says: 'privateMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  fn: 'privateSaleIsEnabled()(bool)'
  is: false
  says: 'At the block privateSaleIsEnabled() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  file: 'contracts/MetaMoose.sol'
  lines:
  - 148
  - 149
  has: 'function setPrivateSaleState() external onlyOwner {'
  says: 'The owner can turn it on with setPrivateSaleState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x080632eeb199b94e835fff3348d6bf58d1c0b2ea'
  fn: 'owner()(address)'
  is: '0x5d77d9841612b499f012b683e1447a10c9b72919'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x080632eeb199b94e835fff3348d6bf58d1c0b2ea"
  file: "contracts/MetaMoose.sol"
  line: 312
  has: "_safeMint(msg.sender, tokenId);"
  says: "privateMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-const
  bytecode: "0x080632eeb199b94e835fff3348d6bf58d1c0b2ea"
  has: "73719dec089084c98d505695a2cdc82238024d0bad"
  says: "the code pushes the constant signer 0x719d...0bad"
  for: [what, justification, notes, evidence-3]
- id: owner-code
  code: '0x5d77d9841612b499f012b683e1447a10c9b72919'
  is: empty
  says: 'the owner has no code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x5d77d9841612b499f012b683e1447a10c9b72919'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(privateSaleIsEnabled, \"Private sale must be enabled\");') that fails at the block ( fn: 'privateSaleIsEnabled()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPrivateSaleState() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "9916351f91d44aaf028f0d4aa564d7d501eaeec9a0c200ab5a549af5e94dd1c3"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MetaMoose.sol:60 fixes the signer admin; privateMint recovers it (line 299) and compares (300); private sale off, owner (nonce 74) can reopen; signer has no code; no 1271 path"
  claims: "075bebb84d7b4ad7b1ce8516cbecfef53d2d23e898dc19004b80ac2e064175f0"
related: []
---

## What happens

MetaMoose checks the signer's ECDSA signature for private mints, but the private sale is off. The owner can turn it on; then a signer that takes real code breaks private mints. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [privateMint](https://etherscan.io/address/0x080632eeb199b94e835fff3348d6bf58d1c0b2ea#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x080632eeb199b94e835fff3348d6bf58d1c0b2ea#code) and nothing rewrites it; the private sale is off, and the owner can turn it on with setPrivateSaleState.
- The signer kept in the code is [0x719d…0bad](https://etherscan.io/address/0x719dec089084c98d505695a2cdc82238024d0bad), an account without code.

## Reviewer notes

### Mechanism

privateMint (contracts/MetaMoose.sol, line 289) recovers a signer on line 299 and tests it on line 300 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. admin is written on line 60 of contracts/MetaMoose.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the private mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateSaleIsEnabled() is false, so privateMint, the signed entry, reverts at line 291. The owner, an account without code that has sent transactions, can turn it on with setPrivateSaleState (line 148); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-29: screened for a reader: a check ties the signer to the contract (#209).
