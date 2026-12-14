---
id: eternalstorageproxy-e964a361-amb-validator-signatures
format: 2
title: "SWASH token mediator releases held SWASH on Gnosis bridge validator signatures"
status: candidate
severity: MEDIUM
justification: "Forging four AMB validator keys releases its SWASH within daily limits; the owner can change the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe964a36142bbe39751d0b4d6140fc0b8c48e68be"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe964a36142bbe39751d0b4d6140fc0b8c48e68be#code
  proxy_of: "0x87533daedc6b163b229e2493823d7e78c76be495"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x053bb8c306a3ce7ab9a1264ba63e38728862a80c"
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
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: implementation()(address)
  is: '0x87533daedc6b163b229e2493823d7e78c76be495'
  says: the proxy runs ForeignAMBErc677ToErc677 0x87533dae
  for:
  - proxy_of
- id: upgrade
  source: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can point the proxy at new code
  for:
  - upgradeable
  - action
- id: upowner
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: upgradeabilityOwner()(address)
  is: '0x053bb8c306a3ce7ab9a1264ba63e38728862a80c'
  says: the upgradeability owner is 0x053bb8c3, also the mediator's owner
  for:
  - admin
  - upgradeable
  - notes
- id: only-mediator-caller
  source: '0x87533daedc6b163b229e2493823d7e78c76be495'
  file: ForeignAMBErc677ToErc677.sol
  line: 875
  has: require(msg.sender == address(bridgeContract()));
  says: handleBridgedTokens runs only when the bridge calls it
  for:
  - what
  - evidence-1
- id: only-mediator-sender
  source: '0x87533daedc6b163b229e2493823d7e78c76be495'
  file: ForeignAMBErc677ToErc677.sol
  line: 876
  has: require(messageSender() == mediatorContractOnOtherSide());
  says: and trusts the bridge's report that the Gnosis-side mediator sent it
  for:
  - what
  - evidence-1
- id: handle
  source: '0x87533daedc6b163b229e2493823d7e78c76be495'
  file: ForeignAMBErc677ToErc677.sol
  line: 1085
  has: function handleBridgedTokens(address _recipient, uint256 _value) external onlyMediator {
  says: handleBridgedTokens takes the recipient and amount from the message
  for:
  - what
  - evidence-1
- id: pay
  source: '0x87533daedc6b163b229e2493823d7e78c76be495'
  file: ForeignAMBErc677ToErc677.sol
  line: 1343
  has: erc677token().safeTransfer(_recipient, value);
  says: within the execution limits it sends that much SWASH to the recipient
  for:
  - what
  - evidence-1
- id: bridge
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: bridgeContract()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: its bridge is the Gnosis AMB 0x4c36d291
  for:
  - what
  - evidence-2
- id: other-side
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: mediatorContractOnOtherSide()(address)
  is: '0x68a64df7458a8eb2677991e657508fe00205332d'
  says: the sender it expects is the Gnosis-side mediator 0x68a64df7
  for:
  - notes
- id: token
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: erc677token()(address)
  is: '0xa130e3a33a4d84b04c3918c4e5762223ae252f80'
  says: the token it releases is 0xa130e3a3
  for:
  - what
  - evidence-3
- id: held
  call: '0xa130e3a33a4d84b04c3918c4e5762223ae252f80'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  is: 38473522174667543580668411
  says: it holds about 38.47 million of that token, which the price table lacks
  for:
  - what
  - evidence-3
- id: daily
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: executionDailyLimit()(uint256)
  is: 15000000000000000000000000
  says: at most 15 million are released per day
  for:
  - what
  - notes
- id: per-tx
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: executionMaxPerTx()(uint256)
  is: 750000000000000000000000
  says: and at most 750,000 per message
  for:
  - notes
- id: owner
  call: '0xe964a36142bbe39751d0b4d6140fc0b8c48e68be'
  fn: owner()(address)
  is: '0x053bb8c306a3ce7ab9a1264ba63e38728862a80c'
  says: its owner is 0x053bb8c3
  for:
  - action
  - justification
- id: set-bridge
  source: '0x87533daedc6b163b229e2493823d7e78c76be495'
  file: ForeignAMBErc677ToErc677.sol
  line: 884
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

This mediator holds the SWASH token 0xa130e3a3 bridged to Gnosis Chain and pays it out when the Gnosis AMB delivers a message it says came from the Gnosis-side mediator. Forging the AMB validators' ECDSA keys releases its 38.47 million tokens, up to 15 million a day.

## Evidence

- The [mediator](https://etherscan.io/address/0x87533daedc6b163b229e2493823d7e78c76be495#code) pays the recipient and amount a message names when its bridge calls it and reports the Gnosis-side mediator as sender.
- Its bridge is the [Gnosis AMB](https://etherscan.io/address/0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e#code), which runs a message once its validators' ECDSA signatures check out.
- It holds about 38.47 million [SWASH](https://etherscan.io/token/0xa130e3a33a4d84b04c3918c4e5762223ae252f80?a=0xe964a36142bbe39751d0b4d6140fc0b8c48e68be).

## Reviewer notes

### Mechanism

ForeignAMBErc677ToErc677.handleBridgedTokens is onlyMediator: the caller must be bridgeContract() (the AMB 0x4c36d291) and the AMB's messageSender must be mediatorContractOnOtherSide() (0x68a64df7). Within executionMaxPerTx (750,000) and executionDailyLimit (15 million), it lowers mediatorBalance and sends the amount to the recipient; above them it records the transfer for the owner to release later. fixFailedMessage has the same gate. The AMB's card covers its validator set.

The owner 0x053bb8c3, also the proxy's upgradeability owner, can replace the bridge (setBridgeContract), change the limits, and upgrade the proxy. contract.project stays empty: the verified source does not name a team.

### Checks


- eth_getCode at block 26,590,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x053bb8c306a3ce7ab9a1264ba63e38728862a80c
- Sourcify/Blockscout/Routescan for 0xe964a36142bbe39751d0b4d6140fc0b8c48e68be: verified, name EternalStorageProxy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- value.usd is 0 because the price table has no price for this token; the balance check above gives the amount.
- Rated MEDIUM like the AMB's card: the fix is an owner setting once a post-quantum bridge exists.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
