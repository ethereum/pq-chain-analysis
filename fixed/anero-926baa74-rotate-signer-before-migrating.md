---
id: anero-926baa74-rotate-signer-before-migrating
format: 2
title: Anero mint signer keys must be replaced before they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key moves to real code; the owner can replace the keys before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  name: Anero
  code: verified
  code_url: https://etherscan.io/address/0x926baa7445d56d5e8632046409cdc7d5844ce344#code
  copies: 2
  family: af3c2493f19234a13ce16d5ce33a4bc5
  upgradeable: 'no'
  admin: '0xc6c7e01b61c20343dc79dab0778e980bd08d586e'
value:
  usd: 162
  whose: operator
  basis: held
activity:
  txs_90d: 80
impact: liveness
action: Replace the sale signer keys with setSigners before any of them moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  file: contracts/Anero.sol
  lines:
  - 163
  - 169
  has: address recoveredAddress = ECDSA.recover(message, signature);
  says: verifySigner recovers an ECDSA signature over the caller and compares it with the given signer
  for:
  - evidence-1
  - justification
  - what
- id: use-presale
  source: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  file: contracts/Anero.sol
  lines:
  - 183
  - 189
  has: revert("You are not presale member.");
  says: a presale mint reverts unless the signature matches a presale signer
  for:
  - what
- id: use-reserved
  source: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  file: contracts/Anero.sol
  line: 237
  has: require(verifySigner(signature, reservedSaleSigner)
  says: a reserved sale mint requires a signature of the reserved sale signer
  for:
  - what
- id: setter
  source: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  file: contracts/Anero.sol
  lines:
  - 315
  - 325
  has: reservedSaleSigner = _reservedSaleSigner;
  says: setSigners, owner only, replaces all four signer keys
  for:
  - action
  - evidence-1
  - justification
  - what
- id: toggle
  source: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  file: contracts/Anero.sol
  lines:
  - 120
  - 126
  has: saleEnabled = _enable;
  says: the owner can switch the sale on or off
  for:
  - what
- id: withdraw
  source: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  file: contracts/Anero.sol
  lines:
  - 328
  - 331
  has: function withdrawMoney() external onlyOwner nonReentrant {
  says: the ETH the contract holds is sale revenue that only the owner withdraws
  for:
  - whose
- id: owner
  call: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  fn: owner()(address)
  is: '0xc6c7e01b61c20343dc79dab0778e980bd08d586e'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xc6c7e01b61c20343dc79dab0778e980bd08d586e'
  min: 255
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: sale-off
  call: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  fn: saleEnabled()(bool)
  is: 'false'
  says: the sale is switched off at the block
  for:
  - what
- id: supply
  call: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  data: '0xc367ab4a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc6c7e01b61c20343dc79dab0778e980bd08d586e'
  is: 0x
  says: the owner can still mint one token, so the supply cap is not reached
  for:
  - what
- id: signer-slot
  storage: '0x926baa7445d56d5e8632046409cdc7d5844ce344'
  slot: 20
  is: '0x000000000000000000000000d04a914b3efae9721ecbbb7e8a9e5b5e11b3087e'
  says: the reserved sale signer is set
  for:
  - notes
- id: signer-code
  code: '0xd04a914b3efae9721ecbbb7e8a9e5b5e11b3087e'
  is: empty
  says: the reserved sale signer has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-926baa74, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Anero''s NFT mint accepts only passes ECDSA-signed by one of four stored signers, which the owner
    (a live key) replaces with setSigners; the sale is off but can reopen: INFORMATIONAL under PQ-17 (was LOW).
    whose is operator (sale revenue only the owner withdraws). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySigner (Anero.sol:163-169) uses ECDSA.recover only, all three sale mints require it, setSigners (315-325) is onlyOwner; owner EOA live, sale off but toggleable, cap not reached"
  claims: "88076dcafe581a0d51bf85554954f59a94bca6969626c415cad88474e64380a8"
related: []
---

## What happens

Anero's NFT sale mints only with a signature from a signer key that the owner sets. The sale is off, but the owner can turn it back on and tokens remain. A signer whose account moves to real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [verifySigner](https://etherscan.io/address/0x926baa7445d56d5e8632046409cdc7d5844ce344#code) recovers the buyer's pass with ECDSA, and setSigners lets the owner replace the four keys.

## Reviewer notes

### Mechanism

verifySigner (Anero.sol 163-169) recovers an ECDSA signature over the caller's address with OpenZeppelin ECDSA.recover and compares it with a stored signer. preSaleMint (171-200), raffleSaleMint (202-223) and reservedSaleMint (225-246) each require it against preSaleSigner1/2, raffleSaleSigner or reservedSaleSigner (slots 17-20, four keyless-code accounts with nonce 0). setSigners (315-325, onlyOwner) replaces all four. At the block saleEnabled is false, so getCurrentSaleMode is None; toggleSale (120-126, onlyOwner) turns it back on, and since all start times are past the mode would be ReservedSale. The owner is an EOA with nonce 255. devMint(1) from the owner succeeds in a call, so the supply cap is not reached. Under EIP-8151 a signer with real code recovers to nothing and its passes stop working; the owner can replace the keys first.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySigner uses only ECDSA.recover (lines 163-169).
- Ruled out: a closed path: the sale is off but the owner, an EOA with nonce 255, can call toggleSale and the start-time setters; the supply cap is not reached (devMint(1) from the owner succeeds).
- Ruled out: a rated issue under EIP-8151 alone: the recovery forwards all gas through Solidity ecrecover, and the dossier lists no replays.
- Ruled out: unset keys: slots 17-20 hold four nonzero addresses with no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
