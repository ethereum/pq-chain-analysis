---
id: seadrop-e0b23d0d-rotate-signer-before-migrating
format: 2
title: SeaDrop signed mints stop for a drop whose signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a drop's signer moves its account to real code; the drop's NFT contract can add another
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  name: SeaDrop
  code: verified
  code_url: https://etherscan.io/address/0xe0b23d0d68574e3805b08ed0422d6696223399a7#code
  copies: 2
  family: 3795755c4d640e48048eed6d02b4f45d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have each drop's NFT contract add a new signer with updateSignedMintValidationParams before its signer's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  lines:
  - 398
  - 399
  has: address recoveredAddress = digest.recover(signature);
  says: mintSigned recovers the signer with ECDSA and validates it against the drop's stored params
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA recovery uses ecrecover
  for:
  - what
- id: params
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  lines:
  - 430
  - 431
  has: revert InvalidSignature(signer);
  says: a recovered signer with no stored validation params is rejected
  for:
  - evidence-1
  - justification
  - what
- id: update
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  lines:
  - 1247
  - 1250
  has: external onlyINonFungibleSeaDropToken
  says: updateSignedMintValidationParams is restricted to NFT drop contracts
  for:
  - action
  - evidence-1
  - justification
- id: add
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  line: 1285
  has: signedMintValidationParamsMap[signer] = signedMintValidationParams;
  says: the update stores parameters for a new or existing signer of the calling drop
  for:
  - action
  - justification
- id: only-token
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  lines:
  - 156
  - 159
  has: type(INonFungibleSeaDropToken).interfaceId
  says: only contracts reporting the SeaDrop token interface pass the modifier
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: signers
  call: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  fn: getSigners(address)(address[])
  args:
  - '0xbb53f8fdc6dd3be33b6099cab57dcb3fba172047'
  is:
  - '0x4cABE36641e214E4aC82c0504f774D832366b88A'
  says: the MnemonicX 2048 NFT has one signer registered here
  for:
  - what
- id: limits
  call: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  fn: getSignedMintValidationParams(address,address)(uint80,uint24,uint40,uint40,uint40,uint16,uint16)
  args:
  - '0xbb53f8fdc6dd3be33b6099cab57dcb3fba172047'
  - '0x4cabe36641e214e4ac82c0504f774d832366b88a'
  is:
  - 0
  - 1
  - 1690768800
  - 1753927200
  - 2048
  - 0
  - 0
  says: that signer's limits allow no signed mint ending after timestamp 1753927200 (2025-07-31)
  for:
  - what
- id: maxend
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  line: 456
  has: if (mintParams.endTime > signedMintValidationParams.maxEndTime) {
  says: a signed mint whose end time passes the stored maximum is refused
  for:
  - what
- id: active
  source: '0xe0b23d0d68574e3805b08ed0422d6696223399a7'
  file: src/SeaDrop.sol
  lines:
  - 605
  - 608
  has: _cast(block.timestamp > endTime)
  says: a mint whose end time has passed is refused
  for:
  - what
- id: nftname
  call: '0xbb53f8fdc6dd3be33b6099cab57dcb3fba172047'
  fn: name()(string)
  is: MnemonicX 2048
  says: the drop's NFT contract is MnemonicX 2048
  for:
  - what
- id: nftowner
  call: '0xbb53f8fdc6dd3be33b6099cab57dcb3fba172047'
  fn: owner()(address)
  is: '0x4cabe36641e214e4ac82c0504f774d832366b88a'
  says: the NFT's owner is the same account as its signer
  for:
  - what
- id: signercode
  code: '0x4cabe36641e214e4ac82c0504f774d832366b88a'
  is: empty
  says: the signer account has no code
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
- who: r-e0b23d0d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A SeaDrop deployment (bytecode differs from OpenSea''s main SeaDrop) whose mintSigned recovers
    the signer with ecrecover and rejects any signer the drop''s NFT contract has not registered; each drop''s NFT
    contract can register a new signer with updateSignedMintValidationParams. PQ-17 migration notice, re-rated from
    LOW to INFORMATIONAL. Correction after the card check found it silent on use: I answered the author''s question
    from the explorer''s log index and pinned it with calls; the MnemonicX 2048 drop has one signer here, an account
    without code that is also that NFT''s owner, whose limits end at 2025-07-31, so signed mints are dormant at
    the block until the owner stores new limits. The questions are answered and the card is confirmed. The refuter
    agreed with the earlier text.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSigned recovers via ecrecover and needs stored params (SeaDrop.sol 398-431); NFT contracts replace signers (1247-1285); maxEndTime 1753927200 < block time 1794969479: dormant"
  claims: "f68254fb4c73cbfe6088a75b11b0faf7263ad7c09e6c57f4f5dfae67305bd783"
related: []
---

## What happens

This SeaDrop takes a signed mint only if ECDSA recovers a signer the drop's NFT contract registered. MnemonicX 2048's one signer, also its owner, allowed signed mints only until July 2025: they are dormant. A signer whose account takes real code is refused; EIP-7702 delegations still work.

## Evidence

- [mintSigned](https://etherscan.io/address/0xe0b23d0d68574e3805b08ed0422d6696223399a7#code) recovers the signer with ECDSA and rejects one with no stored limits; NFT contracts update signers.

## Reviewer notes

### Mechanism

mintSigned builds the EIP-712 digest of the mint, marks it used and recovers the signer with OpenZeppelin ECDSA over ecrecover (SeaDrop.sol line 398; ECDSA.sol line 152). _validateSignerAndParams loads the calling drop's SignedMintValidationParams for that signer and reverts with InvalidSignature when none are stored (line 430). updateSignedMintValidationParams (line 1247) adds, updates or deletes a signer's parameters for msg.sender; it is callable only by a contract that reports the INonFungibleSeaDropToken interface through ERC-165 (modifier line 156), so each drop's NFT contract, through its own owner functions, replaces its signer. Under EIP-8151 a signer whose account has real code no longer recovers, so its signatures are rejected until the drop stores another signer. At the block the MnemonicX 2048 NFT (0xbb53f8fd) has one signer here, 0x4cabe366, an account without code that is also the NFT's owner; its stored maxEndTime is 1753927200 (2025-07-31), and mintSigned refuses an end time past it (line 456) or already passed (lines 605-608), so signed mints are dormant until the owner stores new limits through the NFT contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mintSigned compares only the ECDSA recovery (lines 398-399, 418-430).
- Ruled out: a fixed or tight gas amount: recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: the same card as OpenSea's main SeaDrop at 0x00005ea00ac477b1030ce78506496e8c2de24bf5: that address runs other bytecode (code hash 0x7200e8ad... against 0x9df6fe37... here), so this address is its own card.
- Ruled out: funds held: Multicall3 getEthBalance reads 0 ETH at the block; mint payments are forwarded to the creator and fee recipient in the same call (lines 738-758).
- Ruled out: Other drops: the explorer's log index shows SignedMintValidationParamsUpdated only for MnemonicX 2048 (blocks 17,790,025 and 17,811,261); the card does not claim it is the only drop.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
