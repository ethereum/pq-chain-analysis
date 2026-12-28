---
id: aristocratsbattle-6cbd2ce7-fixed-signer
format: 2
title: 'AristocratsBattle: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  name: AristocratsBattle
  code: verified
  code_url: https://etherscan.io/address/0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa36c193a3dcc8ca73e8cc40f2aff4dda022bfad8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  file: AristocratsBattle.sol
  line: 2460
  has: return hash.toEthSignedMessageHash().recover(v, r, s) == signer;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  file: AristocratsBattle.sol
  line: 2287
  has: address constant signer = 0xdA0c2FF4eB0924560eE4FA5561036DA42Dfc91Ad;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xda0c2ff4eb0924560ee4fa5561036da42dfc91ad'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  file: 'AristocratsBattle.sol'
  line: 2319
  has: 'require(isFreeMintActive, "Free mint is not active");'
  says: freeMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  fn: 'isFreeMintActive()(bool)'
  is: false
  says: At the block isFreeMintActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  file: 'AristocratsBattle.sol'
  lines:
  - 2455
  - 2456
  has: 'function toggleFreeMintStatus() external onlyOwner {'
  says: The owner can turn one on with toggleFreeMintStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  fn: 'owner()(address)'
  is: '0xa36c193a3dcc8ca73e8cc40f2aff4dda022bfad8'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: day-condition
  source: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  file: 'AristocratsBattle.sol'
  line: 2352
  has: 'require(saleDay == SaleDay.HOLDER_MINT'
  says: holderMint, another signed entry, needs its sale day
  for:
  - what
  - evidence-2
  - notes
- id: day-state
  call: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  fn: 'saleDay()(uint8)'
  is: 0
  says: At the block the sale day is CLOSED, so the day-gated signed mints revert
  for:
  - what
  - evidence-2
  - notes
- id: day-setter
  source: '0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec'
  file: 'AristocratsBattle.sol'
  lines:
  - 2451
  - 2452
  has: 'function setMintDay(SaleDay day) external onlyOwner {'
  says: The owner can set a sale day
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec"
  file: "AristocratsBattle.sol"
  line: 2326
  has: "require(_verifySignature(keccak256(abi.encodePacked(\"multivers3Free\", msg.sender, maxMintsFree)), v, r, s), \"Invalid sig\");"
  says: "freeMint acts for its sender: buyers send it with the signature"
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
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isFreeMintActive, \"Free mint is not active\");') that fails at the block ( fn: 'isFreeMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleFreeMintStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "b037b6fea10f73c2cf7269af03cc4a3244ef1131075c13e7663898af55cd824a"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "d854f36122767a3786cc161eee237019cc25d7ce6a542b94da6a3352a90baeb5"
related: []
---

## What happens

AristocratsBattle checks the signer's ECDSA signature for signed mints, but every signed sale is off. The owner can turn one on; then a signer that takes real code breaks signed mints. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6cbd2ce7fc763fbd160c6adfdd938f7ae63dd2ec#code) and nothing rewrites it; every signed sale is off, and the owner can turn them on.
- The address recovered in its latest signature check on record is [0xda0c…91ad](https://etherscan.io/address/0xda0c2ff4eb0924560ee4fa5561036da42dfc91ad), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (AristocratsBattle.sol, line 2459) recovers a signer on line 2460 and tests it on line 2460 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 2287 of AristocratsBattle.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isFreeMintActive() is false, so freeMint, the signed entry, reverts at line 2319. The owner, an account without code that has sent transactions, can turn one on with toggleFreeMintStatus (line 2455); the path is not closed for good. holderMint, whitelistMint and waitlistMint need their sale day (lines 2352, 2375, 2397); saleDay() is 0, CLOSED, and setMintDay (line 2451) sets it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
