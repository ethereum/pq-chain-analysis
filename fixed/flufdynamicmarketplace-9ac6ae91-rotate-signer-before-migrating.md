---
id: flufdynamicmarketplace-9ac6ae91-rotate-signer-before-migrating
format: 2
title: 'FLUFDynamicMarketplace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed. If the owner reopens it, a signer with real code breaks mints; the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  name: FLUFDynamicMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5cb1f011085a85b05a6ae84070c956c1db6a96d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 86
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 69
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 115
  has: require(_state != State.Closed, "Sale is not active");
  says: mint, the only caller of _verify, rejects a closed sale before the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-closed
  storage: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  slot: 6
  is: '0x0000000000000000000000fc8e216a7de2286972325e876c50117fe5076e8500'
  says: Slot 6 holds the sale state in byte 0 (Closed, 0) and the signer after it
  for:
  - what
  - evidence-3
  - notes
- id: sale-setter
  source: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 44
  has: function setSaleToPrivate() public onlyOwner {
  says: The owner can reopen the sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58'
  fn: owner()(address)
  is: '0x5cb1f011085a85b05a6ae84070c956c1db6a96d8'
  says: The owner can reopen the signed sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x5cb1f011085a85b05a6ae84070c956c1db6a96d8'
  is: empty
  says: The owner is an account a key controls, without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x5cb1f011085a85b05a6ae84070c956c1db6a96d8'
  min: 37
  says: The owner has sent transactions
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (line 86) compares the recovered address with stored _signer, no 1271 selector in code; updateSigner (line 69) is owner-only and the owner 0x5cb1\u2026 is a live EOA (nonce 37)."
  claims: "40128aafddc08f8f51ec5a623ac1bc2232a1fa11992c8f7076eafbe8366f5be4"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: mint needs a non-Closed state (line 115), state is Closed, owner (no code, nonce 37) can reopen via setSaleToPrivate and replace via updateSigner"
  claims: "f0e58d370921482d7abb3323de18822e14537326222ea5565519f02c5b988ea0"
related: []
---

## What happens

FLUFDynamicMarketplace's sale, its only signed function, is closed. The owner can reopen it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58#code) runs only while a sale is open and checks the signature with ECDSA against the stored signer.
- [updateSigner and setSaleToPrivate](https://etherscan.io/address/0x9ac6ae914e1b5a2d1fd96496fdb1846394283c58#code) replace the signer and reopen the sale; only the owner can call them.
- The sale state is Closed; the owner is [0x5cb1…96d8](https://etherscan.io/address/0x5cb1f011085a85b05a6ae84070c956c1db6a96d8), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/FLUFDynamicMarketplace.sol, line 81) recovers a signer on line 86 and tests it on line 86 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/FLUFDynamicMarketplace.sol, line 69) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 6 byte 0 is 0 (Closed) and mint (line 115) needs an open sale. The owner, an account without code that has sent 37 transactions, can reopen it with setSaleToPrivate or setSaleToPublic (lines 44 and 48); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed sale and the owner's way to reopen it; migration notice and rating stand.
