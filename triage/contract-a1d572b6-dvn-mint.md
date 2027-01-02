---
id: contract-a1d572b6-dvn-mint
format: 2
title: "A retired nACRDX teller is shut, though forged signatures would satisfy it"
status: candidate
severity: LOW
justification: "Shut twice: paused, and its vault no longer lets it mint. Both its owner and the vault's authority must act to open it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1d572b63c963c6421236c22a10140305c6d41fd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Never let this teller mint again, and keep it paused; the newer contract 0xf991a58e replaces it."
evidence_level: onchain
checks:
- id: "mint"
  source: "0x27200293aac3d04d2b305244f78d013b3c759f9d"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "in the verified code it runs, a delivered message has the vault mint shares, with nothing paid in"
  for: [what]
- id: "same-code"
  bytecode: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  has: "6185858533611f69565b9050611b8e338686846004600c9054906101000a90046001600160401b03166001600160401b03166120ec565b611b9881836119be56"
  says: "64 bytes of the verified sister's code are in this one; the whole comparison is in the notes"
  for: [what, notes]
- id: "vault"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  fn: "vault()(address)"
  is: "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb"
  says: "the vault whose shares it would mint, nACRDX"
  for: [what]
- id: "authority"
  call: "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb"
  fn: "authority()(address)"
  is: "0x3ac371896a1c17256df1d80eec498920418127a7"
  says: "the contract that says who may call the vault's mint"
  for: [notes]
- id: "no-mint-right"
  call: "0x3ac371896a1c17256df1d80eec498920418127a7"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xa1d572b63c963c6421236c22a10140305c6d41fd", "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb", "0x39d6ba32"]
  is: false
  says: "the vault no longer lets this teller mint"
  for: [what, evidence-1, justification]
- id: "refused"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076a2000000000000000000000000a1d572b63c963c6421236c22a10140305c6d41fd0000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0xe0f9e71d"
  says: "a message the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "paused"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  fn: "isPaused()(bool)"
  is: true
  says: "the teller is paused too"
  for: [what, evidence-1, justification, notes]
- id: "pause-rule"
  source: "0x27200293aac3d04d2b305244f78d013b3c759f9d"
  file: "src/base/Roles/CrossChain/CrossChainTellerBase.sol"
  line: 128
  has: "if (isPaused) revert TellerWithMultiAssetSupport__Paused();"
  says: "a paused teller refuses every message"
  for: [notes]
- id: "unpause"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  data: "0x3f4ba83a"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "the teller's owner can lift the pause"
  for: [justification, action, notes]
- id: "unpause-stranger"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  data: "0x3f4ba83a"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "route-30168"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30168]
  is: [false, false, "0x0000000000000000000000000000000000000000", 0, 0]
  says: "messages from Solana are switched off as well"
  for: [notes]
- id: "route-30318"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30318]
  is: [false, false, "0x0000000000000000000000000000000000000000", 0, 0]
  says: "messages from Plume's first chain are switched off as well"
  for: [notes]
- id: "route-30370"
  call: "0xa1d572b63c963c6421236c22a10140305c6d41fd"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30370]
  is: [false, false, "0x0000000000000000000000000000000000000000", 0, 0]
  says: "messages from Plume are switched off as well"
  for: [notes]
- id: "give-back"
  call: "0x3ac371896a1c17256df1d80eec498920418127a7"
  data: "0x67aff484000000000000000000000000a1d572b63c963c6421236c22a10140305c6d41fd00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  is: "0x"
  says: "the authority's owner can give the minting right back"
  for: [justification, action, notes]
- id: "give-back-stranger"
  call: "0x3ac371896a1c17256df1d80eec498920418127a7"
  data: "0x67aff484000000000000000000000000a1d572b63c963c6421236c22a10140305c6d41fd00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "authority-owner"
  call: "0x3ac371896a1c17256df1d80eec498920418127a7"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  says: "the authority's owner"
  for: [justification, notes]
- id: "authority-owner-delay"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "it is a timelock: what it does waits at least two days"
  for: [notes]
- id: "replacement"
  call: "0x3ac371896a1c17256df1d80eec498920418127a7"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b", "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb", "0x39d6ba32"]
  is: true
  says: "the vault lets the contract that replaced it mint"
  for: [what, evidence-3, action, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a1d572b63c963c6421236c22a10140305c6d41fd00000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Plume counts with one required verifier"
  for: [what, evidence-2]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "quorum-8fafae7d"
  call: "0x8fafae7dd957044088b3d0f67359c327c6200d18"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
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

This LayerZero teller minted nACRDX vault shares on messages from other chains, with nothing paid in. A message counts once one verifier signs it with ECDSA keys, which a quantum attacker can forge. It is paused and may no longer mint, so every message fails. A newer contract mints nACRDX.

## Evidence

- [Its vault's authority](https://etherscan.io/address/0x3ac371896a1c17256df1d80eec498920418127a7#readContract) no longer lets [the teller](https://etherscan.io/address/0xa1d572b63c963c6421236c22a10140305c6d41fd#readContract) mint, and the teller is paused; a message delivered to it is refused.
- A message from Plume needs one verifier, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, which counts ECDSA signatures.
- [The contract that replaced it](https://etherscan.io/address/0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b#readContract) may mint nACRDX, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The teller refuses every message while paused (CrossChainTellerBase.sol line 128), then a chain that is switched off, and then asks the vault to mint (line 73), which needs a role that its authority took away. Its routes are switched off as well. Each guard has to open before a forged message mints.

Who can open it: the minting right, the TimelockController 0x8faacdc6, whose changes wait at least two days, the owner of the vault's authority 0x3ac37189; the pause and the routes, the teller's owner, the Safe 0xa08a0dc4. Both must act.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the guards shut it, only the project's own administration can open them, and the contract that replaced it (0xf991a58e, card nestvaultoft-f991a58e-dvn-mint) serves the same vault, so nobody is stranded.

### Checks

- eth_getCode at block 26,740,000: 14,127 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Sourcify and Etherscan for 0xa1d572b63c963c6421236c22a10140305c6d41fd: not verified
- Its code was compared byte by byte with the verified teller 0x27200293: both have 14,127 bytes and differ only in eleven 20-byte addresses the constructor wrote and the metadata hash. So that source is cited.
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Forging it needs three keys of the one verifier on the route from Plume, once its guards open.
- `value.usd` is what the teller itself holds; it holds nothing.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: filed as a dormant teller for #6611, after the census ruled such tellers LOW cards (a setter can give the minting right back).
