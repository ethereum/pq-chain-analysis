---
id: pangeadvnv3-6a9f3126-dvn-signer-key
format: 2
title: "PangeaDVNV3 rests on one forgeable key, and two bridges can never replace it"
status: candidate
severity: CRITICAL
justification: "Forged with LayerZero Labs' keys, it mints two bridges' coins; nobody can put another verifier there."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
  name: "PangeaDVNV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 3946
  last:
impact: funds-loss
action: "Open a new bridge that checks post-quantum signatures for holders to move to, and tell token creators to switch."
evidence_level: executed
checks:
- id: "recover"
  source: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
  file: "src/dvn/PangeaDVNV3.sol"
  line: 308
  has: "ECDSA.tryRecover(signed, signatures[i * 65:(i + 1) * 65]);"
  says: "each signature is recovered with ECDSA.tryRecover, which calls ecrecover"
  for: [what, evidence-1, justification, action, notes]
- id: "quorum"
  call: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
  fn: "quorum()(uint8)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, notes]
- id: "signers"
  call: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
  fn: "signers()(address[])"
  is: ["0xe6a37e6537506a9ab0ab5e58d4e457227a68f035"]
  says: "the one current signer"
  for: [what, notes]
- id: "forge"
  call: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
  data: "0x83ff3a2f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000e0222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005101000000e8d4a51000000076d000000000000000000000000068a2359ae8c9f7a7ef1d3f2a1f709367e3c9e6ea0000759500000000000000000000000077c695ddcf01e5b00d66e928d9288673ac93e6ea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414934108256b598b03043aa7b686d592d6eb6ce04b441690dbe1ccdc90acf538d34c34abc2fe16394a22fe128dd5d1789d45017b6cde07616d1422edf2dd277a81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f": {"stateDiff": {"0xc22c52f6ee6a06fa6e6eac4faf5da73dbd23ee4ac9b0f91ee2ff633d9d19031b": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "with a test key as signer, any account can have a made-up message approved"
  for: [what, evidence-1, justification, notes]
- id: "forge-refused"
  call: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
  data: "0x83ff3a2f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000e0222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005101000000e8d4a51000000076d000000000000000000000000068a2359ae8c9f7a7ef1d3f2a1f709367e3c9e6ea0000759500000000000000000000000077c695ddcf01e5b00d66e928d9288673ac93e6ea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414934108256b598b03043aa7b686d592d6eb6ce04b441690dbe1ccdc90acf538d34c34abc2fe16394a22fe128dd5d1789d45017b6cde07616d1422edf2dd277a81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x42c8b573"
  says: "without that change of the signer the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: "config-77c6"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000077c695ddcf01e5b00d66e928d9288673ac93e6ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000006a9f3126c0ea3eeb9cbe53205175c9673da6565f000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "the GROYPER token, endpoint 30416: 0 verifiers required, 2 of 3 optional ones; this one is optional"
  for: [what, justification, notes, whose, evidence-2]
- id: "lib-77c6"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x77c695ddcf01e5b00d66e928d9288673ac93e6ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "deliver-77c6"
  call: "0x77c695ddcf01e5b00d66e928d9288673ac93e6ea"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d000000000000000000000000068a2359ae8c9f7a7ef1d3f2a1f709367e3c9e6ea000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000111111111111111111111111111111111111111100000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered message mints for an account it names"
  for: [what, justification, notes, whose, evidence-2]
- id: "owner-token"
  call: "0x77c695ddcf01e5b00d66e928d9288673ac93e6ea"
  fn: "owner()(address)"
  is: "0xcc9bf21fe8bc20e8cc3dab6e00165ba2ba6905ea"
  says: "the owner of GROYPER, its creator"
  for: [justification, action, notes, evidence-3]
- id: "delegate-token"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x77c695ddcf01e5b00d66e928d9288673ac93e6ea"]
  is: "0x228cf77d91f7edd0c69538336196ca0acacca30e"
  says: "the launch factory controls the settings, and has no function that changes them later"
  for: [justification, action, notes, evidence-3]
- id: "takeover"
  call: "0x77c695ddcf01e5b00d66e928d9288673ac93e6ea"
  data: "0xca5eb5e1000000000000000000000000cc9bf21fe8bc20e8cc3dab6e00165ba2ba6905ea"
  from: "0xcc9bf21fe8bc20e8cc3dab6e00165ba2ba6905ea"
  is: "0x"
  says: "the owner can take over the settings, and so choose other verifiers"
  for: [justification, action, notes, evidence-3]
- id: "takeover-other"
  call: "0x77c695ddcf01e5b00d66e928d9288673ac93e6ea"
  data: "0xca5eb5e1000000000000000000000000cc9bf21fe8bc20e8cc3dab6e00165ba2ba6905ea"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "the same call from another account is refused"
  for: [justification, action, notes, evidence-3]
- id: "pinned"
  source: "0x2d6333e483098cb8858d85eec03f891ccbeff486"
  file: "src/v4/bridge/transports/LzAdapterV4.sol"
  line: 50
  has: "the chain's required DVN pair, pinned by the first table entry, never changed."
  says: "the bridge adapter fixes its two verifiers for good"
  for: [evidence-3, notes, justification]
- id: "pair"
  call: "0x2d6333e483098cb8858d85eec03f891ccbeff486"
  fn: "requiredPair()(address,address)"
  is: ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"]
  says: "the two fixed verifiers: LayerZero Labs and this one"
  for: [what, evidence-3, notes]
- id: "adapter-delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2d6333e483098cb8858d85eec03f891ccbeff486"]
  is: "0x2d6333e483098cb8858d85eec03f891ccbeff486"
  says: "the adapter is its own controller, so no account can change its settings"
  for: [evidence-3, notes, justification]
- id: "adapter-bridge"
  call: "0x2d6333e483098cb8858d85eec03f891ccbeff486"
  fn: "bridge()(address)"
  is: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  says: "the bridge it serves is PangeaBridgeV4 0x52a4b40f"
  for: [evidence-3, notes]
- id: "bridge-mint"
  call: "0x2d6333e483098cb8858d85eec03f891ccbeff486"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d00000000000000000000000002d6333e483098cb8858d85eec03f891ccbeff486000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000a8050001000000123700000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a51000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered made-up message for 1,000,000 of the bridge's coin 0x813d705a is accepted"
  for: [what, evidence-3, justification, notes]
- id: "bridge-mint-2"
  call: "0x06f2e6167c1df13c3c6d008a5d7b236084a21783"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d000000000000000000000000006f2e6167c1df13c3c6d008a5d7b236084a21783000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000a80500010000001237000000016fabd67e1de03bbabf202e4e66b76e6f95cfb64c92a6fae23ba181a42adcdca3000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a51000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "the same on the second bridge, 0x61713f12, for its coin 0x841cb71b"
  for: [notes]
- id: "mint-line"
  source: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  file: "PangeaBridgeV4.sol"
  line: 476
  has: "bridgeMint("
  says: "an accepted plain message mints the coin for its recipient"
  for: [what, evidence-3, notes]
- id: "adapter-once"
  source: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  file: "PangeaBridgeV4.sol"
  line: 118
  has: "if (adapterOf[tid] != address(0)) revert AdapterExists(tid);"
  says: "the bridge refuses to replace an adapter once it is set"
  for: [justification, evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: [pangeadvnv3-6a9f3126-rotate-signer-before-migrating]
---

## What happens

PangeaDVNV3 approves cross-chain messages on one ECDSA signature. Two Pangea bridges with 32 coins require it and LayerZero Labs' verifier for good; 135 launch tokens count it as one of two approvals. A quantum attacker who forges it and the other verifier can mint any of them.

## Evidence

- [_quorumSigned](https://etherscan.io/address/0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f#code) recovers the signer with ECDSA, and verify is open to any account that holds one valid signature.
- [GROYPER](https://etherscan.io/address/0x77c695ddcf01e5b00d66e928d9288673ac93e6ea) mints on a message that any two of its listed verifiers approve, this one among them; its creator can choose others.
- [PangeaBridgeV4](https://etherscan.io/address/0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880#code) mints on a delivered message, and nobody can replace [its adapter](https://etherscan.io/address/0x2d6333e483098cb8858d85eec03f891ccbeff486#code), which fixes this verifier and LayerZero Labs.

## Reviewer notes

### Mechanism

_quorumSigned (line 302-315) recovers each signature with ECDSA and checks the signer list; quorum is 1 of 1 and the signer is 0xe6a37e65, which signs for both Pangea verifiers. verify is open to anyone. setSigners is admin-only and takes addresses, so a new signer is an ECDSA key too.

The adapters 0x2d6333e4, 0x06f2e616 and 0x7fd91f62 serve the bridges 0x52a4b40f (31 coins), 0x61713f12 (one) and 0xb6655c52 (none). They pin this verifier and LayerZero Labs; addRoute accepts only the same pair, and setTransport refuses to replace an adapter. So an attacker needs this key and two of LayerZero Labs' three. The bridge's admin has no upgrade, no pause of arrivals and no function that moves coins.

The tokens accept two of five verifiers, or two of three from Robinhood Chain; the launch factory 0x228cf77d can't change that after launch, but each creator can.

Rated CRITICAL (exposure rubric; R2, the owner, 2026-12-25), for the bridges. The operators of the two verifiers could remove their signers. That isn't a fix: it closes the route and strands coins on other chains, and they are outside the bridges' administration. For the tokens alone it would be HIGH: 135 independent creators would each have to act.

### Checks

- eth_getCode at block 26,700,000: 7,575 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6
- Sourcify for 0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f: verified, name PangeaDVNV3
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: the latest UlnConfigSet event per application and chain in LayerZero's two receive libraries that names this verifier, then the settings re-read at the block.
- setConfig was simulated without this verifier, from the controller and from another account.
- The tokens and their controllers were counted from UlnConfigSet and DelegateSet events in XATU; five to ten tokens' settings and owners were re-read on the node.
- value.usd is 0: tools/tokens.json has no price for these tokens.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
- 2026-12-25: re-rated HIGH to CRITICAL (R2, the owner, 2026-12-25), answering the open question: forged messages mint on two bridges, simulated, and nobody can replace their verifiers.
