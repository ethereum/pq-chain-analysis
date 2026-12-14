---
id: eternalstorageproxy-29e572d4-amb-validator-signatures
format: 2
title: "DATA token mediator releases held DATA on Gnosis bridge validator signatures"
status: candidate
severity: MEDIUM
justification: "Forging four AMB validator keys releases its DATA within daily limits; the owner can change the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59#code
  proxy_of: "0x1b55587beea0b5bc96bb2ada56bd692870522e9f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42355e7dc0a872c465be9de4acaaacb5709ce813"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the mediator at a bridge with a post-quantum check once one exists, or lower its execution limits to zero."
evidence_level: source
checks:
- id: impl-call
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: implementation()(address)
  is: '0x1b55587beea0b5bc96bb2ada56bd692870522e9f'
  says: the proxy runs ForeignAMBErc677ToErc677 0x1b55587b
  for:
  - proxy_of
- id: upgrade
  source: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can point the proxy at new code
  for:
  - upgradeable
  - action
- id: upowner
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: upgradeabilityOwner()(address)
  is: '0x42355e7dc0a872c465be9de4acaaacb5709ce813'
  says: the upgradeability owner is 0x42355e7d, also the mediator's owner
  for:
  - admin
  - upgradeable
  - notes
- id: only-mediator-caller
  source: '0x1b55587beea0b5bc96bb2ada56bd692870522e9f'
  file: ForeignAMBErc677ToErc677.sol
  line: 874
  has: require(msg.sender == address(bridgeContract()));
  says: handleBridgedTokens runs only when the bridge calls it
  for:
  - what
  - evidence-1
- id: only-mediator-sender
  source: '0x1b55587beea0b5bc96bb2ada56bd692870522e9f'
  file: ForeignAMBErc677ToErc677.sol
  line: 875
  has: require(messageSender() == mediatorContractOnOtherSide());
  says: and trusts the bridge's report that the Gnosis-side mediator sent it
  for:
  - what
  - evidence-1
- id: handle
  source: '0x1b55587beea0b5bc96bb2ada56bd692870522e9f'
  file: ForeignAMBErc677ToErc677.sol
  line: 1084
  has: function handleBridgedTokens(address _recipient, uint256 _value) external onlyMediator {
  says: handleBridgedTokens takes the recipient and amount from the message
  for:
  - what
  - evidence-1
- id: pay
  source: '0x1b55587beea0b5bc96bb2ada56bd692870522e9f'
  file: ForeignAMBErc677ToErc677.sol
  line: 1342
  has: erc677token().safeTransfer(_recipient, value);
  says: within the execution limits it sends that much DATA to the recipient
  for:
  - what
  - evidence-1
- id: bridge
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: bridgeContract()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: its bridge is the Gnosis AMB 0x4c36d291
  for:
  - what
  - evidence-2
- id: other-side
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: mediatorContractOnOtherSide()(address)
  is: '0x53f3f44c434494da73ec44a6e8a8d091332bc2ce'
  says: the sender it expects is the Gnosis-side mediator 0x53f3f44c
  for:
  - notes
- id: token
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: erc677token()(address)
  is: '0x8f693ca8d21b157107184d29d398a8d082b38b76'
  says: the token it releases is 0x8f693ca8
  for:
  - what
  - evidence-3
- id: held
  call: '0x8f693ca8d21b157107184d29d398a8d082b38b76'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  is: 3653398290639034872857232
  says: it holds about 3.65 million of that token, which the price table lacks
  for:
  - what
  - evidence-3
- id: daily
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: executionDailyLimit()(uint256)
  is: 15000000000000000000000000
  says: at most 15 million are released per day
  for:
  - what
  - notes
- id: per-tx
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: executionMaxPerTx()(uint256)
  is: 1500000000000000000000000
  says: and at most 1.5 million per message
  for:
  - notes
- id: owner
  call: '0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59'
  fn: owner()(address)
  is: '0x42355e7dc0a872c465be9de4acaaacb5709ce813'
  says: its owner is 0x42355e7d
  for:
  - action
  - justification
- id: set-bridge
  source: '0x1b55587beea0b5bc96bb2ada56bd692870522e9f'
  file: ForeignAMBErc677ToErc677.sol
  line: 883
  has: function setBridgeContract(address _bridgeContract) external onlyOwner {
  says: the owner can replace the bridge it trusts
  for:
  - action
  - justification
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eternalstorageproxy-4c36d291-validator-signatures
---

## What happens

This mediator holds the DATA token 0x8f693ca8 bridged to Gnosis Chain and pays it out when the Gnosis AMB delivers a message it says came from the Gnosis-side mediator. Forging the AMB validators' ECDSA keys releases its 3.65 million tokens, up to 15 million a day.

## Evidence

- The [mediator](https://etherscan.io/address/0x1b55587beea0b5bc96bb2ada56bd692870522e9f#code) pays the recipient and amount a message names when its bridge calls it and reports the Gnosis-side mediator as sender.
- Its bridge is the [Gnosis AMB](https://etherscan.io/address/0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e#code), which runs a message once its validators' ECDSA signatures check out.
- It holds about 3.65 million [DATA](https://etherscan.io/token/0x8f693ca8d21b157107184d29d398a8d082b38b76?a=0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59).

## Reviewer notes

### Mechanism

ForeignAMBErc677ToErc677.handleBridgedTokens is onlyMediator: the caller must be bridgeContract() (the AMB 0x4c36d291) and the AMB's messageSender must be mediatorContractOnOtherSide() (0x53f3f44c). Within executionMaxPerTx (1.5 million) and executionDailyLimit (15 million), it lowers mediatorBalance and sends the amount to the recipient; above them it records the transfer for the owner to release later. fixFailedMessage has the same gate. The AMB's card covers its validator set.

The owner 0x42355e7d, also the proxy's upgradeability owner, can replace the bridge (setBridgeContract), change the limits, and upgrade the proxy. contract.project stays empty: the verified source does not name a team.

### Checks


- eth_getCode at block 26,590,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x42355e7dc0a872c465be9de4acaaacb5709ce813
- Sourcify/Blockscout/Routescan for 0x29e572d45cc33d5a68dcc8f92bfc7ded0017bc59: verified, name EternalStorageProxy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- value.usd is 0 because the price table has no price for this token; the balance check above gives the amount.
- Rated MEDIUM like the AMB's card: the fix is an owner setting once a post-quantum bridge exists.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
