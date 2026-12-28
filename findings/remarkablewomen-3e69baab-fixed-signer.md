---
id: remarkablewomen-3e69baab-fixed-signer
format: 2
title: 'RemarkableWomen: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e69baab7a742c83499661c5db92386b2424df11'
  name: RemarkableWomen
  code: verified
  code_url: https://etherscan.io/address/0x3e69baab7a742c83499661c5db92386b2424df11#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x3e69baab7a742c83499661c5db92386b2424df11'
  file: contracts/RemarkableWomen.sol
  line: 102
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3e69baab7a742c83499661c5db92386b2424df11'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3e69baab7a742c83499661c5db92386b2424df11'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x3e69baab7a742c83499661c5db92386b2424df11'
  file: contracts/RemarkableWomen.sol
  line: 50
  has: address public constant WHITELIST_SIGNER = 0x333D70087c40b98bAC3C955AcB263213b63D9C1c;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3e69baab7a742c83499661c5db92386b2424df11'
  fn: WHITELIST_SIGNER()(address)
  is: '0x333d70087c40b98bac3c955acb263213b63d9c1c'
  says: A signer fixed at deployment is 0x333d70087c40b98bac3c955acb263213b63d9c1c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x333d70087c40b98bac3c955acb263213b63d9c1c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3e69baab7a742c83499661c5db92386b2424df11'
  file: 'RemarkableWomen.sol'
  line: 136
  has: 'require(!salePaused, "Sale Paused");'
  says: 'whitelistMintNFT reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3e69baab7a742c83499661c5db92386b2424df11'
  fn: 'salePaused()(bool)'
  is: true
  says: 'salePaused at the block: whitelistMintNFT is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3e69baab7a742c83499661c5db92386b2424df11'
  file: 'RemarkableWomen.sol'
  lines: [231, 232]
  has: 'function setSalePaused(bool _salePaused) public onlyOwner { salePaused = _salePaused;'
  says: 'the owner can unpause it with setSalePaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x3e69baab7a742c83499661c5db92386b2424df11'
  fn: 'owner()(address)'
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x3e69baab7a742c83499661c5db92386b2424df11"
  file: "contracts/RemarkableWomen.sol"
  line: 157
  has: "_mint(msg.sender, s + i);"
  says: "whitelistMintNFT acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMintNFT is shut at the block (salePaused() read; RemarkableWomen.sol:136); the owner can reopen it with setSalePaused (line 231); recovery against the signer, no 1271 selector."
  claims: "f06f6e25ab7c0200638e3ddc88c9f4a20014fce6c3df829b330b1a9644906c6b"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "1a79dd525d08311c78c512df372239538a8c8455fd79f3c4baf7374d3ec56010"
related: []
---

## What happens

RemarkableWomen's whitelistMintNFT checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the contract is paused. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x3e69baab7a742c83499661c5db92386b2424df11#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the contract is paused; the owner can unpause it with [setSalePaused](https://etherscan.io/address/0x3e69baab7a742c83499661c5db92386b2424df11#code).
- The signer at the block is [0x333d…9c1c](https://etherscan.io/address/0x333d70087c40b98bac3c955acb263213b63d9c1c), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/RemarkableWomen.sol, line 99) recovers a signer on line 102 and tests it on line 102 against a signer fixed at deployment (WHITELIST_SIGNER() returns 0x333d70087c40b98bac3c955acb263213b63d9c1c). Neither isValidSignature selector is in the code, so that account is never asked. WHITELIST_SIGNER is written on line 50 of contracts/RemarkableWomen.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: salePaused() is true at the block, so whitelistMintNFT reverts (line 136). The owner, an account without code that has sent transactions, can unpause it with setSalePaused (line 231); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
