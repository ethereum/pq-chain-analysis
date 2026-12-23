---
id: metaxpayment-915f87b5-rotate-signer-before-migrating
format: 2
title: MetaX NFT purchases stop if the verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier account takes real code; the owner can replace the verifier key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  name: MetaXPayment
  code: verified
  code_url: https://etherscan.io/address/0x915f87b5a6dacf7090783a6189dc192b5378a125#code
  copies: 2
  family: f3ad3e45035bc76ac7b43b1c23d963a3
  upgradeable: 'no'
  admin: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point adminVerifier at a new key with setAdminVerifier before moving the verifier account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  file: contracts/MetaXPayment.sol
  lines:
  - 90
  - 93
  has: require(recover == adminVerifier, "Invalid signature");
  says: the signer is recovered with ECDSA and must equal the stored adminVerifier
  for:
  - evidence-1
  - justification
  - what
- id: fulfil
  source: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  file: contracts/MetaXPayment.sol
  lines:
  - 41
  - 57
  has: 'seaport.fulfillBasicOrder{value: paymentVal_}(order_);'
  says: transfer validates the signature, then fulfils the Seaport order and sends the NFT to the buyer
  for:
  - what
- id: setter
  source: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  file: contracts/MetaXPayment.sol
  lines:
  - 32
  - 34
  has: adminVerifier = adminAddress_;
  says: setAdminVerifier replaces the verifier key, owner only
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  file: contracts/MetaXPayment.sol
  line: 106
  has: require(msg.sender == owner
  says: the owner check is a msg.sender check, not a signature
  for:
  - evidence-2
- id: owner
  call: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  fn: owner()(address)
  is: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: verifier
  call: '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  fn: adminVerifier()(address)
  is: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
  says: the verifier at the block is the owner's account
  for:
  - what
- id: ownercode
  code: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
  is: empty
  says: the owner and verifier account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
  is: 13
  says: the owner account has sent 13 transactions, so it is live
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x915f87b5a6dacf7090783a6189dc192b5378a125'
  is: '0'
  says: the contract holds no ETH at the block
  for:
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
- who: r-915f87b5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: MetaXPayment purchases go through transfer only with a plain ECDSA signature
    from the stored adminVerifier (no ERC-1271); the owner, a live account with no code, can replace the key with
    setAdminVerifier. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transfer requires ECDSA.recover == adminVerifier (MetaXPayment.sol:90-93); onlyOwner setAdminVerifier (32-34, 106) lets the codeless owner/verifier rotate it first"
  claims: "8e08a8bfe76be86871b20083011ffa0ded41b525d11181e6dad32dc0643f9eff"
related: []
---

## What happens

This contract buys an NFT on Seaport for a buyer only when the stored verifier key has signed the purchase with ECDSA. The verifier is the owner's own account. If it moves to real code, purchases are refused; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x915f87b5a6dacf7090783a6189dc192b5378a125#code) recovers the signer with ECDSA and requires it to equal adminVerifier.
- [setAdminVerifier](https://etherscan.io/address/0x915f87b5a6dacf7090783a6189dc192b5378a125#code) lets the owner replace the verifier key by a direct call.

## Reviewer notes

### Mechanism

transfer (MetaXPayment.sol, lines 36-70) first calls _validateSignature (lines 80-94), which hashes buyer, token id, token address and msg.value, recovers the signer of the eth-signed hash with OpenZeppelin ECDSA.recover and requires it to equal the stored adminVerifier. It then fulfils the Seaport basic order, forwards the NFT to the buyer and sends the rest of msg.value to the owner. setAdminVerifier (lines 32-34) replaces adminVerifier; it is onlyOwner (lines 105-108), a msg.sender check, so the owner can call it directly even after its account takes real code. At the block owner() and adminVerifier() are the same account, which has no code and nonce 13.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: _validateSignature uses only ECDSA.recover (line 90) and an equality check (line 93).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a signature another party holds and later relies on: the verifier's signature is consumed in the buyer's own purchase transaction; nothing is checked again later.
- Ruled out: a direct path without signature: transfer has no unsigned branch; buyers can still buy the same listing directly on Seaport, outside this contract.
- Ruled out: proxy: the scaffold found no proxy slots and no DELEGATECALL; the contract holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
