---
id: eternalstorageproxy-775db939-rotate-signer-before-migrating
format: 2
title: ETH bridge stops signing deposits if its one validator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the owner can add a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0xf106ec891045d0608dfc85d736cada0c747d35bc#code
  proxy_of: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  copies: 2
  family: 9c8a31f6d14efbd90466a53878047f59
  upgradeable: 'yes'
  admin: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
value:
  usd: 124797
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new validator with addRewardableValidator, then remove the old one, before the validator's account
  takes real code.
evidence_level: source
checks:
- id: impl
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: implementation()(address)
  is: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  says: the proxy runs the HomeBridgeNativeToErc implementation 0xf106ec89…
  for:
  - proxy_of
- id: impl-slot
  storage: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  slot: '0x8'
  is: '0x000000000000000000000000f106ec891045d0608dfc85d736cada0c747d35bc'
  says: slot 8 of the proxy, its _implementation variable, holds 0xf106ec89…
  for:
  - proxy_of
  - upgradeable
- id: upg-slot
  storage: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  slot: '0x6'
  is: '0x000000000000000000000000ed56547402b8368a4bfde7ae55cd8395757eace3'
  says: slot 6 of the proxy, its _upgradeabilityOwner variable, holds 0xed565474…
  for:
  - admin
- id: upg-owner
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: upgradeabilityOwner()(address)
  is: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  says: the proxy's upgradeability owner is 0xed565474…
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can point the proxy at new code
  for:
  - admin
  - upgradeable
- id: upg-guard
  source: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  file: EternalStorageProxy.sol
  line: 280
  has: require(msg.sender == upgradeabilityOwner());
  says: only the upgradeability owner can upgrade
  for:
  - admin
- id: upg-eoa
  code: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  is: empty
  says: the upgradeability owner is an account with no code
  for:
  - notes
- id: upg-nonce
  nonce: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  is: 18
  says: the upgradeability owner has nonce 18
  for:
  - notes
- id: mode
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: getBridgeMode()(bytes4)
  is: '0x92a8d7fe'
  says: the proxy answers with the bridge mode of this implementation
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x775db93999c339e04276040069e2a08aaf3c13d4'
  is: '69156594407927800980'
  says: the bridge holds 69.16 ETH
  for:
  - what
- id: deposit
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  lines:
  - 1282
  - 1284
  has: nativeTransfer(msg.sender);
  says: ETH sent to the bridge is a user's deposit to cross
  for:
  - what
  - whose
- id: deposit-event
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  line: 1297
  has: emit UserRequestForSignature(_receiver, valueToTransfer);
  says: a deposit asks the validators for signatures
  for:
  - what
  - whose
- id: claim-guard
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  line: 1366
  has: require(_token != address(0));
  says: claimTokens refuses the native coin, which the bridge holds for its users
  for:
  - whose
- id: claim-native
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  lines:
  - 593
  - 594
  has: claimNativeCoins(_to);
  says: address zero stands for the native coin in claims
  for:
  - whose
- id: submit
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  line: 966
  has: require(msg.sender == Message.recoverAddressFromSignedMessage(signature, message, false));
  says: the submitted signature must recover to the caller
  for:
  - evidence-1
  - justification
  - what
- id: only-validator
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  lines:
  - 295
  - 296
  has: require(validatorContract().isValidator(msg.sender));
  says: only a listed validator may call submitSignature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf106ec891045d0608dfc85d736cada0c747d35bc'
  file: HomeBridgeNativeToErc.sol
  line: 81
  has: return ecrecover(hashMessage(message, isAMBMessage), uint8(v), r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: proxy-validators
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: validatorContract()(address)
  is: '0xef3892317082a15626195d7b1c65bb687235972c'
  says: the bridge's validators are kept in validator contract 0xef389231…
  for:
  - what
- id: required
  call: '0xef3892317082a15626195d7b1c65bb687235972c'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one validator signature is required
  for:
  - evidence-2
  - what
- id: validators
  call: '0xef3892317082a15626195d7b1c65bb687235972c'
  fn: validatorList()(address[])
  is:
  - '0x9035fcff5fd2d2f3b4a25ad3b9e11998f2f361a8'
  says: the validator contract lists one validator
  for:
  - evidence-2
  - what
- id: val-impl
  call: '0xef3892317082a15626195d7b1c65bb687235972c'
  fn: implementation()(address)
  is: '0xfa046626040b200b61e94f81ce822cf472b121d1'
  says: the validator contract runs RewardableValidators 0xfa046626…
  for:
  - evidence-2
- id: val-code
  code: '0x9035fcff5fd2d2f3b4a25ad3b9e11998f2f361a8'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-2
- id: val-nonce
  nonce: '0x9035fcff5fd2d2f3b4a25ad3b9e11998f2f361a8'
  is: 732
  says: the validator has nonce 732
  for:
  - evidence-3
- id: val-nonce-before
  nonce: '0x9035fcff5fd2d2f3b4a25ad3b9e11998f2f361a8'
  at: 23219259
  is: 731
  says: the validator had nonce 731 before block 23,219,260, so its last transaction is in that block
  for:
  - evidence-3
- id: last-tx
  tx: '0xb4bbb6ac96bdeaea3a44770d39857bba3cb6cbc4c9da5d038376aeb6d777c7dc'
  to: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  ok: true
  says: the validator's transaction at block 23,219,260 (selector 0x995b2cff, executeAffirmation) to this bridge
    succeeded
  for:
  - evidence-3
- id: add
  source: '0xfa046626040b200b61e94f81ce822cf472b121d1'
  file: RewardableValidators.sol
  lines:
  - 358
  - 360
  has: function addRewardableValidator(address _validator, address _reward) external onlyOwner {
  says: the validator contract's owner adds validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xfa046626040b200b61e94f81ce822cf472b121d1'
  file: RewardableValidators.sol
  lines:
  - 365
  - 366
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner removes validators
  for:
  - action
  - evidence-2
- id: remove-guard
  source: '0xfa046626040b200b61e94f81ce822cf472b121d1'
  file: RewardableValidators.sol
  line: 242
  has: require(validatorCount() > requiredSignatures());
  says: a validator can be removed only while more remain than signatures required, so the new one is added first
  for:
  - action
- id: add-ok
  call: '0xef3892317082a15626195d7b1c65bb687235972c'
  data: '0x7739ab2900000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222'
  from: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  is: 0x
  says: the owner can add a validator at the block
  for:
  - action
  - justification
- id: add-other
  call: '0xef3892317082a15626195d7b1c65bb687235972c'
  data: '0x7739ab2900000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account cannot add a validator
  for:
  - action
- id: val-owner
  call: '0xef3892317082a15626195d7b1c65bb687235972c'
  fn: owner()(address)
  is: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  says: the validator contract's owner is 0x2c1686fb…
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  is: 23
  says: the owner has nonce 23
  for:
  - notes
- id: limits
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: maxPerTx()(uint256)
  is: '1000000000000000000000'
  says: deposits of up to 1,000 ETH are accepted
  for:
  - notes
- id: min
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: minPerTx()(uint256)
  is: '1000000000000000000'
  says: the smallest deposit is 1 ETH
  for:
  - notes
- id: owner-nonce-20m
  nonce: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  at: 20000000
  is: 23
  says: the owner had nonce 23 already at block 20,000,000
  for:
  - notes
- id: upg-nonce-20m
  nonce: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  at: 20000000
  is: 17
  says: the upgradeability owner had nonce 17 at block 20,000,000 and has sent a transaction since
  for:
  - notes
- id: daily
  call: '0x775db93999c339e04276040069e2a08aaf3c13d4'
  fn: dailyLimit()(uint256)
  is: '1000000000000000000001'
  says: the daily deposit limit is 1,000 ETH plus 1 wei
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-775db939, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: POA HomeBridgeNativeToErc behind EternalStorageProxy (impl 0xf106...35bc; upgradeability owner
    0xed56...ace3). submitSignature requires a listed validator as caller and an ECDSA signature recovering to it
    (one validator 0x9035...61a8, no code; one signature required); no ERC-1271. A migrated validator stops deposits
    being signed until the owner 0x2c16...9ec0 adds a validator (simulated); executeAffirmation needs no signature.
    Not PQ-15 (checked once, when stored). 69.16 ETH of users; idle since 2025-08-25 but open. Re-rated LOW -> INFORMATIONAL
    PQ-17, liveness; consistent with eternalstorageproxy-e470198c. Refuter agreed with no objection.'
related: []
---

## What happens

The bridge holds 69.16 ETH users locked to cross chains; its one validator signs each deposit with ECDSA, and the signature must recover to the caller. If that validator's account takes real code, deposits go unsigned until the owner adds another; an EIP-7702 delegation keeps working.

## Evidence

- [submitSignature](https://etherscan.io/address/0xf106ec891045d0608dfc85d736cada0c747d35bc#code) requires a validator as caller and the ECDSA signature it submits to recover to that caller.
- The [validator contract](https://etherscan.io/address/0xfa046626040b200b61e94f81ce822cf472b121d1#code) lets its owner add and remove validators; it lists one, which has no code, and needs one signature.
- The validator's [last transaction](https://etherscan.io/tx/0xb4bbb6ac96bdeaea3a44770d39857bba3cb6cbc4c9da5d038376aeb6d777c7dc), on 2025-08-25, confirmed a release on this bridge with executeAffirmation.

## Reviewer notes

### Mechanism

The proxy runs HomeBridgeNativeToErc 0xf106ec891045d0608dfc85d736cada0c747d35bc (slot 8). ETH sent to its fallback or relayTokens (1282-1298) stays here and emits UserRequestForSignature. A validator of 0xef3892317082a15626195d7b1c65bb687235972c then calls submitSignature (963-996): onlyValidator checks the caller (296) and the submitted signature, recovered with ecrecover (63-82), must equal msg.sender (966). Once requiredSignatures() (1) are stored, CollectedSignatures is emitted for the other chain. Under EIP-8151 a validator with real code recovers nothing, so its submitSignature reverts. executeAffirmation (932-961), which releases ETH here, needs only a validator as caller. The validator contract runs RewardableValidators 0xfa046626040b200b61e94f81ce822cf472b121d1 and lists 0x9035fcff5fd2d2f3b4a25ad3b9e11998f2f361a8 (no code, nonce 732); its owner 0x2c1686fbba3041c0c91b037a0c2445a57c559ec0 adds validators and removes them while more remain than required.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code branch: recoverAddressFromSignedMessage only calls ecrecover (63-82), compared with msg.sender (966).
- Ruled out: a direct path: the signature is what the validator delivers for the other chain; nothing records a deposit's signature without it.
- Ruled out: own funds or entry: the recovered address must be the caller, but the caller must be a stored validator (296) signing for users' deposits: a stored signer set.
- Ruled out: a lock of releases: executeAffirmation needs no signature.
- Ruled out: a dead key holder: owner 0x2c1686fb (nonce 23) and upgradeabilityOwner 0xed565474 (nonce 18, 17 at block 20,000,000) have no code; the owner's addRewardableValidator call succeeds at the block.
- Ruled out: deposits closed: dailyLimit is 1,000 ETH plus 1 wei, maxPerTx 1,000 ETH, minPerTx 1 ETH.
- Ruled out: the filed bulk card for this address rates it LOW by an older rule; this follows the migration-notice rule. Owner 0x2c1686fb also holds the USDT bridge's validator contract (eternalstorageproxy-e470198c), whose card agrees.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
