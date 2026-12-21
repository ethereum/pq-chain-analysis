---
id: pulsar-74cb3173-rotate-signer-before-migrating
format: 2
title: Pulsar minting stops if its price signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the price signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  name: Pulsar
  code: verified
  code_url: https://etherscan.io/address/0x74cb3173c3a45c1131802f0e4866dbf51c80f139#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new price operator with setPriceOperator before moving the owner account that signs prices to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  file: contracts/SignatureVerification.sol
  line: 30
  has: recovered = digest.recover(signature);
  says: the price signature is recovered with ECDSA
  for:
  - what
- id: compare
  source: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  file: contracts/SignatureVerification.sol
  lines:
  - 51
  - 54
  has: if (recovered != expected) {
  says: the call reverts unless the recovered address is the expected operator
  for:
  - evidence-1
  - justification
  - what
- id: mintcheck
  source: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  file: contracts/Pulsar.sol
  line: 129
  has: _verifyPriceInfo(priceDenominator, nonce, deadline, signature, _priceOperator);
  says: mint checks the signed price against the stored price operator
  for:
  - evidence-1
  - what
- id: setter
  source: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  file: contracts/Pulsar.sol
  lines:
  - 85
  - 87
  has: function setPriceOperator(address operator) external payable onlyOwner {
  says: the owner replaces the price operator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pays
  source: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  file: contracts/Pulsar.sol
  line: 136
  has: IERC20(titanxAddress).transferFrom(msg.sender, address(this), toDistribute + toBridge);
  says: the minter pays tokens from its own balance
  for:
  - notes
- id: fee
  source: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  file: contracts/Pulsar.sol
  line: 178
  has: if ((titanxAmount / priceDenominator) != msg.value) {
  says: the minter pays an ETH fee set by the signed price
  for:
  - notes
- id: operator
  call: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  fn: priceOperator()(address)
  is: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  says: the stored price operator at the block
  for:
  - action
  - what
- id: owner
  call: '0x74cb3173c3a45c1131802f0e4866dbf51c80f139'
  fn: owner()(address)
  is: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  says: the owner is the same address as the price operator
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  is: empty
  says: the owner and operator account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  min: 334
  says: the owner account has sent 334 transactions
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
- who: r-74cb3173, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says users'' funds, but nothing Pulsar holds is owed to users (minters are paid
    in PULSAR in the same call); what it holds is protocol fees for buy-and-burn, Helios, DragonX and the bridge,
    so whose should be operator (the card was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Pulsar mint accepts only an ECDSA price signature from the
    stored price operator; the owner (same keyless address, 334 txs) can setPriceOperator, and onlyOwner checks
    the caller so it works after migration too. Correction: the refuter showed whose ''users'' wrong (mint fees
    go on to protocol destinations, lines 136-141, 163-169, 192-193); the contract holds 0, so whose is now left
    empty rather than argued. Otherwise the refuter agrees.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer, no ERC-1271 path exists, the owner or admin can replace the key as the calls at the block show, and no other card covers this address."
  claims: "ed1d8a855efc4e7b4e1b3d846aba48956bab0de37f1b81d1337d3c5d580562e4"
related: []
---

## What happens

Pulsar mints tokens only with a price signed by one stored price operator key, checked with ECDSA; that key is the owner's address. If that account moves to real code, minting stops until the owner sets a new operator; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x74cb3173c3a45c1131802f0e4866dbf51c80f139#code) checks the signed price against the stored price operator; the owner-only setPriceOperator replaces it.

## Reviewer notes

### Mechanism

mint (Pulsar.sol line 129) calls _verifyPriceInfo with the stored _priceOperator. _verifyFromOperator (SignatureVerification.sol lines 36-58) marks the nonce used, rejects a zero operator, recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (line 30) and reverts unless the recovered address equals the operator (line 52), then checks the deadline. The signed price sets the ETH fee the caller must send (line 178). setPriceOperator (line 85, onlyOwner) replaces the operator. At block 26,438,999 priceOperator() and owner() both return 0xb8a4...f2d2, an account with no code and nonce 334. Because onlyOwner checks msg.sender, the owner can still call setPriceOperator directly after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the recovery uses ECDSA.recover only and compares addresses (SignatureVerification.sol lines 28-58).
- Ruled out: an unset or contract key: priceOperator() is a nonzero account with no code at the block.
- Ruled out: a dead owner: owner() is an account with no code and 334 sent transactions at the block.
- Ruled out: a mint path without the signature: mint is the only function that mints to callers, and it always checks the operator's signature (line 129).
- Ruled out: holdings: at the block the address holds 0 ETH, 0 WETH, 0 TITANX and 0 of its own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
