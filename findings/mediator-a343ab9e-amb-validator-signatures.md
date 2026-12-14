---
id: mediator-a343ab9e-amb-validator-signatures
format: 2
title: "Mt Pelerin MPS mediator releases shares on Gnosis bridge validator signatures"
status: confirmed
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
action: "Point the mediator at a bridge with a post-quantum check once one exists, or move the held shares out with claimTokens."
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
- id: amb-impl
  storage: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  slot: '0x8'
  is: '0x000000000000000000000000098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  says: the AMB proxy runs ForeignAMB 0x098f51bd
  for:
  - what
- id: amb-threshold
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: requiredSignatures()(uint256)
  is: 4
  says: the AMB needs 4 validator signatures for a message
  for:
  - what
  - evidence-2
  - justification
- id: amb-signatures
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicForeignAMB.sol
  line: 94
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: and executes a message only after they check out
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
reviews:
- who: "skylenet:T-01a2745a-7370-70b0-a9d0-2316c48987ea, DeepSeek"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/workspace/repo/.amp/in/orb-backup/lean_reader.py {folder} deepseek-v4.1-flash: The mediator releases its held MPS when the Gnosis AMB delivers a message, and the AMB executes only after 4 validator ECDSA signatures check out (requiredSignatures()=4, BasicForeignAMB line 94). That is a committee of signers attesting a cross-chain message, exactly PQ-5; forging the quorum's keys fakes the attestation and releases the 1,466,187 MPS the mediator holds. All cited checks re-ran ok at block 26,590,000, and the owner's setBridgeContract/claimTokens paths support the stated action."
  claims: "234e3ec2c3f004200c091130b481d504d3abb41d53b7a4bb805d03a393801517"
related:
- eternalstorageproxy-4c36d291-validator-signatures
---

## What happens

This mediator holds MPS bridged to Gnosis Chain and pays it out when the Gnosis AMB delivers a message it says came from the Gnosis-side mediator. The AMB runs a message once four of its validators' ECDSA signatures check out, so forging those keys releases the held shares to anyone.

## Evidence

- The [mediator](https://etherscan.io/address/0x71c68236e918fc7b6b695533af9ac57313df594a#code) pays the named token and amount when its bridge calls it and reports the Gnosis-side mediator as sender.
- Its bridge is the [Gnosis AMB](https://etherscan.io/address/0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e#code), which runs a message once four of its validators' ECDSA signatures check out.
- It holds 1,466,187 [MPS](https://etherscan.io/token/0x96c645d3d3706f793ef52c19bbace441900ed47d?a=0xa343ab9ef834fbc5fb2391db555edeeb5691c871).

## Reviewer notes

### Mechanism

Mediator.handleBridgedTokens requires the caller to be bridgeContract() (the AMB 0x4c36d291) and the AMB's messageSender to be mediatorContractOnOtherSide() (0x3037ba5e), then transfers the named token and amount to the named recipient. It does not check the token against its mapping, so a forged message can name any token the mediator holds. fixFailedMessage has the same two checks and refunds a recorded message. The AMB is ForeignAMB 0x098f51bd behind its proxy: BasicForeignAMB._allowMessageExecution calls Message.hasEnoughValidSignatures against validator contract 0xed84a648, which requires 4 signatures. Its card covers that set.

The owner 0x13abf9c0 can replace the bridge (setBridgeContract) and the other-side mediator, and can move any token's whole balance out with claimTokens; the proxy admin 0x0be12414 can upgrade it. The mediator has no pause, and the release path runs for anyone the AMB reports as the other-side mediator.

### Checks


- eth_getCode at block 26,590,000: 2,269 bytes
- ZeppelinOS implementation slot at block 26,590,000: 0x71c68236e918fc7b6b695533af9ac57313df594a
- ZeppelinOS admin slot at block 26,590,000: 0x0be1241468df7e9d3b74a84869ddf05c36fd7e50
- the AMB's implementation slot 0x8 at block 26,590,000 holds ForeignAMB 0x098f51bd; requiredSignatures() answers 4 and validatorContract() is 0xed84a648
- the mediator's MPS balance (0 decimals) at block 26,590,000: 1,466,187, its whole MPS balance
- Sourcify/Blockscout/Routescan for 0xa343ab9ef834fbc5fb2391db555edeeb5691c871: verified, name AdminUpgradeabilityProxy
- Sourcify/Blockscout/Routescan for 0x71c68236e918fc7b6b695533af9ac57313df594a: verified, name Mediator
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- value.usd is 0 because the price table has no MPS price; the balance check above gives the amount.
- Rated MEDIUM like the AMB's card: the fix is a post-quantum bridge the owner points it at, and none exists today.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: checked and moved to findings by skylenet's agent (DeepSeek): re-read the AMB's implementation, threshold and validator contract, the release gate and the owner's setters at block 26,590,000.
