---
id: warrioralliancenft-055c902d-rotate-signer-before-migrating
format: 2
title: 'WarriorAllianceNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Whitelist mint is shut at the block (500 of 500 minted). The owner can raise the cap; then a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  name: WarriorAllianceNFT
  code: verified
  code_url: https://etherscan.io/address/0x055c902d13a5bb72f08dbfff36f7eac67b242de2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  file: contracts/WarriorAllianceNFT/ControlledAccess.sol
  line: 46
  has: address sender = ecrecover(
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  file: contracts/WarriorAllianceNFT/ControlledAccess.sol
  line: 54
  has: return (owner() == sender);
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  fn: owner()(address)
  is: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  says: Its owner is 0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a at the block
  for:
  - action
  - evidence-3
  - what
  - notes
- id: signer-code
  code: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
  - notes
- id: supply-condition
  source: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  file: contracts/WarriorAllianceNFT/WarriorAllianceNFT.sol
  line: 201
  has: require(total + _amount <= MAX_ELEMENTS, "Max limit");
  says: whitelistMint reverts unless the supply plus the amount stays within MAX_ELEMENTS
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-now
  call: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  fn: totalSupply()(uint256)
  is: 500
  says: 500 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-now
  call: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  fn: MAX_ELEMENTS()(uint256)
  is: 500
  says: the cap is 500 at the block, so no mint of one or more tokens fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x055c902d13a5bb72f08dbfff36f7eac67b242de2'
  file: contracts/WarriorAllianceNFT/WarriorAllianceNFT.sol
  lines:
  - 97
  - 99
  has: function setMaxElements(uint256 maxElements) public onlyOwner { require(MAX_ELEMENTS < maxElements, "Cannot decrease max elements"); MAX_ELEMENTS = maxElements;
  says: the owner can raise the cap
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-live
  nonce: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  min: 1
  says: the owner's account has sent transactions, so it can raise the cap
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccessMessage (ControlledAccess.sol:46,54) accepts only owner()'s ecrecover; whitelistMint dormant at 500/500 (line 201) but setMaxElements (line 97) reopens; no 1271 path"
  claims: "bb49d8e433e61dde86f6e6350e1ba877beed1423def72795b8852238a1100515"
related: []
---

## What happens

WarriorAllianceNFT accepts only its owner's ECDSA signature for whitelist mints, but they are shut at the block: all 500 tokens of the cap exist. The owner can raise the cap; then an owner account with real code breaks them. EIP-7702 delegations still work. transferOwnership changes the signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x055c902d13a5bb72f08dbfff36f7eac67b242de2#code) requires the supply plus the amount to stay within MAX_ELEMENTS; isValidAccessMessage recovers the signature with ECDSA and accepts only the owner.
- [setMaxElements and transferOwnership](https://etherscan.io/address/0x055c902d13a5bb72f08dbfff36f7eac67b242de2#code) raise the cap and change the signer; only the owner can call them.
- Supply and cap are both 500 at the block; the owner and signer is [0xb75a…a29a](https://etherscan.io/address/0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/WarriorAllianceNFT/ControlledAccess.sol, line 39) recovers a signer on line 46 and tests it on line 54 against its owner (owner() returns 0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMint requires total + _amount <= MAX_ELEMENTS (WarriorAllianceNFT.sol, line 201), and totalSupply() and MAX_ELEMENTS() are both 500 at the block, so no mint of one or more tokens fits. The owner, an account without code that has sent transactions, can raise MAX_ELEMENTS with setMaxElements (line 97, onlyOwner); the path is not closed for good. The other guards pass: whitelistStart 1641677400 is past, PAUSE does not apply to it, maxMint and the wallet limit are 3.
- Ruled out: Signature history: it last recovered a signature on record on 2022-03-07, recovering 0xb75a…a29a; 8 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the full supply cap and the owner's way to raise it; migration notice and rating stand.
