---
id: justgreg-03b48ba0-rotate-signer-before-migrating
format: 2
title: 'JustGreg: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off and supply is full. If both reopen, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  name: JustGreg
  code: verified
  code_url: https://etherscan.io/address/0x03b48ba08ea58601147607188b9f6c9ebe4e5e03#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80b4888dc994d75135b6ead4f22409c9ec3be883'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace the signer with setSignedConfig before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/Blimpie/SignedSecret.sol
  line: 29
  has: return _signer == _recoverSigner( _createHash( data ), signature );
  says: _isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/Blimpie/SignedSecret.sol
  line: 19
  has: function setSignedConfig
  says: setSignedConfig changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbf5f724daa9760fc231699199b00f577be09bb1b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/JustGreg.sol
  lines:
  - 56
  - 57
  has: 'else if( isPresaleActive ){ require( _isAuthorizedSigner( uint(quantity).toString(), signature ),  "account not authorized" );'
  says: mint checks the signature only in the presale branch
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mainsale-first
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/JustGreg.sol
  line: 53
  has: if( isMainsaleActive ){
  says: The main-sale branch comes first and checks no signature
  for:
  - what
  - evidence-1
  - notes
- id: presale-off
  call: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  fn: isPresaleActive()(bool)
  is: false
  says: The presale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: mainsale-on
  call: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  fn: isMainsaleActive()(bool)
  is: true
  says: The main sale is on at the block, so mint skips the signature branch
  for:
  - what
  - evidence-3
  - notes
- id: supply-condition
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/JustGreg.sol
  line: 64
  has: require( supply + quantity <= MAX_SUPPLY, "mint/order exceeds supply" );
  says: mint needs room under MAX_SUPPLY
  for:
  - what
  - notes
- id: supply
  call: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  fn: totalSupply()(uint256)
  is: 1234
  says: 1,234 tokens exist at the block
  for:
  - what
  - evidence-3
  - notes
- id: max-supply
  call: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  fn: MAX_SUPPLY()(uint256)
  is: 1234
  says: MAX_SUPPLY is 1,234 at the block, so the supply is full
  for:
  - what
  - evidence-3
  - notes
- id: config-setter
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/JustGreg.sol
  line: 96
  has: function setConfig( bool isPresaleActive_, bool isMainsaleActive_,
  says: A delegate can switch the presale on and raise MAX_SUPPLY
  for:
  - what
  - action
  - evidence-2
  - notes
- id: delegate-setter
  source: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  file: contracts/Blimpie/Delegated.sol
  line: 25
  has: function setDelegate( address addr, bool isDelegate_ ) external onlyOwner{
  says: The owner can make any account a delegate
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x03b48ba08ea58601147607188b9f6c9ebe4e5e03'
  fn: owner()(address)
  is: '0x80b4888dc994d75135b6ead4f22409c9ec3be883'
  says: The owner can reopen the presale and replace the signer
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x80b4888dc994d75135b6ead4f22409c9ec3be883'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x80b4888dc994d75135b6ead4f22409c9ec3be883'
  min: 1
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: presale off, mainsale first, supply 1,234 of 1,234 (JustGreg.sol:53-64); setConfig via a delegate reopens; setSignedConfig replaces the signer"
  claims: "ff95b195cff91f628578b9e43b75a09c9e6245260c9715217c9f79295f1ee503"
related: []
---

## What happens

JustGreg's signed presale is dormant: the presale is off, the main sale (no signature) is on, and all 1,234 tokens are minted. The owner can reopen both via setConfig; then presale mints need the stored signer's ECDSA signature and fail if it takes real code. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0x03b48ba08ea58601147607188b9f6c9ebe4e5e03#code) checks an ECDSA signature against the stored signer only while the presale is on and the main sale off, and needs room under MAX_SUPPLY.
- [setConfig and setDelegate](https://etherscan.io/address/0x03b48ba08ea58601147607188b9f6c9ebe4e5e03#code) switch the phases and raise the cap; the owner can make itself a delegate and replace the signer.
- The presale is off, 1,234 of 1,234 are minted; the owner is [0x80b4…e883](https://etherscan.io/address/0x80b4888dc994d75135b6ead4f22409c9ec3be883), an account without code.

## Reviewer notes

### Mechanism

_isAuthorizedSigner (contracts/Blimpie/SignedSecret.sol, line 28) recovers a signer on line 29 and tests it on line 29 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignedConfig (contracts/Blimpie/SignedSecret.sol, line 19) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive is false and isMainsaleActive true, so mint (line 53) skips the signature, and totalSupply equals MAX_SUPPLY (1,234; line 64). The owner, an account without code that has sent transactions, can reopen both with setDelegate and setConfig (line 96); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the presale is off with the supply full and that the owner can reopen it through setConfig; migration notice and rating stand.
