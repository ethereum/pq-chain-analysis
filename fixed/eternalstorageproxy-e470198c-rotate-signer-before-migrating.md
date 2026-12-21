---
id: eternalstorageproxy-e470198c-rotate-signer-before-migrating
format: 2
title: USDT bridge stops releasing if its one validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the owner can add a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe470198cda121da5b6ad349d3577b166e5985917'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b#code
  proxy_of: '0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2578ed7f82494be69bdd517abf87e5f2c14ae650'
value:
  usd: 360998
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addValidator and remove the old one before the validator's account takes real code.
evidence_level: source
checks:
- id: impl
  call: '0xe470198cda121da5b6ad349d3577b166e5985917'
  fn: implementation()(address)
  is: '0x125ab2cA5071b60433d90bCE2dfC8e1E83ADAD2B'
  says: the proxy runs the ForeignBridgeErcToErc implementation 0x125ab2ca…
  for:
  - proxy_of
- id: impl-slot
  storage: '0xe470198cda121da5b6ad349d3577b166e5985917'
  slot: '0x8'
  is: '0x000000000000000000000000125ab2ca5071b60433d90bce2dfc8e1e83adad2b'
  says: slot 8 of the proxy, its _implementation variable, holds 0x125ab2ca…
  for:
  - proxy_of
  - upgradeable
- id: upg-slot
  storage: '0xe470198cda121da5b6ad349d3577b166e5985917'
  slot: '0x6'
  is: '0x0000000000000000000000002578ed7f82494be69bdd517abf87e5f2c14ae650'
  says: slot 6 of the proxy, its _upgradeabilityOwner variable, holds 0x2578ed7f…
  for:
  - admin
- id: upg-owner
  call: '0xe470198cda121da5b6ad349d3577b166e5985917'
  fn: upgradeabilityOwner()(address)
  is: '0x2578Ed7F82494BE69bdD517aBF87E5F2c14Ae650'
  says: the proxy's upgradeability owner is 0x2578ed7f…
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0xe470198cda121da5b6ad349d3577b166e5985917'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can point the proxy at new code
  for:
  - admin
  - upgradeable
- id: mode
  call: '0xe470198cda121da5b6ad349d3577b166e5985917'
  fn: getBridgeMode()(bytes4)
  is: '0xba4690f5'
  says: the proxy answers as an erc-to-erc foreign bridge
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe470198cda121da5b6ad349d3577b166e5985917'
  is: 361356537899
  says: the bridge holds 361,356.54 USDT
  for:
  - what
  - whose
- id: token
  call: '0xe470198cda121da5b6ad349d3577b166e5985917'
  fn: erc20token()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the bridged token is USDT
  for:
  - notes
- id: exec
  source: '0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b'
  file: ForeignBridgeErcToErc.sol
  lines:
  - 935
  - 936
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures first checks the validators' signatures on the message
  for:
  - evidence-1
  - what
- id: recover
  source: '0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b'
  file: ForeignBridgeErcToErc.sol
  lines:
  - 228
  - 229
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: each signature is recovered with ecrecover and must come from a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b'
  file: ForeignBridgeErcToErc.sol
  line: 1028
  has: erc20token().safeTransfer(_recipient, amount);
  says: a signed message pays the bridged token to the recipient it names
  for:
  - whose
- id: claim-guard
  source: '0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b'
  file: ForeignBridgeErcToErc.sol
  lines:
  - 1014
  - 1016
  has: require(_token != address(erc20token()));
  says: 'claimTokens cannot take the bridged token: it is held for bridge users'
  for:
  - whose
- id: proxy-validators
  call: '0xe470198cda121da5b6ad349d3577b166e5985917'
  fn: validatorContract()(address)
  is: '0x644e3cbC36f6b5D01c900065c732Df699Dcb492b'
  says: the bridge's signatures are checked against validator contract 0x644e3cbc…
  for:
  - what
- id: required
  call: '0x644e3cbc36f6b5d01c900065c732df699dcb492b'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one validator signature is required
  for:
  - what
- id: validators
  call: '0x644e3cbc36f6b5d01c900065c732df699dcb492b'
  fn: validatorList()(address[])
  is:
  - '0x042F7C46ACA3395cA8c8A623aB907aA673d53c99'
  says: the validator contract lists one validator
  for:
  - evidence-2
  - what
- id: val-impl
  call: '0x644e3cbc36f6b5d01c900065c732df699dcb492b'
  fn: implementation()(address)
  is: '0x2cBf0039bE9309c5dB08Fe7Ec2D770330CF0e873'
  says: the validator contract runs BridgeValidators 0x2cbf0039…
  for:
  - notes
- id: val-code
  code: '0x042f7c46aca3395ca8c8a623ab907aa673d53c99'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-2
- id: val-nonce
  nonce: '0x042f7c46aca3395ca8c8a623ab907aa673d53c99'
  is: 508
  says: the validator has nonce 508
  for:
  - evidence-3
- id: val-nonce-before
  nonce: '0x042f7c46aca3395ca8c8a623ab907aa673d53c99'
  at: 23183498
  is: 507
  says: the validator had nonce 507 before block 23,183,499
  for:
  - evidence-3
- id: val-nonce-after
  nonce: '0x042f7c46aca3395ca8c8a623ab907aa673d53c99'
  at: 23183499
  is: 508
  says: its nonce reached 508 at block 23,183,499 and is the same at the pinned block
  for:
  - evidence-3
- id: last-tx
  tx: '0x1a7eb8b5ac8298d02736330d801fd677231834b1938a7b33e9ed849b12ae7343'
  to: '0xe470198cda121da5b6ad349d3577b166e5985917'
  ok: true
  says: the validator's transaction at block 23,183,499 called executeSignatures on this bridge and succeeded
  for:
  - evidence-3
- id: add-remove
  source: '0x2cbf0039be9309c5db08fe7ec2d770330cf0e873'
  file: BridgeValidators.sol
  lines:
  - 355
  - 363
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator contract's owner adds and removes validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-guard
  source: '0x2cbf0039be9309c5db08fe7ec2d770330cf0e873'
  file: BridgeValidators.sol
  line: 243
  has: require(validatorCount() > requiredSignatures());
  says: a validator can be removed only while more validators remain than signatures required, so the new one is
    added first
  for:
  - action
- id: val-owner
  call: '0x644e3cbc36f6b5d01c900065c732df699dcb492b'
  fn: owner()(address)
  is: '0x2C1686fbBA3041c0C91b037a0C2445A57C559Ec0'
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
- id: owner-nonce-20m
  nonce: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  at: 20000000
  is: 23
  says: the owner had nonce 23 already at block 20,000,000
  for:
  - notes
- id: upg-eoa
  code: '0x2578ed7f82494be69bdd517abf87e5f2c14ae650'
  is: empty
  says: the upgradeability owner is an account with no code
  for:
  - notes
- id: upg-nonce
  nonce: '0x2578ed7f82494be69bdd517abf87e5f2c14ae650'
  is: 5
  says: the upgradeability owner has nonce 5
  for:
  - notes
- id: upg-nonce-20m
  nonce: '0x2578ed7f82494be69bdd517abf87e5f2c14ae650'
  at: 20000000
  is: 5
  says: the upgradeability owner had nonce 5 already at block 20,000,000
  for:
  - notes
- id: val-upg-owner
  call: '0x644e3cbc36f6b5d01c900065c732df699dcb492b'
  fn: upgradeabilityOwner()(address)
  is: '0x2578Ed7F82494BE69bdD517aBF87E5F2c14Ae650'
  says: the validator contract has the same upgradeability owner
  for:
  - notes
- id: val-upgrade
  source: '0x644e3cbc36f6b5d01c900065c732df699dcb492b'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the validator contract is an EternalStorageProxy its upgradeability owner can upgrade
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e470198c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the ForeignBridgeErcToErc EternalStorageProxy in use (implementation 0x125a...ad2b,
    whose own row is removed; 361,356.54 USDT, users''). executeSignatures recovers the required signature with
    ecrecover and requires isValidator on 0x644e...492b (one validator 0x042f...3c99, no code; one signature required);
    no ERC-1271. INFORMATIONAL PQ-17 rotate notice, impact liveness: the validator contract''s owner 0x2c16...9ec0
    (EOA) can addValidator then removeValidator (count must exceed required). claimTokens refuses the bridged token;
    only the upgradeabilityOwner 0x2578...e650 (EOA) can upgrade. The author set proxy_of, upgradeable and admin
    over the tool''s reads with checks; the refuter confirmed them. Refuter agreed with no objection.'
related: []
---

## What happens

The bridge pays out the 361,356.54 USDT it holds on messages signed with ECDSA by a validator of its validator contract, which lists one validator and needs one signature. If that validator's account takes real code, releases stop until the owner adds another; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b#code) recovers each signature with ecrecover and requires a listed validator.
- The [validator contract](https://etherscan.io/address/0x2cbf0039be9309c5db08fe7ec2d770330cf0e873#code) lets its owner add and remove validators; it lists one, which has no code.
- The validator's [last transaction](https://etherscan.io/tx/0x1a7eb8b5ac8298d02736330d801fd677231834b1938a7b33e9ed849b12ae7343), on 2025-08-20, relayed a message to this bridge.

## Reviewer notes

### Mechanism

The proxy runs ForeignBridgeErcToErc 0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b (implementation() and storage slot 8). executeSignatures (lines 935-952) calls Message.hasEnoughValidSignatures with validatorContract() 0x644e3cbc36f6b5d01c900065c732df699dcb492b; that function (lines 200-233) reads requiredSignatures() from the validator contract (1 at the block), recovers each signature with ecrecover and requires isValidator(recoveredAddress) and distinct signers. A passing message transfers the bridged token, USDT, to the recipient (onExecuteMessage, line 1028). The validator contract is an EternalStorageProxy of BridgeValidators 0x2cbf0039be9309c5db08fe7ec2d770330cf0e873; validatorList() is [0x042f7c46aca3395ca8c8a623ab907aa673d53c99], an account with no code that has nonce 508. Its owner 0x2c1686fbba3041c0c91b037a0c2445a57c559ec0 (no code, nonce 23) can call addValidator and removeValidator (lines 355-363); removal requires more validators than required signatures (line 243), so the owner adds the new key first and then removes the old one. The bridge and the validator contract share the upgradeabilityOwner 0x2578ed7f82494be69bdd517abf87e5f2c14ae650 (no code, nonce 5), which can also upgrade either proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures recovers with ecrecover and asks only isValidator of the recovered address (lines 228-229); there is no code check or second branch.
- Ruled out: a direct release without validator signatures: claimTokens, open only to the upgradeabilityOwner, refuses the bridged token (line 1016); only an upgrade of the proxy by 0x2578ed7f82494be69bdd517abf87e5f2c14ae650 would move the USDT another way.
- Ruled out: a dead key holder: the validator owner 0x2c1686fbba3041c0c91b037a0c2445a57c559ec0 and the upgradeabilityOwner 0x2578ed7f82494be69bdd517abf87e5f2c14ae650 have no code and have nonce 23 and 5, so they are presumed live; neither has sent a transaction since block 20,000,000 (same nonces then).
- Ruled out: the implementation 0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b: its own row is removed as implementation code used only behind this proxy.
- Ruled out: the filed bulk cards for other ForeignBridgeErcToErc addresses (0x1801a5c5e72d174c3989399047975f962cf61c01, 0x17cbe2c71859125a61df4daf0bc9c161e91c398d) rate the same check LOW as an older rule; this card follows the migration-notice rule (INFORMATIONAL), since nothing breaks unless the validator moves its own account to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
