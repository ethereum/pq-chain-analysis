---
id: mfermobile-6d994407-rotate-signer-before-migrating
format: 2
title: MferMobile free mints stop if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Free mints fail only if the signing key's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  name: MferMobile
  code: verified
  code_url: https://etherscan.io/address/0x6d994407f64b232d656c72bdc1d7727760ff1705#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38d5b1c1cbac1d464ccb5b26a06c288e718f6d79'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signing key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  lines:
  - 28
  - 36
  has: .recover(sig) == _signerAddress,
  says: the signature over the caller's address is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: freeholder
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  lines:
  - 57
  - 65
  has: require(!freeMinted[msg.sender], "Already free minted");
  says: the signed holder mint is free and once per caller
  for:
  - what
- id: freepub
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  line: 88
  has: quantity > 0 && msg.value >= PUBLIC_MINT_PRICE * (quantity - 1),
  says: the signed public mint gives one token free
  for:
  - what
- id: paid
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  lines:
  - 73
  - 79
  has: function publicMint(uint256 quantity) external payable {
  says: a paid public mint needs no signature
  for:
  - notes
- id: setter
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  lines:
  - 115
  - 117
  has: function setSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  lines:
  - 123
  - 139
  has: function withdraw() public onlyOwner {
  says: the ETH held is mint revenue the owner withdraws to the team's addresses
  for:
  - whose
- id: max
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  line: 11
  has: uint256 public constant MAX_SUPPLY = 5000;
  says: the supply cap is 5,000
  for:
  - what
- id: supplycheck
  source: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  file: contracts/MferMobile.sol
  line: 69
  has: require(totalSupply() + quantity <= MAX_SUPPLY, "Exceeds max supply");
  says: the public mints are limited only by the cap
  for:
  - what
- id: supply
  call: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  fn: totalSupply()(uint256)
  is: 319
  says: 319 tokens exist at the block
  for:
  - what
- id: signer
  storage: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  slot: 11
  is: '0x00000000000000000000000097d850ceb902f750b0ba64485240c264f56ac038'
  says: the stored signer is 0x97d850ceb902f750b0ba64485240c264f56ac038
  for:
  - action
  - evidence-1
  - what
- id: signercode
  code: '0x97d850ceb902f750b0ba64485240c264f56ac038'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  fn: owner()(address)
  is: '0x38d5b1c1cbac1d464ccb5b26a06c288e718f6d79'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x38d5b1c1cbac1d464ccb5b26a06c288e718f6d79'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x38d5b1c1cbac1d464ccb5b26a06c288e718f6d79'
  min: 16
  says: the owner has sent 16 transactions
  for:
  - evidence-2
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  is: 10000000000000000
  says: the contract holds 0.01 ETH
  for:
  - whose
- id: mint
  tx: '0x4dfb245b92adfd07ba3d892739a863f633eb9741984ab6ce41f1e0831e9255e3'
  to: '0x6d994407f64b232d656c72bdc1d7727760ff1705'
  ok: true
  says: a signed holderMint(uint256,bytes) call succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-6d994407, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MferMobile: two free mints need an ECDSA signature from one stored signer; the live owner can
    replace it with setSignerAddress. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: free mints compare the recovery with slot 11 signer; setSignerAddress owner-only; 319 of 5,000 minted"
  claims: "7224c4dbfa93e0d6e71fb00032959f68abe56bab9d2cb516a10e66f3ed087137"
related: []
---

## What happens

MferMobile gives each caller one free mint when a stored signer key has signed the caller's address. 319 of 5,000 tokens exist, so free mints stay open; the owner can stop them by changing the signer. If the signer's account takes real code, free mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [validateSignature](https://etherscan.io/address/0x6d994407f64b232d656c72bdc1d7727760ff1705#code) recovers the signature over the caller's address and requires the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x6d994407f64b232d656c72bdc1d7727760ff1705#code) lets the owner, an account that has sent transactions, replace the signer.
- [A free mint](https://etherscan.io/tx/0x4dfb245b92adfd07ba3d892739a863f633eb9741984ab6ce41f1e0831e9255e3) through the signed holder mint succeeded.

## Reviewer notes

### Mechanism

holderMint(uint256,bytes) and publicMint(uint256,bytes) (lines 57-94) run the validateSignature modifier (lines 28-36): it hashes msg.sender as an eth-signed message, recovers the signature with OpenZeppelin ECDSA and requires the result to equal _signerAddress (storage slot 11, 0x97d8...c038, an account with no code and nonce 0, so an off-chain signing key). A match gives the caller one free mint (freeMinted). The signature is over the caller's own address, so it acts for the caller. setSignerAddress (lines 115-117) is onlyOwner; the owner 0x38d5...6d79 has no code and has sent 16 transactions. Mints are limited only by MAX_SUPPLY 5,000 (lines 39, 69); totalSupply is 319, so the signed path can still succeed. Withdraw (lines 123-139) pays the mint revenue to fixed team addresses and the caller owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature recovers with ECDSA only (lines 28-36).
- Ruled out: a key-only direct call for the signing key: the key signs for other callers and has no own function; the paid mints (lines 51-54, 73-79) are a different act, paid not free, so this is not a lost shortcut.
- Ruled out: a closed path: totalSupply is 319 of 5,000 and the code has no pause or sale flag.
- Ruled out: a failure under the change alone: the dossier lists no replays and no fixed gas amount for the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
