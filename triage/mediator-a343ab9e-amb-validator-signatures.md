---
id: mediator-a343ab9e-amb-validator-signatures
format: 2
title: "Mt Pelerin MPS mediator releases shares on Gnosis bridge validator signatures"
status: candidate
severity: MEDIUM
justification: "Forging four AMB validator keys releases its held MPS; the owner can point it at another bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa343ab9ef834fbc5fb2391db555edeeb5691c871"
  name: "Mediator"
  project: "mt-pelerin"
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa343ab9ef834fbc5fb2391db555edeeb5691c871#code
  proxy_of: "0x71c68236e918fc7b6b695533af9ac57313df594a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0be1241468df7e9d3b74a84869ddf05c36fd7e50"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the mediator at a bridge with a post-quantum check once one exists, or pause bridging and move the shares."
evidence_level: source
checks:
- id: project
  source: '0x71c68236e918fc7b6b695533af9ac57313df594a'
  file: contracts/tokenbridge/Mediator.sol
  line: 2
  has: Copyright (c) 2019 Mt Pelerin Group Ltd
  says: the verified source names Mt Pelerin Group Ltd
  for:
  - project
- id: handle-caller
  source: '0x71c68236e918fc7b6b695533af9ac57313df594a'
  file: contracts/tokenbridge/Mediator.sol
  line: 88
  has: require(_msgSender() == address(bridgeContract()), 'AM05');
  says: handleBridgedTokens runs only when the bridge calls it
  for:
  - what
  - evidence-1
- id: handle-sender
  source: '0x71c68236e918fc7b6b695533af9ac57313df594a'
  file: contracts/tokenbridge/Mediator.sol
  line: 89
  has: require(bridgeContract().messageSender() == mediatorContractOnOtherSide(), 'AM06');
  says: and trusts the bridge's report that the Gnosis-side mediator sent it
  for:
  - what
  - evidence-1
- id: handle-pay
  source: '0x71c68236e918fc7b6b695533af9ac57313df594a'
  file: contracts/tokenbridge/Mediator.sol
  line: 96
  has: token.transfer(_recipient, _value);
  says: it then sends the named token and amount from its balance to the named recipient
  for:
  - what
  - evidence-1
- id: bridge
  call: '0xa343ab9ef834fbc5fb2391db555edeeb5691c871'
  fn: bridgeContract()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: its bridge is the Gnosis AMB 0x4c36d291
  for:
  - what
  - evidence-2
- id: other-side
  call: '0xa343ab9ef834fbc5fb2391db555edeeb5691c871'
  fn: mediatorContractOnOtherSide()(address)
  is: '0x3037ba5e63ce968c1278452b7ae13b793fd4eea9'
  says: the sender it expects is the Gnosis-side mediator 0x3037ba5e
  for:
  - notes
- id: mps
  call: '0x96c645d3d3706f793ef52c19bbace441900ed47d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa343ab9ef834fbc5fb2391db555edeeb5691c871'
  is: 1466187
  says: it holds 1,466,187 MPS, a token the price table lacks
  for:
  - what
  - evidence-3
- id: owner
  call: '0xa343ab9ef834fbc5fb2391db555edeeb5691c871'
  fn: owner()(address)
  is: '0x13abf9c02c150d7d4bfc65939b4fab216babdfb7'
  says: its owner is 0x13abf9c0
  for:
  - action
  - justification
  - notes
- id: set-bridge
  source: '0x71c68236e918fc7b6b695533af9ac57313df594a'
  file: contracts/tokenbridge/abstract/AMBMediator.sol
  line: 55
  has: function setBridgeContract(address newBridgeContract) external onlyOwner {
  says: the owner can replace the bridge it trusts
  for:
  - action
  - justification
- id: claim
  source: '0x71c68236e918fc7b6b695533af9ac57313df594a'
  file: contracts/tokenbridge/Mediator.sol
  line: 99
  has: function claimTokens(address _tokenAddress, address _to) public onlyOwner validAddress(_to) {
  says: the owner can also move any token's whole balance out
  for:
  - action
  - notes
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

This mediator holds MPS bridged to Gnosis Chain and pays it out when the Gnosis AMB delivers a message it says came from the Gnosis-side mediator. The AMB accepts a message on its validators' ECDSA signatures, so forging those keys releases the held shares to anyone.

## Evidence

- The [mediator](https://etherscan.io/address/0x71c68236e918fc7b6b695533af9ac57313df594a#code) pays the named token and amount when its bridge calls it and reports the Gnosis-side mediator as sender.
- Its bridge is the [Gnosis AMB](https://etherscan.io/address/0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e#code), which runs a message once its validators' ECDSA signatures check out.
- It holds 1,466,187 [MPS](https://etherscan.io/token/0x96c645d3d3706f793ef52c19bbace441900ed47d?a=0xa343ab9ef834fbc5fb2391db555edeeb5691c871).

## Reviewer notes

### Mechanism

Mediator.handleBridgedTokens requires the caller to be bridgeContract() (the AMB 0x4c36d291) and the AMB's messageSender to be mediatorContractOnOtherSide() (0x3037ba5e), then transfers the named token and amount to the named recipient. It does not check the token against its mapping, so a forged message can name any token the mediator holds. fixFailedMessage has the same two checks and refunds a recorded message. The AMB's card covers its validator set.

The owner 0x13abf9c0 can replace the bridge (setBridgeContract) and the other-side mediator, and can move any token's whole balance out with claimTokens; the proxy admin 0x0be12414 can upgrade it.

### Checks


- eth_getCode at block 26,590,000: 2,269 bytes
- ZeppelinOS implementation slot at block 26,590,000: 0x71c68236e918fc7b6b695533af9ac57313df594a
- ZeppelinOS admin slot at block 26,590,000: 0x0be1241468df7e9d3b74a84869ddf05c36fd7e50
- Sourcify/Blockscout/Routescan for 0xa343ab9ef834fbc5fb2391db555edeeb5691c871: verified, name AdminUpgradeabilityProxy
- Sourcify/Blockscout/Routescan for 0x71c68236e918fc7b6b695533af9ac57313df594a: verified, name Mediator
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- value.usd is 0 because the price table has no MPS price; the balance check above gives the amount.
- Rated MEDIUM like the AMB's card: the fix is an owner setting once a post-quantum bridge exists.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
