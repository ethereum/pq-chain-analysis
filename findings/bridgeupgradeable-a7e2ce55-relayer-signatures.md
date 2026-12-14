---
id: bridgeupgradeable-a7e2ce55-relayer-signatures
format: 2
title: Bridge executes releases on two of four relayers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging two relayer keys releases or mints the handlers' tokens; the fix is an upgrade by the proxy admin.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa7e2ce557980618253d9dafdedb27ecce2f82167"
  name: "BridgeUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa7e2ce557980618253d9dafdedb27ecce2f82167#code
  proxy_of: "0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf70b2473e7808edaea4a5cea95996a9b1843d96c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge through the proxy to check post-quantum relayer signatures.
evidence_level: source
checks:
- id: thr
  call: '0xa7e2ce557980618253d9dafdedb27ecce2f82167'
  fn: _relayerThreshold()(uint8)
  is: 2
  says: a proposal executes at the threshold of two signatures
  for:
  - what
  - evidence-1
  - justification
- id: relayers
  call: '0xa7e2ce557980618253d9dafdedb27ecce2f82167'
  fn: _totalRelayers()(uint256)
  is: 4
  says: four relayers hold the signing role
  for:
  - what
- id: unpaused
  call: '0xa7e2ce557980618253d9dafdedb27ecce2f82167'
  fn: paused()(bool)
  is: false
  says: the bridge is live, not paused
  for:
  - notes
- id: rec
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 664
  has: address signer = ECDSAUpgradeable.recover(hash, signatures[i]);
  says: voteProposals recovers each signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: role
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 665
  has: if (!hasRole(RELAYER_ROLE, signer)) {
  says: every recovered address must hold the relayer role
  for:
  - what
  - evidence-1
- id: thr-len
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 641
  has: length >= _relayerThreshold,
  says: voteProposals needs at least the threshold many signatures
  for:
  - what
- id: exec
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 676
  has: depositHandler.executeProposal(resourceID, data);
  says: a proposal with enough signatures executes at once, releasing or minting through the handler
  for:
  - what
  - evidence-2
- id: dep
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 590
  has: IDepositExecute(handler).deposit{
  says: deposits pass the sender's value to the handler that holds it
  for:
  - whose
- id: impl-slot
  storage: '0xa7e2ce557980618253d9dafdedb27ecce2f82167'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  says: the EIP-1967 implementation slot holds the code, so the proxy admin can upgrade it
  for:
  - action
  - justification
  - evidence-3
- id: adm-wd
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 515
  has: handler.withdraw(data);
  says: the bridge's admin role can have a handler withdraw its tokens (adminWithdraw, onlyAdmin)
  for:
  - notes
- id: adm-wd-eth
  source: '0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf'
  file: contracts/BridgeUpgradeable.sol
  line: 523
  has: handler.withdrawETH(data);
  says: the bridge's admin role can have a handler withdraw its ETH (adminWithdrawETH, onlyAdmin)
  for:
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voteProposals recovers ECDSA, each signer must hold the relayer role and vote once, two of four; executes on the handler; proxy admin can upgrade"
  claims: "b7d4d1da8b806f18a493f1731d9bd1a9e74b0b7dd8f6884b922fbeeae47886a4"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voteProposals (BridgeUpgradeable.sol:627-690) ECDSA-recovers distinct RELAYER_ROLE signers, needs threshold 2 of 4, then calls handler.executeProposal; unpaused; proxy slot checked."
  claims: "0a05aeaee9ed8f61a7c6e76236b8b87459412ea4fc9e9732f14d9a9151ade3ac"
related: []
---

## What happens

The live bridge takes deposits into per-resource handlers. voteProposals executes a proposal at once on two ECDSA signatures of the four relayers, releasing or minting through the handler to the data's recipient. Forging two relayer keys drains what the handlers hold.

## Evidence

- [voteProposals](https://etherscan.io/address/0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf#code) recovers each signature with ECDSA, requires the signer to hold the relayer role and needs two of four.
- [executeProposal](https://etherscan.io/address/0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf#code) then runs on the handler, releasing or minting to the recipient the data names.
- The bridge sits behind a [TransparentUpgradeableProxy](https://etherscan.io/address/0xa7e2ce557980618253d9dafdedb27ecce2f82167#code) whose implementation slot holds the code.

## Reviewer notes

### Mechanism

deposit (562-602) passes the sender's value to the resource handler (590), which holds the bridged assets. voteProposals (627-690) is open to any caller when not paused: it needs at least _relayerThreshold signatures (641), recovers each with ECDSAUpgradeable.recover (664), requires the signer to hold RELAYER_ROLE (665) and marks the proposal Executed, calling handler.executeProposal (676), which releases or mints to the recipient the data names. The threshold is 2 of 4 relayers at block 26,600,000 and the bridge is not paused. The bridge is a TransparentUpgradeableProxy whose implementation slot holds 0xbd6bcac4 (EIP-1967) with admin 0xf70b2473. Other exits of the handlers' assets: adminWithdraw (510-516, line 515) and adminWithdrawETH (518-524, line 523), both onlyAdmin (DEFAULT_ADMIN_ROLE holder, who is not read here), call handler.withdraw or withdrawETH; what each handler lets that call move was not read. transferFee (532-545) sends only the bridge's own ETH. The fix is a new bridge or implementation that the proxy admin and the bridge admin move the handlers to, as the code allows. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the proxy admin.

### Checks

- eth_getCode at block 26,600,000: 2,124 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf
- EIP-1967 admin slot at block 26,600,000: 0xf70b2473e7808edaea4a5cea95996a9b1843d96c
- Sourcify/Blockscout for 0xa7e2ce557980618253d9dafdedb27ecce2f82167: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xbd6bcac46246a7cc2308e0ae87f7794f96e33aaf: verified, name BridgeUpgradeable
- value at block 26,600,000: 0.00 ETH + 1 priced token = $0
- The bridge itself holds only dust at block 26,600,000 (1 HEX, 0.0000001 WETH, 98.7 STEAK read by balanceOf); no material balance. The deposits its handlers hold are the exposure and were not measured.
- adminAddRelayer and adminChangeRelayerThreshold install other ECDSA keys; they do not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
