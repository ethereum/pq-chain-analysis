---
id: hai-oft-6403af12-dvn-mint
format: 2
title: "HAI's LayerZero route is paused, though forged signatures would satisfy it"
status: confirmed
severity: LOW
justification: "Paused, so every message fails; only its owner, a Safe needing three signatures, can unpause it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  name: "HAI_OFT"
  project: hai
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6403af1267cacc0714c1bd916b12f80e179c0558#code
  proxy_of: "0xdcd4a212dc743b64c03eba49377080c86e1c6bee"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6581dfc742d94ea2425a144fb45157f746545a03"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep it paused, or switch to verifiers that resist a quantum computer before unpausing."
evidence_level: onchain
checks:
- id: "mint"
  source: "0xdcd4a212dc743b64c03eba49377080c86e1c6bee"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered message mints the amount it states"
  for: [what]
- id: "pause-rule"
  source: "0xdcd4a212dc743b64c03eba49377080c86e1c6bee"
  file: "src/HAI-OFT.sol"
  line: 246
  has: "internal override whenNotPaused returns (uint256 amountReceivedLD) {"
  says: "a paused token credits nothing"
  for: [what, notes]
- id: "paused"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  fn: "paused()(bool)"
  is: true
  says: "the token is paused"
  for: [what, evidence-1, justification, notes]
- id: "paused-at"
  logs: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 26550898
  to: 26550898
  count: 1
  says: "it was paused at this block"
  for: [evidence-1, notes]
- id: "refused"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075e80000000000000000000000007002987e5f63716273e77b51e12a578143c222aa000000000000000000000000000000000000000000000000000000000000000d111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000beef00000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0xd93c0665"
  says: "a message from Base that the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "peer"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000007002987e5f63716273e77b51e12a578143c222aa"
  says: "a sender is still set for Base"
  for: [what, notes]
- id: "unpause"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  data: "0x3f4ba83a"
  from: "0x6581dfc742d94ea2425a144fb45157f746545a03"
  is: "0x"
  says: "its owner can unpause it"
  for: [justification, action, evidence-3, notes]
- id: "unpause-stranger"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  data: "0x3f4ba83a"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "owner"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  fn: "owner()(address)"
  is: "0x6581dfc742d94ea2425a144fb45157f746545a03"
  says: "its owner"
  for: [justification, evidence-3, notes]
- id: "owner-safe"
  call: "0x6581dfc742d94ea2425a144fb45157f746545a03"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that needs three signatures"
  for: [justification, evidence-3, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006403af1267cacc0714c1bd916b12f80e179c055800000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base would count once one verifier confirm it"
  for: [what, evidence-2]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "peer-30102"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000582a560b9f8eaa5b6c889d7674532bcd61f066ec"
  says: "a sender is still set for BNB Chain"
  for: [what, notes]
- id: "verifiers-30102"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006403af1267cacc0714c1bd916b12f80e179c05580000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route from BNB Chain counts one verifier with two ECDSA keys"
  for: [what, notes]
- id: "peer-30383"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  fn: "peers(uint32)(bytes32)"
  args: [30383]
  is: "0x0000000000000000000000006403af1267cacc0714c1bd916b12f80e179c0558"
  says: "a sender is still set for Plasma"
  for: [what, notes]
- id: "verifiers-30383"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006403af1267cacc0714c1bd916b12f80e179c055800000000000000000000000000000000000000000000000000000000000076af"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the route from Plasma counts four verifiers with six ECDSA keys"
  for: [notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6403af1267cacc0714c1bd916b12f80e179c0558", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "library-30102"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6403af1267cacc0714c1bd916b12f80e179c0558", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [notes]
- id: "library-30383"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6403af1267cacc0714c1bd916b12f80e179c0558", 30383]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the endpoint's default library decides whether a message from Plasma counts"
  for: [notes]
- id: "proxy-impl"
  storage: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000dcd4a212dc743b64c03eba49377080c86e1c6bee"
  says: "the proxy's implementation is HAI_OFT 0xdcd4a212"
  for: [notes]
- id: "proxy-admin"
  storage: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the proxy has no EIP-1967 admin; the owner may upgrade through the implementation"
  for: [notes]
- id: "owner-safe-owners"
  call: "0x6581dfc742d94ea2425a144fb45157f746545a03"
  fn: "getOwners()(address[])"
  is: ["0xc88110bbce0912219141e3b5877334f405c339de", "0xaac93da4aaeb7e20c4c86ef70a40d1338c74c185", "0x3323e07e9681270b7511a011ff7a2d538ebbf9a3"]
  says: "the three owners of the owner Safe"
  for: [notes]
- id: "upgrade-rule"
  source: "0xdcd4a212dc743b64c03eba49377080c86e1c6bee"
  file: "src/HAI-OFT.sol"
  line: 214
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}"
  says: "the owner can upgrade the implementation"
  for: [notes]
- id: "token-name"
  call: "0x6403af1267cacc0714c1bd916b12f80e179c0558"
  fn: "name()(string)"
  is: "HAI-OFT"
  says: "the token is named HAI-OFT on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/99cb0c8c57604e6660208dd28c8d06e3ed0a9a47/money-owners/project-pages/hai.md"
  says: "HAI's own documentation names HAI, and HAI's infrastructure update names the LayerZero OFT token"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran: the token is paused and refuses messages, its owner Safe 3-of-3 read through the proxy can unpause it, and Base and BNB routes need two keys (Plasma six)."
  claims: "dff858c535813e493c5d3480559105d2df0037eeb9c2f987014559876ece5e85"
related: []
---

## What happens

This token mints HAI on LayerZero messages from Base, BNB Chain and Plasma. On Base and BNB Chain one verifier signs a message with ECDSA keys (two keys); Plasma needs four verifiers. A quantum attacker can forge the keys. Its owner paused it, so every message fails until it is unpaused.

## Evidence

- [The token](https://etherscan.io/address/0x6403af1267cacc0714c1bd916b12f80e179c0558#readContract) is paused, [since this transaction](https://etherscan.io/tx/0xb61384a18ae68bea34909e5da32f07caac4fb2bd687786541d5bed88098e0ab9), so a delivered message is refused.
- A message from Base or BNB Chain would need one verifier, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, counting ECDSA signatures.
- [Its owner](https://etherscan.io/address/0x6581dfc742d94ea2425a144fb45157f746545a03#readContract), a Safe needing three signatures, can unpause it.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The token's credit refuses while it is paused (HAI-OFT.sol line 246), before it mints at OFTUpgradeable.sol line 94. It was paused at block 26,550,898 (paused, paused-at), and a message from Base that the endpoint delivers is refused (refused). Senders are still set for Base (30184, peer 0x7002987e), BNB Chain (30102, peer 0x582a560b) and Plasma (30383, peer 0x6403af12) (peer, peer-30102, peer-30383). The routes from Base and BNB Chain each use the library 0xc02ab410 (library-30184, library-30102) and one required verifier, 0x589dedbd, quorum 2: two keys (verifiers, verifiers-30102). Plasma's route uses the default library (library-30383) and four required verifiers, 0x38027580 (quorum 2), 0x589dedbd (quorum 2), 0xa4fe5a5b (quorum 1) and 0xa59ba433 (quorum 1): six keys (verifiers-30383). The weakest routes need two keys.

Who can reopen it: its owner, the Safe 0x6581dfc7 read through the proxy (owner, proxy-impl, proxy-admin), needs 3 of its 3 owners (owner-safe, owner-safe-owners) and can unpause it (unpause; another account is refused, unpause-stranger). It can also upgrade the implementation, since _authorizeUpgrade is onlyOwner (upgrade-rule). One known operator must act: the owner Safe.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the path is dormant, not closed; the owner Safe can unpause it, so one known operator must act. Forging it needs two keys across the one verifier of the route from Base or BNB Chain, once it is unpaused (verifiers, verifiers-30102).

### Checks

- eth_getCode: 855 bytes; EIP-1967 implementation 0xdcd4a212; admin slot empty
- Sourcify: verified, ERC1967Proxy (proxy), HAI_OFT (impl)
- owner() at block 26,740,000: 0x6581dfc742d94ea2425a144fb45157f746545a03; _authorizeUpgrade is onlyOwner
- value: $0 (0.00 ETH + 0 priced tokens); `whose` stays empty; `value.basis` `held`, as on #7305
- The token is named HAI-OFT (symbol HAI); HAI's own documentation names HAI, and its infrastructure update names the OFT (project-page, token-name)
- Peers read for every LayerZero eid at the block: Base (30184), BNB Chain (30102) and Plasma (30383)
- Forging it needs two keys on Base or BNB Chain, six on Plasma, once it is unpaused
- Not read: the token on other chains

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: the token is paused, and its owner can unpause it (#5908).
- 2027-01-02: confirmed for #7440; the guard, the owner Safe through the proxy, and all three routes read; team from HAI's own page.
