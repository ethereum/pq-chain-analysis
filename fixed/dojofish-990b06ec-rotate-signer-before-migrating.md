---
id: dojofish-990b06ec-rotate-signer-before-migrating
format: 2
title: 'Dojofish: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The whitelist mint is off and the collection is full. The owner can change both settings."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  name: Dojofish
  code: verified
  code_url: https://etherscan.io/address/0x990b06ec286c465e70a5091910f7cf50fb1770d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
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
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/ControlledAccess.sol
  line: 46
  has: address sender = ecrecover(
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/ControlledAccess.sol
  line: 54
  has: return (owner() == sender);
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  fn: owner()(address)
  is: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  says: Its owner is 0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 242
  has: whitelistStart && isWhitelistLive
  says: The whitelist mint must be enabled
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 250
  has: total + amount <= MAX_ELEMENTS
  says: A new token needs room
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 119
  has: public onlyOwner
  says: The owner sets the cap
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 121
  has: MAX_ELEMENTS = maxElements
  says: The cap can rise
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 159
  has: onlyOwner
  says: The owner controls the sale switch
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 162
  has: isWhitelistLive = _isWhitelistLive
  says: The switch can be turned on
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  source: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  file: contracts/Dojofish/Dojofish.sol
  line: 272
  has: owner() == signer
  says: The whitelist mint needs the owner signature
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  fn: isWhitelistLive()(bool)
  is: false
  says: Whitelist minting is off
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  fn: totalSupply()(uint256)
  is: 1000
  says: Circulating tokens
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  fn: MAX_ELEMENTS()(uint256)
  is: 1000
  says: The collection is full
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-11
  call: '0x990b06ec286c465e70a5091910f7cf50fb1770d2'
  fn: owner()(address)
  is: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ControlledAccess.sol:46/54 recovers with ecrecover and accepts only owner(); no 1271 selector; owner 0xb75a\u2026a29a is a codeless live key; transferOwnership can rotate it."
  claims: "a05cffe7bbefddbdf072a637e48e9ba4bd007592bc17a2e45c3ed4ab6b2e0f5e"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner can both raise the full 1000-token cap and enable the whitelist mint; the standalone verifier remains callable."
  claims: "70ec8883cb23eaacf05590b8ee3ad3403ba1e84c33dc92c94131cec385f2162b"
related: []
---

## What happens

Dojofish still checks owner signatures, but its whitelist mint is off and all 1,000 places are filled. The owner can enable it and raise the cap. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [whitelist mint](https://etherscan.io/address/0x990b06ec286c465e70a5091910f7cf50fb1770d2#code) checks the sale flag and remaining places before accepting the owner’s signature.
- [transferOwnership](https://etherscan.io/address/0x990b06ec286c465e70a5091910f7cf50fb1770d2#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb75a…a29a](https://etherscan.io/address/0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/Dojofish/ControlledAccess.sol, line 39) recovers a signer on line 46 and tests it on line 54 against its owner (owner() returns 0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The public verifier is callable independently; this closure concerns minting.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
