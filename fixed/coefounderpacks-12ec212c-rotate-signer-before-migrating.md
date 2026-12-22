---
id: coefounderpacks-12ec212c-rotate-signer-before-migrating
format: 2
title: 'COEFounderPacks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12ec212ca9476999770c636b14579847f6858605'
  name: COEFounderPacks
  code: verified
  code_url: https://etherscan.io/address/0x12ec212ca9476999770c636b14579847f6858605#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x12ec212ca9476999770c636b14579847f6858605'
  file: contracts/COEFounderPacks.sol
  line: 77
  has: require(recoverSigner(hash, signature) == owner(), "Address is not allowlisted");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x12ec212ca9476999770c636b14579847f6858605'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x12ec212ca9476999770c636b14579847f6858605'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x12ec212ca9476999770c636b14579847f6858605'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x12ec212ca9476999770c636b14579847f6858605'
  fn: owner()(address)
  is: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  says: Its owner is 0x6564b7706e1ffca9f13dd7c3d41c75773847a770 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x12ec212ca9476999770c636b14579847f6858605'
  file: COEFounderPacks.sol
  line: 71
  has: ) public payable whenNotPaused {
  says: mint, which recovers the signature, runs only while the contract is not paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  call: '0x12ec212ca9476999770c636b14579847f6858605'
  fn: paused()(bool)
  is: true
  says: The contract is paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: unpause
  source: '0x12ec212ca9476999770c636b14579847f6858605'
  file: COEFounderPacks.sol
  lines:
  - 102
  - 103
  has: function unpause() public onlyOwner { _unpause();
  says: The owner can resume minting
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x12ec212ca9476999770c636b14579847f6858605'
  fn: owner()(address)
  is: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  says: The owner, whose signature mint checks, is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x12ec212ca9476999770c636b14579847f6858605'
  file: 'COEFounderPacks.sol'
  lines: [67, 71]
  has: 'whenNotPaused'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x12ec212ca9476999770c636b14579847f6858605'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x12ec212ca9476999770c636b14579847f6858605'
  file: 'COEFounderPacks.sol'
  lines: [102, 103]
  has: 'function unpause() public onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x12ec212ca9476999770c636b14579847f6858605'
  fn: 'owner()(address)'
  is: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint line 77 requires recoverSigner(...) == owner() with no 1271 path; owner 0x6564\u2026a770 has no code; transferOwnership rotates it; paused but owner can unpause."
  claims: "de19ff96bedc4d7d62fa55f31578e1fa3129eea9e38638f29e8ef39debaeaf8a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint carries whenNotPaused (COEFounderPacks.sol:71) and paused() is true; the owner can unpause (line 102)."
  claims: "980f6a345a2f9dd94bdf8a3e703f5f13190d5b683070982cfdeb91e4154e3b94"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (paused() read; COEFounderPacks.sol:67); the owner can reopen it with unpause (line 102); recovery against the signer, no 1271 selector."
  claims: "0b98a27b415c6320b6e1b17340f36d4b8f0d20426305026c5655adbdc5947f18"
related: []
---

## What happens

COEFounderPacks's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x12ec212ca9476999770c636b14579847f6858605#code) runs only while not paused, then recovers the signature with ECDSA against the owner.
- At the block the contract is paused; the owner can unpause it with [unpause](https://etherscan.io/address/0x12ec212ca9476999770c636b14579847f6858605#code).
- Minting is paused; the owner is [0x6564…a770](https://etherscan.io/address/0x6564b7706e1ffca9f13dd7c3d41c75773847a770), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/COEFounderPacks.sol, line 67) recovers a signer on line 77 and tests it on line 77 against its owner (owner() returns 0x6564b7706e1ffca9f13dd7c3d41c75773847a770). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and mint carries whenNotPaused (line 71). The owner, an account without code that has sent transactions, can resume it with unpause (line 102); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: paused() is true at the block, so mint reverts (line 71). The owner, an account without code that has sent transactions, can unpause it with unpause (line 102); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused mint and the owner's way to resume it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
