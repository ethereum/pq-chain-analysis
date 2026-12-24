---
id: replicantx-ea930142-fixed-signer
format: 2
title: ReplicantX buyers' signed purchases stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  name: ReplicantX
  code: verified
  code_url: https://etherscan.io/address/0xea930142c75104f998dbccffefcf2f7eefcf1616#code
  copies: 4
  family: f4bc8d36f1b1ddcb43f31c4904db1419
  upgradeable: 'no'
  admin: '0x9f753fc6c985262e5f6a63f12e30b0486d45a4b1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 52
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code while sales may restart; this contract cannot replace that
  key.
evidence_level: source
checks:
- id: recover
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: contracts/CollectionBase.sol
  line: 134
  has: address signer = message.recover(signature);
  says: the purchase signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: contracts/CollectionBase.sol
  line: 135
  has: require(signer == _signingAddress, "Invalid signature");
  says: a purchase needs the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: match2
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: contracts/CollectionBase.sol
  line: 163
  has: require(signer == _signingAddress, "Invalid signature");
  says: presale purchases and claims need the same stored signer
  for:
  - evidence-1
  - what
- id: init
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: contracts/ERC721CollectionBase.sol
  lines:
  - 53
  - 60
  has: require(_signingAddress == address(0), "Already initialized");
  says: the signer is written once, by the initializer the constructor calls
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot0
  storage: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  slot: 0
  is: '0x7796b979e5b94dc9787776f64ee18eff9f711363'
  says: the stored signer is 0x7796...1363
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0x7796b979e5b94dc9787776f64ee18eff9f711363'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x7796b979e5b94dc9787776f64ee18eff9f711363'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: active
  call: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  fn: active()(bool)
  is: false
  says: the sale is deactivated
  for:
  - what
- id: remaining
  call: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  fn: purchaseRemaining()(uint16)
  is: 3777
  says: 3,777 tokens are left
  for:
  - what
- id: max
  call: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  fn: purchaseMax()(uint16)
  is: 7777
  says: the supply is 7,777
  for:
  - notes
- id: activate
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: contracts/ReplicantX.sol
  lines:
  - 105
  - 111
  has: ) external override adminRequired {
  says: the owner or an admin can restart the sale with activate
  for:
  - what
- id: owner
  call: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  fn: owner()(address)
  is: '0x9f753fc6c985262e5f6a63f12e30b0486d45a4b1'
  says: the owner at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x9f753fc6c985262e5f6a63f12e30b0486d45a4b1'
  is: 53
  says: the owner is an account that has sent transactions
  for:
  - what
- id: withdraw
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: contracts/ReplicantX.sol
  lines:
  - 69
  - 74
  has: _withdraw(recipient, amount);
  says: sale proceeds are withdrawn by the owner or an admin
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: who-sends
  source: '0xea930142c75104f998dbccffefcf2f7eefcf1616'
  file: 'contracts/CollectionBase.sol'
  line: 128
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea930142, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: minting does not stop for good; the owner or admin can still premint the 3,777 left without
    a signature; the title should say buyers'' signed purchases and claims stop (the card was edited after this
    answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ReplicantX: purchases and claims need the ECDSA signature of a signer written once at deployment
    that no function replaces, so the row moves to fixed-signer, INFORMATIONAL PQ-17. Sale off at the block; a live
    owner can restart it and can premint without a signature. Refuter objected only to the title (''mints stop for
    good''); reader changed it to buyers'' signed purchases. Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchases and claims require the ECDSA-recovered address to equal the signer written once in _initialize (CollectionBase.sol 134-135, 163; ERC721CollectionBase.sol 53-60); slot 0 signer has no code"
  claims: "a4d08996d2ff6007e897a52aa74b2f9cae930701301026f24b40732b690c1af0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "173a4e128ba259d74c80d39d2237aad902649c2f3f6f430b30c56da372a2d47d"
related: []
---

## What happens

ReplicantX lets buyers buy or claim NFTs only with an ECDSA signature from one signer set at deployment. If that signer's account takes real code, both stop for good. The sale is off, 3,777 of 7,777 unsold; the owner or an admin can restart it. Minters can't make the key vouch.

## Evidence

- [Purchases and claims](https://etherscan.io/address/0xea930142c75104f998dbccffefcf2f7eefcf1616#code) recover the signer with ECDSA and require the signer stored once at deployment.
- The [stored signer](https://etherscan.io/address/0x7796b979e5b94dc9787776f64ee18eff9f711363) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

purchase (ERC721CollectionBase.sol 199-280) and claim (180-194) call _validatePurchaseRequest or _validatePurchaseRequestWithAmount (CollectionBase.sol 117-166), which recover the signer with OpenZeppelin ECDSA (ecrecover) and require it to equal _signingAddress (slot 0). _signingAddress is written only by _initialize (ERC721CollectionBase.sol 53-60), which refuses a second call and is called only from the constructor. The contract is not a proxy and has no other write of the slot. At the block the sale is deactivated (active false) with 3,777 tokens left; activate (adminRequired: the owner, a live EOA with nonce 53, or the one admin) can restart purchases and set a claim window. The signer 0x7796...1363 recovered in 458 calls in 2022 and has nonce 0 and no code. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the validation functions have none (CollectionBase.sol 117-166).
- Ruled out: a setter for the signer: _signingAddress is assigned only in _initialize, guarded by 'Already initialized' (ERC721CollectionBase.sol 53, 60); the contract is not upgradeable.
- Ruled out: a direct path for buyers: none; the owner or an admin can still mint to chosen addresses with premint while the sale is off (ReplicantX.sol 94-100), without a signature, but cannot sell.
- Ruled out: path closed for good: no, the sale is off but a live owner can call activate.
- Ruled out: breaks by itself: no fixed gas amount; ECDSA.recover uses the plain ecrecover call, and the dossier lists no replays.
- Ruled out: other addresses running this code (the family counts 4): this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
