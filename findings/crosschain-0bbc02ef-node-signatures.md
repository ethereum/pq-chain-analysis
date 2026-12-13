---
id: crosschain-0bbc02ef-node-signatures
format: 2
title: Crosschain bridge pays withdrawals on ten of twelve nodes' signatures
status: confirmed
severity: MEDIUM
justification: Forging ten node keys defeats the withdrawal check; the fix is an upgrade by the proxy admin.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636"
  name: "Crosschain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636#code
  proxy_of: "0xde9305c7489d9f05aa96931b3e9c7ac19aae246c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2a9da57ee6e79bb17b90d122f49785917d24dfd9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge through the proxy to check post-quantum node signatures.
evidence_level: source
checks:
- id: rec
  source: '0xde9305c7489d9f05aa96931b3e9c7ac19aae246c'
  file: Crosschain.sol
  line: 471
  has: address _nodeAddr = ecrecover(hash, _sig.v, _sig.r, _sig.s);
  says: verifySign recovers each signature with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: in-list
  source: '0xde9305c7489d9f05aa96931b3e9c7ac19aae246c'
  file: Crosschain.sol
  line: 473
  has: return (nodeAddrSta[_nodeAddr], _nodeAddr);
  says: only addresses on the stored node list count as valid signers
  for:
  - what
  - evidence-1
- id: thr
  source: '0xde9305c7489d9f05aa96931b3e9c7ac19aae246c'
  file: Crosschain.sol
  line: 398
  has: counter > _signNum,
  says: the withdrawal needs more than signNum valid node signatures
  for:
  - what
  - justification
- id: signnum
  call: '0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636'
  fn: signNum()(uint256)
  is: 9
  says: signNum is 9, so ten signatures are needed
  for:
  - what
  - evidence-2
  - justification
- id: nodenum
  call: '0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636'
  fn: nodeNum()(uint256)
  is: 12
  says: the bridge keeps twelve node addresses
  for:
  - what
- id: unpaused
  call: '0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636'
  fn: pause()(bool)
  is: false
  says: the bridge is live, not paused
  for:
  - notes
- id: trader
  call: '0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636'
  fn: trader()(address)
  is: '0xf58611732387b01fcb4c1fac1914d66c1efdeef3'
  says: only this trader address may call bridgeToken
  for:
  - what
- id: pay
  source: '0xde9305c7489d9f05aa96931b3e9c7ac19aae246c'
  file: Crosschain.sol
  line: 402
  has: _transferToken(addrs, uints, strs);
  says: enough signatures pay the withdrawal out to the named recipient
  for:
  - what
  - evidence-2
- id: stake
  source: '0xde9305c7489d9f05aa96931b3e9c7ac19aae246c'
  file: Crosschain.sol
  line: 349
  has: require(token.transferFrom(_sender,address(this),_amount), "Token transfer failed");
  says: stakes pull the user's own tokens into the bridge
  for:
  - whose
- id: impl-slot
  storage: '0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000de9305c7489d9f05aa96931b3e9c7ac19aae246c'
  says: the proxy's implementation slot holds the code, so the proxy admin can upgrade it
  for:
  - action
  - justification
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: bridgeToken needs more than signNum 9 of 12 unique node ecrecover signatures, plus the trader caller; proxy admin can upgrade"
  claims: "1ca75ef2cb4854bcf2c23b44e1e8f1271a632b821227c1a3bb3fc6a4123c2e0a"
related: []
---

## What happens

The live bridge takes deposits in. bridgeToken, callable only by the trader, pays a withdrawal to any address when more than nine of the twelve node ECDSA signatures verify. Forging the node keys defeats the signature check; the trader gate is one more key the same attack can forge.

## Evidence

- [verifySign](https://etherscan.io/address/0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636#code) recovers each signature with ecrecover and accepts it only from an address on the stored node list.
- [bridgeToken](https://etherscan.io/address/0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636#code) pays out once more than nine nodes signed, transferring or minting to the recipient.
- The bridge sits behind a [TransparentUpgradeableProxy](https://etherscan.io/address/0xde9305c7489d9f05aa96931b3e9c7ac19aae246c#code) whose implementation slot holds the code.

## Reviewer notes

### Mechanism

stakeToken (Crosschain.sol 339-361) pulls the user's tokens or ETH into the bridge and records the stake. bridgeToken (363-403) requires msg.sender == trader (376), is bound by a daily per-token extraction limit (383, 476-485) and needs counter > _signNum valid node signatures (397-400); each is recovered with ecrecover (471) and counts only when nodeAddrSta[signer] is true (473). _transferToken (449-464) then pays ETH, transfers the token or mints it to addrs[0]. At block 26,600,000 the bridge is live (pause false), keeps 12 nodes and needs more than signNum, nine, signatures. The code sits behind a TransparentUpgradeableProxy (implementation slot 0xde9305c7, admin 0x2a9da57e). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the proxy admin.

### Checks

- eth_getCode at block 26,600,000: 960 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xde9305c7489d9f05aa96931b3e9c7ac19aae246c
- EIP-1967 admin slot at block 26,600,000: 0x2a9da57ee6e79bb17b90d122f49785917d24dfd9
- Sourcify/Blockscout for 0x0bbc02ef7ce79a820b7edda8d5d409ae7615e636: verified, name CrossChainProxy
- Sourcify/Blockscout for 0xde9305c7489d9f05aa96931b3e9c7ac19aae246c: verified, name Crosschain
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- pause() false and value $0 at block 26,600,000; the deposits stakes pull in are the exposure.
- addNodeAddr and updateTrader install other ECDSA keys; they do not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
