---
id: aries-0c6e6679-fixed-signer
format: 2
title: 'ARIES: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the sale or auction mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  name: ARIES
  code: verified
  code_url: https://etherscan.io/address/0x0c6e6679efc01556e5dfb2aae9298cc48490d950#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee566d5a3393374bcbae058e5fc2bc893de437d2'
value:
  usd: 319
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  file: contracts/ARIES.sol
  line: 208
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  file: contracts/ARIES.sol
  line: 36
  has: address private _signerAddress = 0x39A2be592133dD1705d014D4700F82279784B2a4;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x39a2be592133dd1705d014d4700f82279784b2a4'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  file: 'contracts/ARIES.sol'
  line: 234
  has: 'require(_isSaleActive, "Sale must be active to mint AriesHots");'
  says: mintAriesHot, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  fn: '_isSaleActive()(bool)'
  is: false
  says: At the block _isSaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  file: 'contracts/ARIES.sol'
  lines:
  - 53
  - 54
  has: 'function flipSaleActive() public onlyOwner {'
  says: The owner can turn them on with flipSaleActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  fn: 'owner()(address)'
  is: '0xee566d5a3393374bcbae058e5fc2bc893de437d2'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: auction-condition
  source: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  file: 'contracts/ARIES.sol'
  line: 261
  has: 'require(_isAuctionActive, "Auction must be active to mint AriesHots");'
  says: The auction mint, the other signed entry, needs the auction to be active
  for:
  - what
  - evidence-2
  - notes
- id: auction-state
  call: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  fn: '_isAuctionActive()(bool)'
  is: false
  says: At the block the auction is off too
  for:
  - what
  - evidence-2
  - notes
- id: auction-setter
  source: '0x0c6e6679efc01556e5dfb2aae9298cc48490d950'
  file: 'contracts/ARIES.sol'
  lines:
  - 57
  - 58
  has: 'function flipAuctionActive() public onlyOwner {'
  says: The owner can turn the auction on
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x0c6e6679efc01556e5dfb2aae9298cc48490d950"
  file: "contracts/ARIES.sol"
  line: 242
  has: "_mintAriesHot(tokenQuantity, msg.sender);"
  says: "mintAriesHot acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x0c6e6679efc01556e5dfb2aae9298cc48490d950"
  file: "contracts/ARIES.sol"
  line: 123
  has: "function withdraw(address to) public onlyOwner {"
  says: "the owner withdraws the sale's ETH"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(_isSaleActive, \"Sale must be active to mint AriesHots\");') that fails at the block ( fn: '_isSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function flipSaleActive() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "db0ad32a8a7af23ba0381c0046ac665c7ccabb9c3eab72d73a956e97a18e115c"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "f37ae009278a609af9ac619f5da59973b021ca7877623255ba637eb6777a41f9"
related: []
---

## What happens

ARIES checks the signer's ECDSA signature for sale and auction mints, but the sale and the auction are off. The owner can turn them on; then a signer that takes real code breaks sale and auction mints. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x0c6e6679efc01556e5dfb2aae9298cc48490d950#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x0c6e6679efc01556e5dfb2aae9298cc48490d950#code) and nothing rewrites it; the sale and the auction are off, and the owner can turn them on.
- The address recovered in its latest signature check on record is [0x39a2…b2a4](https://etherscan.io/address/0x39a2be592133dd1705d014d4700f82279784b2a4), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/ARIES.sol, line 203) recovers a signer on line 208 and tests it on line 208 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 36 of contracts/ARIES.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the sale or auction mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _isSaleActive() is false, so mintAriesHot, the signed entry, reverts at line 234. The owner, an account without code that has sent transactions, can turn them on with flipSaleActive (line 53); the path is not closed for good. The auction mint, the other signed entry, needs _isAuctionActive (line 261), which is false; flipAuctionActive (line 57) turns it on.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
