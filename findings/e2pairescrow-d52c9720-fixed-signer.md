---
id: e2pairescrow-d52c9720-fixed-signer
format: 2
title: Airdrop claims fail if the transit key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claim holders send the transit key's signature and cannot make its account vouch; the key is fixed at deployment.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xd52c972052ed9be589c2fa937f7e5d6ed85f868d"
  name: "e2pAirEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd52c972052ed9be589c2fa937f7e5d6ed85f868d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6"
value:
  usd: 281
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the transit account free of real code while any claim link is unclaimed; the key cannot be replaced.
evidence_level: source
checks:
- id: transit-store
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 312
  has: AIRDROP_TRANSIT_ADDRESS = _airdropTransitAddress;
  says: the deployment stores the transit address every claim check must match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 333
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the transit check recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: hash-binds
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 332
  - 333
  has: 'keccak256("\x19Ethereum Signed Message:\n32", _addressSigned, _referralAddress)'
  says: the transit signature covers the link's address and the referral address
  for:
  - what
- id: transit-require
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 387
  has: require(verifyLinkPrivateKey(AIRDROP_TRANSIT_ADDRESS, _transitAddress, _referralAddress, _keyV, _keyR, _keyS));
  says: every claim must pass the transit key's signature against the stored address
  for:
  - what
- id: link-require
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 390
  has: require(verifyReceiverAddress(_transitAddress, _recipient, _recipientV, _recipientR, _recipientS));
  says: every claim must also pass the link key's signature over the recipient
  for:
  - what
- id: link-recover
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 355
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the link check recovers with ecrecover too
  for:
  - what
- id: pay
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 453
  - 454
  has: _recipient.transfer(CLAIM_AMOUNT_ETH);
  says: an accepted claim pays the recipient 0.005 ETH from the contract
  for:
  - what
- id: gates
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 410
  - 423
  has: whenNotStopped
  says: withdraw runs only while the contract is neither paused nor stopped
  for:
  - evidence-2
- id: exit
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 478
  - 480
  has: AIRDROPPER.transfer(address(this).balance);
  says: the airdropper can move the whole ether balance out with no signature check
  for:
  - action
  - evidence-2
  - whose
- id: design
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 260
  - 260
  has: Airdropper generates claim links
  says: the design gives the airdropper the transit key that signs the links
  for:
  - action
  - evidence-3
- id: erc1271
  selector: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: claim-eth
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: CLAIM_AMOUNT_ETH()(uint256)
  is: 5000000000000000
  says: each accepted claim pays 0.005 ETH
  for:
  - what
- id: claim-amount
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: CLAIM_AMOUNT()(uint256)
  is: 20000000000000000000
  says: tokens a claim moves
  for:
  - notes
- id: token-addr
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: TOKEN_ADDRESS()(address)
  is: '0x543ff227f64aa17ea132bf9886cab5db55dcaddf'
  says: the token leg at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  is: 185000000000000000
  says: the escrow holds 0.185 ETH
  for:
  - evidence-2
- id: not-paused
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: paused()(bool)
  is: false
  says: paused is False at the block
  for:
  - evidence-2
- id: not-stopped
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: stopped()(bool)
  is: false
  says: the contract is not stopped at the block
  for:
  - evidence-2
- id: transit
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: AIRDROP_TRANSIT_ADDRESS()(address)
  is: '0x71847341f180fd6e84aacead55ead8d4f23d4564'
  says: the stored transit address
  for:
  - evidence-3
  - what
- id: transit-code
  code: '0x71847341f180fd6e84aacead55ead8d4f23d4564'
  is: empty
  says: the transit account at the block
  for:
  - evidence-3
  - justification
  - what
- id: transit-nonce
  nonce: '0x71847341f180fd6e84aacead55ead8d4f23d4564'
  is: 0
  says: the transit key has sent 0 transactions
  for:
  - evidence-3
- id: airdropper
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: AIRDROPPER()(address)
  is: '0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6'
  says: the airdropper
  for:
  - notes
- id: airdropper-code
  code: '0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6'
  is: empty
  says: the airdropper's account at the block
  for:
  - notes
- id: exit-run
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: getEtherBack()(bool)
  from: '0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6'
  is: true
  says: called from the airdropper at the block it returns true, so the exit works
  for:
  - evidence-2
  - whose
- id: open
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  data: '0x3d8d020a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000001cee6faeae7fdad1acdda5dc065806d9422776bb35851f54f6e005a952c04d207b69fcb3b04a1215b09be5ff934acc84f56c48ac43ab0696f55245ac39818e9bc7000000000000000000000000000000000000000000000000000000000000001ba3d0218b5340db1a54c17476c7b4f73a3e4355b145c5aa1099091d90352e5a0d6ba73acc1cf83869766fe4d435adb88fa126c556c8dc687ba689045c2e2910be'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
    '0x543ff227f64aa17ea132bf9886cab5db55dcaddf':
      stateDiff:
        '0x1ec4c44415e74b6c332deccc0b30cf316c987a2d0a7e5370f1b48301ef43f9d0': '0x0000000000000000000000000000000000000000000000281d901f4fdd100000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: "with a test transit key and 740 GEN put on the airdropper, a claim passes"
  for: [what, justification, notes]
- id: closed-now
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  data: '0x3d8d020a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000001cee6faeae7fdad1acdda5dc065806d9422776bb35851f54f6e005a952c04d207b69fcb3b04a1215b09be5ff934acc84f56c48ac43ab0696f55245ac39818e9bc7000000000000000000000000000000000000000000000000000000000000001ba3d0218b5340db1a54c17476c7b4f73a3e4355b145c5aa1099091d90352e5a0d6ba73acc1cf83869766fe4d435adb88fa126c556c8dc687ba689045c2e2910be'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts: true
  says: "without that GEN the same claim fails, so claims are closed at the block"
  for: [what, evidence-2, notes]
- id: no-gen
  call: '0x543ff227f64aa17ea132bf9886cab5db55dcaddf'
  fn: balanceOf(address)(uint256)
  args: ['0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6']
  is: 0
  says: 'the airdropper holds no GEN at the block'
  for: [what, evidence-2, notes]
- id: wrong-signer
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  data: '0x3d8d020a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000001cee6faeae7fdad1acdda5dc065806d9422776bb35851f54f6e005a952c04d207b69fcb3b04a1215b09be5ff934acc84f56c48ac43ab0696f55245ac39818e9bc7000000000000000000000000000000000000000000000000000000000000001ba3d0218b5340db1a54c17476c7b4f73a3e4355b145c5aa1099091d90352e5a0d6ba73acc1cf83869766fe4d435adb88fa126c556c8dc687ba689045c2e2910be'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: "the claim is refused with the real transit key stored"
  for: [evidence-1, justification]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Transit key read, no setter. Claims fail today because the airdropper has no GEN, and pass with a test key once it does. The card says so. Link holders send and lose; the airdropper can take the ETH back."
  claims: "dbec01113f41be1d3e3c695b03357e8188dbc8ab9f8c3a256155ea2bdd1f0193"
related:
- e2pairescrow-f59e0f67-fixed-signer
---

## What happens

A claim link pays 0.005 ETH and 20 GEN if withdraw recovers the transit key over the link's address. Claims fail today: the airdropper holds no GEN. Once it does, they work again, but if the transit key's account takes real code they fail for good; link holders cannot make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xd52c972052ed9be589c2fa937f7e5d6ed85f868d#code) recovers the transit key's signature and requires it to match the address stored at deployment.
- At the block [this escrow](https://etherscan.io/address/0xd52c972052ed9be589c2fa937f7e5d6ed85f868d) holds 0.185 ETH, is not paused and not stopped, and the airdropper has a signature-free exit.
- The transit account [0x7184...4564](https://etherscan.io/address/0x71847341f180fd6e84aacead55ead8d4f23d4564) has no code and has sent 0 transactions; the design gives the airdropper the transit key.

## Reviewer notes

### Mechanism

Same verified e2pAirEscrow code as the card e2pairescrow-f59e0f67-fixed-signer. withdraw runs only while neither paused nor stopped and requires the link unused, the transit signature (recovered with ecrecover over the link's address and referral, compared with AIRDROP_TRANSIT_ADDRESS) and the link key's signature over the recipient. The constructor writes AIRDROP_TRANSIT_ADDRESS once; nothing else assigns it and there is no proxy. getEtherBack needs only the airdropper. At the block: transit 0x71847341f180fd6e84aacead55ead8d4f23d4564 (empty, nonce 0), airdropper 0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6 (empty), paused False, balance 185000000000000000 wei, claim 5000000000000000 wei, token amount 20000000000000000000. Claim holders send the call and lose when it fails; only the transit account's own code could vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 5,219 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6
- Sourcify for 0xd52c972052ed9be589c2fa937f7e5d6ed85f868d: verified, name e2pAirEscrow
- value at block 26,690,000: 0.18 ETH + 0 priced tokens = $281
- Not read: how many links remain unclaimed, which only the logs show.
- Path: closed at the block and reopenable. Each claim also moves 20 GEN from the airdropper by transferFrom; its balance is 0 (allowance 740). With 740 GEN written into its balance and a test transit key a claim passes; without the GEN it reverts.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of e2pairescrow-f59e0f67-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5109), who read the code and the transit key, and ran a claim with test keys, with and without the missing GEN.
