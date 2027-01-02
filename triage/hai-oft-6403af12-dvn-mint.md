---
id: hai-oft-6403af12-dvn-mint
format: 2
title: "HAI's LayerZero route is paused, though forged signatures would satisfy it"
status: candidate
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
  project:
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
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This token mints HAI on LayerZero messages from Base, BNB Chain and Plasma. A message from Base counts once one verifier sign it with ECDSA keys, which a quantum attacker can forge. Its owner paused it, so every message fails until it is unpaused.

## Evidence

- [The token](https://etherscan.io/address/0x6403af1267cacc0714c1bd916b12f80e179c0558#readContract) is paused, [since this transaction](https://etherscan.io/tx/0xb61384a18ae68bea34909e5da32f07caac4fb2bd687786541d5bed88098e0ab9), so a delivered message is refused.
- A message from Base would need one verifier, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, each counting ECDSA signatures.
- [Its owner](https://etherscan.io/address/0x6581dfc742d94ea2425a144fb45157f746545a03#readContract), a Safe needing three signatures, can unpause it.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The token's credit refuses while it is paused (HAI-OFT.sol line 246), before it mints at OFTUpgradeable.sol line 94. It was paused at block 26,550,898, and senders are still set for Base and the other chains. Its owner, a Safe that needs three of three signatures, can unpause it, and the route would then be open to a message whose verifiers are forged.

Rating: LOW by the closed-path rule (#5908): the path is shut, and one known operator can reopen it.

### Checks

- eth_getCode at block 26,740,000: 855 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xdcd4a212dc743b64c03eba49377080c86e1c6bee
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0x6581dfc742d94ea2425a144fb45157f746545a03
- the verified source of 0xdcd4a212dc743b64c03eba49377080c86e1c6bee can upgrade: _authorizeUpgrade in HAI_OFT does not always revert
- Sourcify for 0x6403af1267cacc0714c1bd916b12f80e179c0558: verified, name ERC1967Proxy
- Sourcify for 0xdcd4a212dc743b64c03eba49377080c86e1c6bee: verified, name HAI_OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Forging it needs two keys across the one verifier of the route from Base, once it is unpaused.
- Not read: the routes from BNB Chain and Plasma, and the token on other chains.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: the token is paused, and its owner can unpause it (#5908).
