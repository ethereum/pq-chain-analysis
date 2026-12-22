---
id: electricsheep-5658c984-rotate-signer-before-migrating
format: 2
title: TNT signed mints fail if a signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5658c98440d1053a790758f8370db18239aa1576'
  name: ElectricSheep
  code: verified
  code_url: https://etherscan.io/address/0x5658c98440d1053a790758f8370db18239aa1576#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd11f368cca0d6b46cea3b088505ae0fc1c7b5f63'
value:
  usd: 27
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set new keys with setSignatureVerificationKey before moving a signing key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/SignatureVerifier.sol
  lines:
  - 89
  - 91
  has: return ECDSA.recover(digest, signature);
  says: the builder-mint signer is recovered with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: oz
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.5.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 4.5.0, which recovers with ecrecover only
  for:
  - what
- id: oz-ecrecover
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - notes
- id: builder-cmp
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/SignatureVerifier.sol
  lines:
  - 53
  - 60
  has: if (getBuilderMintRecoverAddress(quota, signature) != verificationKey.builderMint) { revert InvalidSignature();
  says: a builder mint reverts unless the recovered address equals the stored builder key
  for:
  - evidence-1
  - justification
  - what
- id: allow-cmp
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/SignatureVerifier.sol
  lines:
  - 33
  - 40
  has: if (getAllowlistRecoverAddress(quota, signature) != verificationKey.allowlist) { revert InvalidSignature();
  says: an allowlist mint reverts unless the recovered address equals the stored allowlist key
  for:
  - what
- id: setter
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/SignatureVerifier.sol
  lines:
  - 69
  - 77
  has: address keyForBuilderMint ) external onlyOwner { verificationKey.allowlist = keyForAllowlist; verificationKey.publicSale
    = keyForPublicSale; verificationKey.builderMint = keyForBuilderMint;
  says: the owner replaces all three signing keys with setSignatureVerificationKey
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keys
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: verificationKey()(address,address,address)
  is:
  - '0xb34f9423ee0e9fc46737f5ba13c6f077e917fcbc'
  - '0x0000000000000000000000000000000000000000'
  - '0xb28386f41838343bb38c6b9ea096ac67dc5064ed'
  says: the allowlist and builder keys are set; the public-sale key is zero
  for:
  - evidence-1
  - what
- id: key-allow-code
  code: '0xb34f9423ee0e9fc46737f5ba13c6f077e917fcbc'
  is: empty
  says: the allowlist key's account has no code
  for:
  - notes
- id: key-builder-code
  code: '0xb28386f41838343bb38c6b9ea096ac67dc5064ed'
  is: empty
  says: the builder key's account has no code
  for:
  - notes
- id: owner
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: owner()(address)
  is: '0xd11f368cca0d6b46cea3b088505ae0fc1c7b5f63'
  says: the owner that can replace the keys and restart sales
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xd11f368cca0d6b46cea3b088505ae0fc1c7b5f63'
  is: 43
  says: the owner is an account that has sent 43 transactions, so it is live
  for:
  - justification
- id: active
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: builderMintActive()(bool)
  is: true
  says: the builder mint phase is active
  for:
  - what
- id: allow-active
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: allowlistActive()(bool)
  is: true
  says: the allowlist phase is active
  for:
  - notes
- id: public-off
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: publicSaleActive()(bool)
  is: false
  says: the public sale is not active
  for:
  - notes
- id: minted
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: currentMintedAmount()(uint64,uint64,uint64,uint64)
  is:
  - 10
  - 6
  - 0
  - 3
  says: 10 builder, 6 allowlist, 0 public and 3 team tokens are minted
  for:
  - what
- id: builder-max
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: builderMintMaxAmount()(uint256)
  is: 10
  says: the builder mint cap is 10, already reached
  for:
  - what
- id: allow-max
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: allowlistMaxAmount()(uint256)
  is: 6
  says: the allowlist cap is 6, already reached
  for:
  - what
- id: cap-code
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/ElectricSheep.sol
  line: 127
  has: if (currentMintedAmount.builderMint + quantity > builderMintMaxAmount) {
  says: a builder mint past the cap reverts
  for:
  - what
- id: allow-cap-code
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/ElectricSheep.sol
  line: 162
  has: if (currentMintedAmount.allowlist + quantity > allowlistMaxAmount) {
  says: an allowlist mint past the cap reverts
  for:
  - notes
- id: restart
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/SalePhaseConfiguration.sol
  lines:
  - 72
  - 84
  has: uint256 maxAmount ) external onlyOwner { if (builderMintActive) { revert SaleAlreadyStarted(); } builderMintPrice
    = price; builderMintMaxPerAddress = maxMintPerAddress; builderMintMaxAmount = maxAmount; builderMintActive =
    true;
  says: the owner can start the builder mint again with a new cap once it is stopped
  for:
  - evidence-2
- id: stop
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/SalePhaseConfiguration.sol
  line: 92
  has: function stopBuilderMint() external onlyOwner {
  says: the owner can stop the builder mint
  for:
  - evidence-2
- id: next
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: nextTokenId()(uint256)
  is: 19
  says: 19 tokens are minted of a collection of 10,000
  for:
  - notes
- id: size
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: COLLECTION_SIZE()(uint256)
  is: 10000
  says: the collection size is 10,000
  for:
  - notes
- id: tnt
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: name()(string)
  is: TNT
  says: the token is named TNT
  for:
  - notes
- id: withdraw
  source: '0x5658c98440d1053a790758f8370db18239aa1576'
  file: contracts/NFT/lib/Withdrawable.sol
  line: 13
  has: function withdrawAll() external onlyOwner nonReentrant {
  says: the ETH held (mint payments) leaves only to the owner
  for:
  - whose
- id: refund
  call: '0x5658c98440d1053a790758f8370db18239aa1576'
  fn: refundConfig()(bool,uint256,address)
  is:
  - false
  - 1000000000000000
  - '0xd11f368cca0d6b46cea3b088505ae0fc1c7b5f63'
  says: refunds to holders are disabled
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5658c98440d1053a790758f8370db18239aa1576'
  is: 15000000000000000
  says: the contract holds 0.015 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5658c984, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TNT (ElectricSheep code, copy of removed 0x3fd36d72): builder and allowlist mints recover with
    OpenZeppelin ECDSA 4.5.0 against keys the owner sets with setSignatureVerificationKey, no ERC-1271. Both sales
    are active but at their caps (10/10, 6/6); the owner, a live plain account, can restart them. INFORMATIONAL
    migration notice (PQ-17). Refuter agrees; verify_card accepted. Third copy 0x626ee857 listed on the task.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: builder and allowlist mints recover with OZ ECDSA 4.5.0 against owner-set keys (ecdsa, oz, builder-cmp, allow-cmp); caps reached but restartable (minted, restart)"
  claims: "8690b55629e304a1db75ae119788caadbfa2c8e207c294f935cc730c9a926658"
related: []
---

## What happens

TNT mints builder and allowlist tokens only with an ECDSA signature from a key the owner sets; both sales are open but have reached their caps. If a signing key's account takes real code, those mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [verifyBuilderMint](https://etherscan.io/address/0x5658c98440d1053a790758f8370db18239aa1576#code) recovers the signer with ECDSA and requires it to equal the stored builder key.
- [setSignatureVerificationKey](https://etherscan.io/address/0x5658c98440d1053a790758f8370db18239aa1576#code) lets the owner replace the keys; the owner can also restart a sale with a new cap.

## Reviewer notes

### Mechanism

builderMint and allowlistMint (ElectricSheep.sol 119-181) run callerIsUser, the phase flag, the collection-size check, then verifyBuilderMint / verifyAllowlist (SignatureVerifier.sol 33-61): each reverts if the stored key is zero, then recovers an EIP-712 digest of (caller, quota) with OpenZeppelin 4.5.0 ECDSA.recover (plain ecrecover, no ERC-1271) and requires it to equal verificationKey.builderMint / .allowlist. At the block both phases are active, keys are set (allowlist 0xb34f..., builder 0xb283..., both EOAs without code), publicSale key is zero and publicSale inactive. currentMintedAmount is 10 builder / 6 allowlist, equal to builderMintMaxAmount 10 and allowlistMaxAmount 6, so both signed mints now revert on the cap (lines 127, 162): dormant. The owner (EOA, nonce 43) can stopBuilderMint/stopAllowlist and start again with a higher cap, and can replace all three keys with setSignatureVerificationKey (onlyOwner). nextTokenId is 19 of COLLECTION_SIZE 10,000. Mint proceeds (0.015 ETH) leave only by owner-only withdrawAll; refunds are disabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-first check for a signing key with code: SignatureVerifier calls only OpenZeppelin 4.5.0 ECDSA.recover, which is ecrecover alone; no isValidSignature anywhere in the contract source.
- Ruled out: Closed for good: both signed sales have hit their caps, but the live owner EOA can stop and restart each sale with a new cap (startBuilderMint, startAllowlist), so the path is dormant, not closed.
- Ruled out: A direct call by the key holder doing the same act (PQ-19): the signing keys authorise other users' paid mints; no function lets a key holder approve a mint without signing. teamMint is a separate owner-only mint with its own 200 cap, not the same act.
- Ruled out: Unset or code-holding keys: the allowlist and builder keys are set and hold no code at the block; the public-sale key is zero and that sale is inactive.
- Ruled out: Breaks by itself: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: Other deployments of this code (ElectricSheep at 0x3fd36d72..., 0x626ee857...) have their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
