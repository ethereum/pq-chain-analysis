---
id: flufdynamicmarketplace-71b5957e-rotate-signer-before-migrating
format: 2
title: 'FLUFDynamicMarketplace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The public sale is closed. If reopened, a signer with real code breaks it; the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  name: FLUFDynamicMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x71b5957e3969ee0fd0b2bb517a05c174075ccf63#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20e94a288b73ad70bf5001def9879911becbd7a1'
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
  source: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 102
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 85
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 174
  has: require(_state == State.PublicSale, "Publicsale is not active");
  says: publicMint, the only caller of _verify, runs only in the public sale state
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-closed
  storage: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  slot: 10
  is: '0x0000000000000000000000562ccd44fb130d25bbfecb4b2aafe891facea4d700'
  says: Slot 10 holds the sale state in byte 0 (Closed, 0) and the signer after it
  for:
  - what
  - evidence-3
  - notes
- id: sale-setter
  source: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 68
  has: function setSaleToPublic() public onlyOwner {
  says: The owner can reopen the public sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x71b5957e3969ee0fd0b2bb517a05c174075ccf63'
  fn: owner()(address)
  is: '0x20e94a288b73ad70bf5001def9879911becbd7a1'
  says: The owner can reopen the signed sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x20e94a288b73ad70bf5001def9879911becbd7a1'
  is: empty
  says: The owner is an account a key controls, without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x20e94a288b73ad70bf5001def9879911becbd7a1'
  min: 54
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint needs PublicSale state (line 174), Closed in slot 10; owner EOA can setSaleToPublic unconditionally (line 68) and updateSigner (line 85)"
  claims: "f38701f07371ab166bfc1f05b139554be878687bd838f4bdeeb17c3d2c63070f"
related: []
---

## What happens

FLUFDynamicMarketplace's public sale, its only signed function, is closed. The owner can reopen it; then public mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [publicMint](https://etherscan.io/address/0x71b5957e3969ee0fd0b2bb517a05c174075ccf63#code) runs only in the public sale state and checks the signature with ECDSA against the stored signer.
- [updateSigner and setSaleToPublic](https://etherscan.io/address/0x71b5957e3969ee0fd0b2bb517a05c174075ccf63#code) replace the signer and reopen the public sale; only the owner can call them.
- The sale state is Closed; the owner is [0x20e9…d7a1](https://etherscan.io/address/0x20e94a288b73ad70bf5001def9879911becbd7a1), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/FLUFDynamicMarketplace.sol, line 97) recovers a signer on line 102 and tests it on line 102 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/FLUFDynamicMarketplace.sol, line 85) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 10 byte 0 is 0 (Closed) and publicMint (line 174) needs PublicSale. The owner, an account without code that has sent 54 transactions, can reopen it with setSaleToPublic (line 68); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed sale and the owner's way to reopen it; migration notice and rating stand.
