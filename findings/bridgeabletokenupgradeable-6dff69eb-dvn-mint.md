---
id: bridgeabletokenupgradeable-6dff69eb-dvn-mint
format: 2
title: "syzUSD's LayerZero route is shut, though forged signatures would satisfy it"
status: confirmed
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
  project: yuzu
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
- id: "peer-set-1"
  logs: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 24054280
  to: 24054280
  count: 1
  says: "the owner set a sender for Plasma at this block"
  for: [notes]
- id: "peer-removed-1"
  logs: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 24910248
  to: 24910248
  count: 1
  says: "the owner removed the sender at this block"
  for: [notes]
- id: "peer-set-2"
  logs: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 24925304
  to: 24925304
  count: 1
  says: "the owner set the sender again at this block"
  for: [notes]
- id: "owner-code"
  code: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  is: "contract"
  says: "the owner is a contract, the TimelockController"
  for: [justification, notes]
- id: "proxy-admin"
  storage: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ab08de77a15ae9dc675eeeb89b3bd558069341a9"
  says: "the proxy's admin is the ProxyAdmin 0xab08de77"
  for: [notes]
- id: "proxy-admin-owner"
  call: "0xab08de77a15ae9dc675eeeb89b3bd558069341a9"
  fn: "owner()(address)"
  is: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  says: "the ProxyAdmin is owned by the same timelock, so it can upgrade the implementation too"
  for: [notes]
- id: "timelock-proposer"
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xa2a9700407934e913c840556b3d29f19cf6f203d"]
  is: true
  says: "the Safe 0xa2a97004 proposes what the timelock does"
  for: [notes]
- id: "timelock-proposer-safe"
  code: "0xa2a9700407934e913c840556b3d29f19cf6f203d"
  is: "contract"
  says: "the proposer is a Safe"
  for: [notes]
- id: "timelock-proposer-threshold"
  call: "0xa2a9700407934e913c840556b3d29f19cf6f203d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the proposer Safe needs 4 of its 5 owners"
  for: [notes]
- id: "timelock-proposer-owners"
  call: "0xa2a9700407934e913c840556b3d29f19cf6f203d"
  fn: "getOwners()(address[])"
  is: ["0x1c6acbdc24f88cc538ca9b2a4f872019e8d39f95", "0x87b39bacc760a39822807e358bf21bd5772d7ce2", "0xa92cb0695913b0fac4dc87048f958105d2e2ca7c", "0x1ec4d0023c89c34903026ab8a3056e5b21490483", "0x0939dc5cc492c4ba54ba1fab0ee3b3e1b4adb60f"]
  says: "the owners of the proposer Safe"
  for: [notes]
- id: "timelock-executor"
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x16ce19e4ee0165c481641c8bce0398c506dfa3ae"]
  is: true
  says: "the key 0x16ce19e4 may execute what the timelock queues"
  for: [notes]
- id: "timelock-executor-safe"
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xa2a9700407934e913c840556b3d29f19cf6f203d"]
  is: true
  says: "the proposer Safe may also execute"
  for: [notes]
- id: "token-name"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  fn: "name()(string)"
  is: "Staked Yuzu USD"
  says: "the token is named Staked Yuzu USD on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/99cb0c8c57604e6660208dd28c8d06e3ed0a9a47/money-owners/project-pages/yuzu.md"
  says: "Yuzu Money's own documentation names syzUSD, and Chainlink's directory lists this address"
  for: [project, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d47c-3413-70c1-91f8-20b9ccdb18d5, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran: no sender is set on any chain so the path is shut, the owner timelock (proposer Safe 4-of-5) can set one again, and the Plasma route needs four keys across three verifiers."
  claims: "e330a497f4957af2bcd0c3f2fbf2661b299315fe0eb6f2a565171803ce67201b"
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

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The token refuses a chain with no sender on file (NoPeer) before it mints at OFTUpgradeable.sol line 94. The sender for Plasma (30383) was set at block 24,054,280, removed at 24,910,248, set again at 24,925,304, removed at 25,443,298 (peer-set-1, peer-removed-1, peer-set-2, peer-removed); no peer is set on any chain now (no-peer; peers read for every LayerZero eid), so a message from Plasma is refused (refused).

Who can reopen it: its owner, the TimelockController 0xd2160ad3 read through the proxy (owner, owner-code), waits at least two days (owner-delay) and can set the sender again with setPeer (set-peer; another account is refused, set-peer-stranger). The timelock also owns the proxy's admin, the ProxyAdmin 0xab08de77 (proxy-admin, proxy-admin-owner), so it can upgrade the implementation too. Its proposer is the Safe 0xa2a97004, needing 4 of its 5 owners (timelock-proposer, timelock-proposer-safe, timelock-proposer-threshold, timelock-proposer-owners), and its executor is the key 0x16ce19e4 (timelock-executor, timelock-executor-safe): one known operator must act.

CCIP's pool 0xd915adf1 holds the role that mints the token (replacement), and its card burnminttokenpool-d915adf1-ccip-commit-signers covers that route.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the path is dormant, not closed; the timelock can set a sender again, and CCIP's pool serves the token, so nobody is stranded. Forging it needs four keys across the three verifiers of the route from Plasma, once a sender is set (verifiers, quorums).

### Checks

- eth_getCode: 2,304 bytes; EIP-1967 implementation 0x692d91e9; admin 0xab08de77
- Sourcify: verified, OptimizedTransparentUpgradeableProxy (proxy), BridgeableTokenUpgradeable (impl)
- value: $0 (0.00 ETH + 0 priced tokens); `whose` stays empty; `value.basis` `held`, as on #7305
- The token is named Staked Yuzu USD (symbol syzUSD); Yuzu Money's own documentation names syzUSD (project-page, token-name)
- Peers read for every LayerZero eid at the block: none set; the four PeerSet events on Plasma (30383) are the only history
- Forging it needs four keys across the three verifiers of the route from Plasma, once a sender is set
- Not read: the token on Plasma

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: no sender is on file, and its owner can set one (#5908).
- 2027-01-02: confirmed for #7440; the guard, the owner and ProxyAdmin through the proxy, and the timelock's proposer and executor read; team from Yuzu's own page.
