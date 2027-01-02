---
id: bridgeabletokenupgradeable-6dff69eb-dvn-mint
format: 2
title: "syzUSD's LayerZero route is shut, though forged signatures would satisfy it"
status: candidate
severity: LOW
justification: "No sender is on file, so every message fails; only its owner, a two-day timelock, can set one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  name: "BridgeableTokenUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12#code
  proxy_of: "0x692d91e94b55ec1360f20970010538263ce29b58"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xab08de77a15ae9dc675eeeb89b3bd558069341a9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Never set a LayerZero sender on this token again; CCIP's pool 0xd915adf1 bridges it instead."
evidence_level: onchain
checks:
- id: "mint"
  source: "0x692d91e94b55ec1360f20970010538263ce29b58"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered message mints the amount it states"
  for: [what]
- id: "no-peer"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  fn: "peers(uint32)(bytes32)"
  args: [30383]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no sender is on file for Plasma"
  for: [what, evidence-1, justification, notes]
- id: "no-peer-rule"
  source: "0x692d91e94b55ec1360f20970010538263ce29b58"
  file: "@layerzerolabs/oapp-evm-upgradeable/contracts/oapp/OAppCoreUpgradeable.sol"
  line: 90
  has: "if (peer == bytes32(0)) revert NoPeer(_eid);"
  says: "a chain with no sender on file is refused"
  for: [notes]
- id: "refused"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076af0000000000000000000000000cddd7515586550f16dec1732e0386109e1859e80000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000beef00000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0xf6ff4fb700000000000000000000000000000000000000000000000000000000000076af"
  says: "a message from Plasma that the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "peer-removed"
  logs: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 25443298
  to: 25443298
  count: 1
  says: "the owner removed the sender for Plasma at this block"
  for: [evidence-1, notes]
- id: "set-peer"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076af0000000000000000000000000cddd7515586550f16dec1732e0386109e1859e8"
  from: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  is: "0x"
  says: "its owner can set the sender again"
  for: [justification, action, notes]
- id: "set-peer-stranger"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076af0000000000000000000000000cddd7515586550f16dec1732e0386109e1859e8"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "owner"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  fn: "owner()(address)"
  is: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  says: "its owner"
  for: [justification, notes]
- id: "owner-delay"
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock: what it does waits at least two days"
  for: [justification, notes]
- id: "replacement"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xcf57ee5501991b8c96022f009819e5b0693f89523b7dab90cf9650d084fd0a11", "0xd915adf1b64854dd312550f6831afa151e7b2590"]
  is: true
  says: "the CCIP pool holds the role that mints the token"
  for: [what, evidence-3, action, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006dff69eb720986e98bb3e8b26cb9e02ec1a35d1200000000000000000000000000000000000000000000000000000000000076af"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plasma would count once three verifiers confirm it"
  for: [what, evidence-2]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This token minted syzUSD on LayerZero messages from Plasma. A message counts once three verifiers sign it with ECDSA keys, which a quantum attacker can forge. Its owner removed Plasma's sender, so every message fails until a sender is set again. CCIP's pool now mints syzUSD.

## Evidence

- [The token](https://etherscan.io/address/0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12#readContract) has no sender on file for Plasma, so a delivered message is refused; its owner removed it [here](https://etherscan.io/tx/0x5b043443ff6a39c0ccf0483a490ba7c72c3edb65e29302d72d82327ceb7ee7f5).
- A message from Plasma would need three verifiers, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, each counting ECDSA signatures.
- [CCIP's pool](https://etherscan.io/address/0xd915adf1b64854dd312550f6831afa151e7b2590#readContract) may mint syzUSD, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The token refuses a chain with no sender on file (NoPeer) before it mints at OFTUpgradeable.sol line 94. The sender for Plasma was set at block 24,054,280, removed at block 24,910,248, set again at block 24,925,304, removed at block 25,443,298; none is on file now. Its owner, the TimelockController 0xd2160ad3, whose changes wait at least two days, can set it again with setPeer, and the route would then be open to a message whose verifiers are forged.

Rating: LOW by the closed-path rule (#5908): the path is shut, one known operator can reopen it, and CCIP's pool (0xd915adf1, card burnminttokenpool-d915adf1-ccip-commit-signers) serves the token.

### Checks

- eth_getCode at block 26,740,000: 2,304 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x692d91e94b55ec1360f20970010538263ce29b58
- EIP-1967 admin slot at block 26,740,000: 0xab08de77a15ae9dc675eeeb89b3bd558069341a9
- Sourcify for 0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify for 0x692d91e94b55ec1360f20970010538263ce29b58: verified, name BridgeableTokenUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Forging it needs four keys across the three verifiers of the route from Plasma, once a sender is set.
- Not read: the token on Plasma.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: no sender is on file, and its owner can set one (#5908).
