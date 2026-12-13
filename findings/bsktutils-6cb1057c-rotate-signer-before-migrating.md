---
id: bsktutils-6cb1057c-rotate-signer-before-migrating
format: 2
title: Alvara basket signer key must be rotated before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key, and in-kind exits
  need no signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  name: BSKTUtils
  project: alvara
  code: verified
  code_url: https://etherscan.io/address/0x65c37f752d14d58cb3cee9ad1524db2bccc19498#code
  proxy_of: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  copies: 1
  upgradeable: 'yes'
  admin: '0xefafce93ba579c019b571e69e62fc7188522f4ff'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with updateSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/utils/BSKTUtils.sol
  line: 29
  has: contract BSKTUtils is Initializable, IBSKTUtils, OwnableUpgradeable {
  says: the code behind the proxy is the contract BSKTUtils
  for:
  - name
- id: team
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/utils/BSKTUtils.sol
  line: 49
  has: AlvaraSwapDataV2(
  says: the verified source names Alvara in its signed-message typehash
  for:
  - project
- id: ecdsa
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/utils/BSKTUtils.sol
  line: 460
  has: address recoveredSigner = ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/utils/BSKTUtils.sol
  line: 464
  has: return recoveredSigner == signer;
  says: the recovered address must equal the one stored signer
  for:
  - evidence-1
  - justification
  - what
- id: routes
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/interfaces/IBSKTUtils.sol
  lines:
  - 17
  - 24
  has: BSKT._tokensToEth, reached from both withdrawETH and claimFee
  says: the signed routes are basket creation, contributions and ETH withdrawals of baskets
  for:
  - what
- id: offchain
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/utils/BSKTUtils.sol
  lines:
  - 36
  - 38
  has: signatures already in flight from the off-chain signer
  says: the signer is the team's off-chain signing service
  for:
  - action
- id: rotate
  source: '0x65c37f752d14d58cb3cee9ad1524db2bccc19498'
  file: contracts/utils/BSKTUtils.sol
  lines:
  - 137
  - 141
  has: function updateSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with updateSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer
  call: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  fn: signer()(address)
  is: '0xe54c0c99e91b43f3ce32e4e32fc84574319f5c82'
  says: the stored signer key is set
  for:
  - what
- id: signercode
  code: '0xe54c0c99e91b43f3ce32e4e32fc84574319f5c82'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  fn: owner()(address)
  is: '0x14a770b012f17bbbe294046fa8b7e6aeb78b0194'
  says: the owner that can call updateSigner
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: ownerlive
  nonce: '0x14a770b012f17bbbe294046fa8b7e6aeb78b0194'
  is: 47
  says: the owner account has sent 47 transactions
  for:
  - what
- id: strict
  call: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  fn: strictDomainBinding()(bool)
  is: true
  says: only domain-bound signatures are accepted
  for:
  - notes
- id: admin
  storage: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000efafce93ba579c019b571e69e62fc7188522f4ff'
  says: the proxy admin is the ProxyAdmin 0xefafce93
  for:
  - evidence-3
  - what
- id: adminowner
  call: '0xefafce93ba579c019b571e69e62fc7188522f4ff'
  fn: owner()(address)
  is: '0x14a770b012f17bbbe294046fa8b7e6aeb78b0194'
  says: the proxy admin is owned by the same account
  for:
  - evidence-3
  - what
- id: upgrade
  selector: '0xefafce93ba579c019b571e69e62fc7188522f4ff'
  fn: upgrade(address,address)
  says: the proxy admin has upgrade(proxy, implementation)
  for:
  - evidence-3
  - what
- id: factoryutils
  call: '0x7c884c834e1f1a62fee0ad81c7db117327aab46c'
  fn: bsktUtils()(address)
  is: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  says: the Alvara basket factory names this proxy as its signature verifier
  for:
  - evidence-2
  - what
- id: factorypaused
  call: '0x7c884c834e1f1a62fee0ad81c7db117327aab46c'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the block
  for:
  - what
- id: basketfactory
  call: '0x6115346cb196e975fab3842802da0375acf27cdd'
  fn: factory()(address)
  is: '0x7c884c834e1f1a62fee0ad81c7db117327aab46c'
  says: the basket 0x6115346c belongs to that factory
  for:
  - evidence-2
  - what
- id: contribtx
  tx: '0xb8f8a57051568dba72b39c1cf9d47c7618a8663f081fea0da700e5d40dcef6e0'
  to: '0x6115346cb196e975fab3842802da0375acf27cdd'
  ok: true
  says: a signed contribution to the basket succeeded at block 26,351,647
  for:
  - evidence-2
  - what
- id: sigok
  call: '0x6cb1057c64e78eb9254d05d6f5efcc3c4d9f2334'
  data: '0x9b8e0fcf000000000000000000000000000000000000000000000000000000006aed07aa00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000000000000000000000000000000020000000000000000000000008e729198d1c59b82bd6bba579310c40d740a11c2000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000001b500000000000000000000000000000000000000000000000000000000000000bc00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000024807ed2379000000000000000000000000111116058b9828cdcdd810c502b925c14f34ca11000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000008e729198d1c59b82bd6bba579310c40d740a11c2000000000000000000000000111116058b9828cdcdd810c502b925c14f34ca1100000000000000000000000011c734eeaea0f06dd2496333adaca79c838e3c330000000000000000000000000000000000000000000000000018c749fb1430000000000000000000000000000000000000000000000001461e56a73ead2902750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000e90000000000000000000000000000000000000000000000cb00006800004e00a0744c8c09000000000000000000000000000000000000000090cbe4bdd538d6e9b379bff5fe72c3d67a521de500000000000000000000000000000000000000000000000000001307a55c7a004041c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2d0e30db002a00000000000000000000000000000000000000000000001447acf000000000000ee63c1e5802a8ff49323d42be0af7a1b2f3005b67da55e0c6bc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2111111125421ca6dc452d289314280a0f8842a650000000000000000000000000000000000000000000000396637c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e807ed2379000000000000000000000000111116058b9828cdcdd810c502b925c14f34ca11000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000111116058b9828cdcdd810c502b925c14f34ca1100000000000000000000000011c734eeaea0f06dd2496333adaca79c838e3c33000000000000000000000000000000000000000000000000000aa8ebb08e4000000000000000000000000000000000000000000000000000000a9b46abd5380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008600000000000000000000000000000000000000000000000000006800001a4061c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2d0e30db080206c4eca27c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2111111125421ca6dc452d289314280a0f8842a65000000000000000000000000000000000000000000000000000aa8ebb08e40000000000000000000000000000000000000000000000000000000396637c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a9850b37ce1ce8fa579e25d01d439baea83af06f74e6a0ea890446eb5a6b6d944e6b1f88e4bbffb5eee66a9a28953a27d6d1e0c74291791ed1ecde0dabeae5491c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6115346cb196e975fab3842802da0375acf27cdd'
  at: 26351646
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the deadline, swap data, weights and signature of that transaction verify at this proxy for the basket as
    caller on the contribute route
  for:
  - evidence-2
  - what
  - whose
- id: basketowner
  call: '0x6115346cb196e975fab3842802da0375acf27cdd'
  fn: getOwner()(address)
  is: '0x93b87148ee366bc0299b4ef0c7f744ffef41a9d1'
  says: the basket's owner is the account that sent the contribution, not the verifier's owner
  for:
  - whose
- id: lpholder
  call: '0x11c734eeaea0f06dd2496333adaca79c838e3c33'
  fn: balanceOf(address)(uint256)
  args:
  - '0x93b87148ee366bc0299b4ef0c7f744ffef41a9d1'
  is: 1606775278681879292312
  says: that account holds the basket's LP tokens
  for:
  - whose
- id: lpsupply
  call: '0x11c734eeaea0f06dd2496333adaca79c838e3c33'
  fn: totalSupply()(uint256)
  is: 1606775731418983453039
  says: the LP supply; the account holds almost all of it
  for:
  - whose
- id: pairalva
  call: '0x8e729198d1c59b82bd6bba579310c40d740a11c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11c734eeaea0f06dd2496333adaca79c838e3c33'
  is: 9635692179544966433226
  says: the basket's pair holds ALVA tokens contributors paid in
  for:
  - whose
- id: inkind
  call: '0x6115346cb196e975fab3842802da0375acf27cdd'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x93b87148ee366bc0299b4ef0c7f744ffef41a9d1'
  is: 0x
  says: an LP holder's in-kind withdraw(uint256) runs without a signature at the block
  for:
  - justification
- id: ethsig
  call: '0x6115346cb196e975fab3842802da0375acf27cdd'
  data: '0xf56b774d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x93b87148ee366bc0299b4ef0c7f744ffef41a9d1'
  reverts_with: '0x4be6321b'
  says: the basket's withdrawETH refuses an LP holder's call without a signature (InvalidSignatureLength)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6cb1057c-b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Alvara BSKTUtils proxy: the factory names it as basket verifier; contributions and withdrawETH
    need its one stored ECDSA signer; live; the owner can updateSigner or upgrade. Redo after the first refuter
    (caller unidentified); second refuter agreed and found a non-test basket (Genesis BSKT) as well. PQ-17 INFORMATIONAL.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Alvara BSKTUtils proxy: the factory names it as verifier and baskets use it; one stored ECDSA signer; live; owner can updateSigner. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "1961f7ee29027ae451a5b2ca3f4ec871f2432d5072fe3cbfa9f8597aab779fd7"
related: []
---

## What happens

Alvara baskets accept signed contributions and ETH withdrawals only when this verifier recovers its stored signer. The path is live: a basket's signed contribution went through it, and its factory is not paused. If the signer's account takes real code, these fail until the owner replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0x65c37f752d14d58cb3cee9ad1524db2bccc19498#code) recovers each signature with ecrecover and compares it with the stored signer; it has no ERC-1271 path.
- [A contribution](https://etherscan.io/tx/0xb8f8a57051568dba72b39c1cf9d47c7618a8663f081fea0da700e5d40dcef6e0) to an Alvara basket carried a signature that this verifier accepts for that basket.
- The [owner](https://etherscan.io/address/0x14a770b012f17bbbe294046fa8b7e6aeb78b0194) can replace the signer with updateSigner, and also owns the proxy admin that can upgrade the code.

## Reviewer notes

### Mechanism

The proxy delegates to BSKTUtils. Its three verifySignature overloads and verifyPortfolioSignature (lines 297-445) check the deadline, build a domain-bound hash (chain id, this contract, the caller) and call _recoversToSigner (lines 453-465), which applies the EIP-191 prefix, splits a 65-byte signature, calls ecrecover and returns true only if the recovered address equals the stored signer. strictDomainBinding is true at the block, so the legacy unbound hash is no longer accepted on the four-field routes. updateSigner (lines 137-141, onlyOwner) replaces the key; the owner is an account without code that has sent 47 transactions. The EIP-1967 admin is a ProxyAdmin owned by the same account, with upgrade and upgradeAndCall. The functions are views; callers act on the boolean. The factory 0x7c884c83 returns this proxy from bsktUtils() and is not paused. Its basket 0x6115346c (beacon proxy, unverified code) took a signed contribution in transaction 0xb8f8a570; replaying that transaction's deadline, swap data, weights and signature through the route-tagged verifySignature (route 2) from the basket at the block before returns true, so the basket's contribute route asks this proxy. The basket's LP is held by its owner 0x93b87148, not by the verifier's owner. withdraw(uint256), the in-kind exit, runs for that holder at the block without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _recoversToSigner calls only ecrecover (lines 453-465).
- Ruled out: an unset or contract signer: signer() is 0xe54c0c99e91b43f3ce32e4e32fc84574319f5c82, which has no code at the block.
- Ruled out: an unused implementation: this address is the proxy itself, initialized with a signer and an owner; the implementation 0x65c37f75 was removed as a row of its own.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover through Solidity, which forwards all gas.
- Ruled out: a sole-exit claim: the basket's in-kind withdraw(uint256) succeeds for its LP holder at the block with no signature; only contribute, withdrawETH, claimFee and creation are signed.
- Ruled out: verification by another contract on the basket's behalf: the signature verifies only with the basket as caller (the hash binds the caller).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
