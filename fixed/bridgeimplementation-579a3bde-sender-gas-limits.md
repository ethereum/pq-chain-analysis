---
id: bridgeimplementation-579a3bde-sender-gas-limits
format: 2
title: Bridge redemptions with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: A sender's tight gas limit runs out when each guardian signature check costs more; a higher limit
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  name: BridgeImplementation
  code: verified
  code_url: https://etherscan.io/address/0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab#code
  proxy_of: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 200279
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate gas limits for completeTransfer under EIP-8151 wherever they are set, before activation.
evidence_level: onchain
checks:
- id: tx
  tx: '0x80173fc72a007c68437d5adb2a205fbee3f5b5e3374b501e80f2bed6fc41ada8'
  to: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  ok: true
  says: a real completeTransfer sent to this bridge succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: complete
  source: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  file: contracts/bridge/Bridge.sol
  line: 270
  has: function completeTransfer(bytes memory encodedVm) public {
  says: completeTransfer is open to any caller
  for:
  - evidence-2
  - what
- id: verify
  source: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  file: contracts/bridge/Bridge.sol
  lines:
  - 280
  - 283
  has: wormhole().parseAndVerifyVM(encodedVm); require(valid, reason); require(verifyBridgeVM(vm), "invalid emitter");
  says: the bridge has its core verify the signed message and checks the emitter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payout
  source: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  file: contracts/bridge/Bridge.sol
  line: 350
  has: SafeERC20.safeTransfer(transferToken, transferRecipient, transferAmount);
  says: a native token transfer is paid out of what the bridge holds to the recipient
  for:
  - evidence-2
  - what
  - whose
- id: core
  call: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  fn: wormhole()(address)
  is: '0x01e82b67367de9f805e55de730d5007a752912a8'
  says: the bridge's core is 0x01e82b67
  for:
  - evidence-2
  - what
- id: quorum
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: quorum(uint256)(uint256)
  args:
  - 4
  is: 3
  says: four guardians need three signatures
  for:
  - justification
  - what
- id: gset
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 0
  is:
  - - '0x214f15d574a4d7895eed709f80f7b49e5fe5ad29'
    - '0x78c7b8dd49cedd6311f03357bbd7299b4d747852'
    - '0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb'
    - '0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1'
  - 0
  says: guardian set 0 holds four keys
  for:
  - what
- id: gindex
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 0
  says: guardian set 0 is current
  for:
  - what
- id: emitter
  call: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  fn: bridgeContracts(uint16)(bytes32)
  args:
  - 255
  is: '0x7f42f8e21128e70c7a30098a32c5c388de7eb4ffc6ef7dd86f72e8e11acc4800'
  says: the emitter of chain 255 that signed tx 0x80173fc7's message is registered
  for:
  - what
- id: done
  call: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  fn: isTransferCompleted(bytes32)(bool)
  args:
  - '0x82d46caced2e87d7abbd26ecc498ceef2bcfbc117105a0972253c3cd6f4ee9b2'
  is: true
  says: the message of tx 0x80173fc7 is marked completed
  for:
  - notes
- id: nopause
  selector: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  fn: pause()
  absent: true
  says: the implementation has no pause()
  for:
  - what
- id: nopaused
  selector: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  fn: paused()
  absent: true
  says: nor a paused() flag
  for:
  - what
- id: sender
  code: '0xec436fa1773a1e99fdda6985f23666efa1eea21a'
  is: empty
  says: the sender of tx 0x80173fc7 is an account with no code
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  is: 160088056548
  says: the bridge holds users' bridged USDT
  for:
  - whose
- id: upgrade
  source: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  file: contracts/bridge/BridgeGovernance.sol
  lines:
  - 43
  - 53
  has: upgradeImplementation(address(uint160(uint256(implementation.newContract))));
  says: upgrade replaces the implementation
  for:
  - upgradeable
- id: upgrade-auth
  source: '0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab'
  file: contracts/bridge/BridgeGovernance.sol
  line: 57
  has: wormhole().parseAndVerifyVM(encodedVM);
  says: an upgrade needs a governance message the core verifies with guardian signatures
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-579a3bde, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate: Alephium token bridge completeTransfer 0x80173fc7 used 155,596 of 157,998
    (2,402 spare) for three cold guardian recoveries that EIP-8151 makes 9,300 dearer; the core passes all gas to
    ecrecover. Live: no pause, emitter registered, guardian set 0 current. No replay on record. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: core passes all gas to ecrecover for three guardians; step 6: live, no pause, emitter registered, guardian set 0 current"
  claims: "9e0401ddb2bae8075e2af9bcbfe7f247385ff01126660ceaad1aea32bddd6238"
related: []
---

## What happens

This token bridge pays out a transfer when its core contract accepts the message with three of four guardian signatures. It has no pause and redemptions run at the block. A real redemption used 155,596 of its 157,998 gas; each of its three signature checks costs up to 3,100 more under EIP-8151.

## Evidence

- [A real redemption](https://etherscan.io/tx/0x80173fc72a007c68437d5adb2a205fbee3f5b5e3374b501e80f2bed6fc41ada8) used 155,596 of its 157,998 gas limit, less room than EIP-8151 adds for three guardian signatures.
- [completeTransfer](https://etherscan.io/address/0x0f843945075df4ea9c8a21f0e0ccfd5eb073eeab#code) has the bridge's core verify the guardian signatures before it pays out.

## Reviewer notes

### Mechanism

completeTransfer (0xc6878519, Bridge.sol line 270) calls _completeTransfer, which passes the signed message to wormhole().parseAndVerifyVM (line 280) on the core 0x01e82b67, a plain external call that forwards the available gas. The core recovers each guardian signature with ecrecover and needs quorum(4) = 3 of guardian set 0, the current set. The bridge then checks the emitter (line 283), marks the message consumed (line 289) and pays the recipient (line 350, or a mint for wrapped tokens). Tx 0x80173fc7 called completeTransfer from the recipient's own account with a 157,998 gas limit, used 155,596 (2,402 left) and released 100 USDT; its message carries three guardian signatures (signature count byte 03 at offset 5 of the message). Under EIP-8151 each recovery costs up to 6,100 gas instead of 3,000, so this transaction's margin is below what three recoveries add. The bridge itself fixes no gas amount; the sender's limit decides. Upgrades go through upgrade (BridgeGovernance.sol lines 43-53), which needs a guardian-signed governance message.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant path: the implementation has neither pause() nor paused(); the emitter of chain 255 is registered at the block; the message of tx 0x80173fc7 still verifies as valid on the core at the block (guardian set 0 current) and its hash is marked completed, so redemptions are live.
- Ruled out: a gas amount fixed in this contract: the call to the core at Bridge.sol line 280 is a plain external call; nothing here sets a gas amount.
- Ruled out: the guardians' own migration notice: filed separately on the core (contract-01e82b67-rotate-signer-before-migrating); not folded in here.
- Ruled out: another signed step in tx 0x80173fc7: it is a direct completeTransfer call from an account with no code, with no other signature check than the guardians'.

### Questions

- No replay of tx 0x80173fc72a007c68437d5adb2a205fbee3f5b5e3374b501e80f2bed6fc41ada8 is in this row's dossier (the core's card names it as failing under EIP-8151 alone). Please add its today, eip8151 and eip8151_more_gas runs so the card can show it fails as sent and succeeds with more gas, and give the extra gas it used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
