---
id: dogeball-926fa649-rotate-signer-before-migrating
format: 2
title: 'DogeBall: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The free mint is off. If the owner turns it on, a signer with real code breaks it; the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  name: DogeBall
  code: verified
  code_url: https://etherscan.io/address/0x926fa6490490ef9478deb501a85ccc8e4b7944e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fa1f612964bb3c13b9f99dd24ae4ba833c28afb'
value:
  usd: 596
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeVerifyingAccount before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  file: contracts/DogeBall.sol
  line: 126
  has: .recover(signedMessage) == _verifyingAccount;
  says: verifyAccountWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  file: contracts/DogeBall.sol
  line: 112
  has: function changeVerifyingAccount
  says: changeVerifyingAccount changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x072356ad778351fd0cd08ba57dee85cdcea4f7d6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  file: contracts/DogeBall.sol
  line: 150
  has: require(_saleActive);
  says: authMint, the caller of verifyAccountWithSignature, runs only while the sale is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-closed
  call: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  fn: Sale()(bool)
  is: false
  says: The sale is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: sale-setter
  source: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  file: contracts/DogeBall.sol
  lines:
  - 104
  - 105
  has: function toggleSale() public onlyOwner { _saleActive = !_saleActive;
  says: The owner can turn the sale back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: supply
  call: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  fn: numSold()(uint256)
  is: 200
  says: 200 tokens are minted
  for:
  - notes
- id: max
  call: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  fn: displayMax()(uint256)
  is: 5000
  says: The cap is 5,000, so the cap does not close the path
  for:
  - notes
- id: owner
  call: '0x926fa6490490ef9478deb501a85ccc8e4b7944e3'
  fn: owner()(address)
  is: '0x3fa1f612964bb3c13b9f99dd24ae4ba833c28afb'
  says: The owner can reopen the signed sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x3fa1f612964bb3c13b9f99dd24ae4ba833c28afb'
  is: empty
  says: The owner is an account a key controls, without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x3fa1f612964bb3c13b9f99dd24ae4ba833c28afb'
  min: 18
  says: The owner has sent transactions
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: authMint needs _saleActive (DogeBall.sol:150), off; 200 of 5000 sold; owner EOA can toggleSale and changeVerifyingAccount (lines 104,112)"
  claims: "33f8aa4540941184a0c2eb3b1a71654918c705903c6e11c0215fed50e45fb6ae"
related: []
---

## What happens

DogeBall's free mint, its only signed function, is off. The owner can turn the sale on; then free mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [authMint](https://etherscan.io/address/0x926fa6490490ef9478deb501a85ccc8e4b7944e3#code) runs only while the sale is on and checks the signature with ECDSA against the stored signer.
- [changeVerifyingAccount and toggleSale](https://etherscan.io/address/0x926fa6490490ef9478deb501a85ccc8e4b7944e3#code) replace the signer and turn the sale on; only the owner can call them.
- The sale is off; the owner is [0x3fa1…8afb](https://etherscan.io/address/0x3fa1f612964bb3c13b9f99dd24ae4ba833c28afb), an account without code.

## Reviewer notes

### Mechanism

verifyAccountWithSignature (contracts/DogeBall.sol, line 123) recovers a signer on line 126 and tests it on line 126 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeVerifyingAccount (contracts/DogeBall.sol, line 112) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: Sale() is false and authMint (line 150) needs it; 200 of 5,000 tokens are minted. The owner, an account without code that has sent 18 transactions, can turn the sale on with toggleSale (line 104); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale that is off and the owner's way to turn it on; migration notice and rating stand.
