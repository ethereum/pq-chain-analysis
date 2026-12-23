---
id: gasmonster-a4741ca3-fixed-signer
format: 2
title: Presale minting stops if GasMonster's fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints need a voucher from the fixed private signer; if that account takes real code, presale
  minting stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  name: GasMonster
  code: verified
  code_url: https://etherscan.io/address/0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73003550281b1518f92193e5ea32fd526b665784'
value:
  usd: 974
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or redeploy with a new signer, before the signer migrates.
evidence_level: source
checks:
- id: signer-slot
  storage: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  slot: '0x1a'
  is: '0x0000000000000000000000002c45cc0366a5af141a8422b3a521ac95898d8522'
  says: storage slot 26 holds the private signer 0x2c45cc03
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x2c45cc0366a5af141a8422b3a521ac95898d8522'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x2c45cc0366a5af141a8422b3a521ac95898d8522'
  min: 1
  says: the signer account has sent transactions
  for:
  - notes
- id: signer-ctor
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: GasMonster.sol
  lines:
  - 138
  - 138
  has: signer = msg.sender;
  says: the constructor sets signer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: is-message
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: contracts/libs/SignerVerification.sol
  lines:
  - 7
  - 12
  has: return recoverSigner(getPrefixedHashMessage(concatenatedParams), signature) == signer;
  says: presale vouchers are compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: contracts/libs/SignerVerification.sol
  lines:
  - 25
  - 28
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the voucher is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: mint-presale
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: GasMonster.sol
  lines:
  - 154
  - 162
  has: SignerVerification.isMessageVerified(signer, signature, _addressToString(msg.sender))
  says: mintOnPreSale requires the signer's voucher
  for:
  - notes
- id: paused
  call: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - evidence-2
  - what
- id: owner-getter
  call: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: owner()(address)
  is: '0x73003550281b1518f92193e5ea32fd526b665784'
  says: the owner is 0x73003550
  for:
  - evidence-2
  - whose
- id: owner-nonce
  nonce: '0x73003550281b1518f92193e5ea32fd526b665784'
  min: 1
  says: the owner account is live
  for:
  - notes
- id: unpause
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: contracts/PausableMint.sol
  lines:
  - 15
  - 17
  has: function unpauseMint() external onlyOwner {
  says: the owner can unpause minting
  for:
  - evidence-2
  - what
- id: public-sale
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: GasMonster.sol
  lines:
  - 173
  - 177
  has: function mintOnPublicSale(uint256 quantity) external payable {
  says: the public sale path needs no signature
  for:
  - what
- id: public-ts
  call: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: publicSaleTimestamp()(uint256)
  is: 1661191200
  says: the public sale timestamp has passed
  for:
  - notes
- id: withdraw-eth
  source: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  file: contracts/Withdrawable.sol
  lines:
  - 24
  - 27
  has: function withdrawETH() external onlyOwner {
  says: the owner withdraws the ETH balance
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  is: '540000000000000000'
  says: the contract holds 0.54 ETH at the block
  for:
  - evidence-2
  - whose
- id: no-setter
  selector: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
- id: no-1271
  selector: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
- id: no-upgrade
  selector: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4741ca3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified GasMonster 0xa4741ca3, not a proxy and not upgradeable. Its private signer sits at storage
    slot 26: 0x2c45cc03, set once in the constructor (line 138) with no setter (setSigner absent). mintOnPreSale
    (154-165) calls SignerVerification.isMessageVerified(signer, signature, _addressToString(msg.sender)); the library''s
    recoverSigner (25-28) calls ecrecover and isMessageVerified (12) compares with signer; no ERC-1271 selector.
    The signer is a live EOA (nonce 146, no code). Minting is paused at the block (paused() true), but owner 0x73003550
    is live (nonce 45) and unpauseMint is onlyOwner; publicSaleTimestamp has passed and mintOnPublicSale needs no
    signature. The contract holds 0.54 ETH (74), sale proceeds withdrawn only by owner via withdrawETH, so whose
    is operator. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: buyers submit the presale voucher,
    the signer is a fixed third-party key, and buyers cannot make it vouch. Impact liveness: presale minting stops,
    public sale remains. Refuter r-a4741ca3 agreed with no objection; no correction. Draft written by the reader
    session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm slot 26 signer 0x2c45cc03 set once, ECDSA-only presale check, paused but live owner can unpause, and 0.54 ETH operator proceeds."
  claims: "85ddfdac776bae0251db321252b15b4f90bb5add4dcc7aa60c94f28de57f07dd"
related: []
---

## What happens

GasMonster mints presale NFTs only when a signature over the buyer's address recovers to private signer 0x2c45cc03, set once in the constructor. If the signer takes real code, ecrecover returns nothing and presale minting stops; buyers cannot make it vouch. The owner can unpause the public sale.

## Evidence

- [GasMonster.sol](https://etherscan.io/address/0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8#code) sets the private signer in its constructor and checks the presale voucher with ecrecover through SignerVerification.
- [The contract](https://etherscan.io/address/0xa4741ca34692a45c20dcbb24dcdf51fa2ce3bdb8#code) holds 0.54 ETH; mint is paused at the block, and owner 0x73003550 can unpause it.

## Reviewer notes

### Mechanism

GasMonster's constructor sets private signer = msg.sender (GasMonster.sol 138), stored at slot 26; no function assigns it again and no setter selector exists. mintOnPreSale (154-165) calls SignerVerification.isMessageVerified(signer, signature, _addressToString(msg.sender)) (159); SignerVerification.recoverSigner (SignerVerification.sol 25-28) calls ecrecover and isMessageVerified (12) compares the result with signer. _mint is whenNotPaused (209). paused() is true at the block, owner() is 0x73003550 (EOA, nonce 45) and can call unpauseMint (PausableMint.sol 15-17); publicSaleTimestamp is 1661191200 (past) and mintOnPublicSale needs no signature (173-177). The contract holds 0.54 ETH and $974 of sale proceeds; withdrawETH sends ETH to the owner (Withdrawable.sol 24-27). Signer 0x2c45cc03 is an EOA (nonce 146, no code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: SignerVerification calls ecrecover directly and no isValidSignature selector exists.
- Ruled out: A signer setter: signer is assigned only in the constructor (line 138); the selector setSigner(address) is absent.
- Ruled out: A closed path: mint is paused, but owner 0x73003550 is live and unpauseMint is onlyOwner; the public sale path also needs no signature.
- Ruled out: Locked funds: the contract holds sale proceeds and withdrawETH is onlyOwner, so whose is operator.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
