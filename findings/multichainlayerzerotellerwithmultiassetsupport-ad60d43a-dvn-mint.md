---
id: multichainlayerzerotellerwithmultiassetsupport-ad60d43a-dvn-mint
format: 2
title: "A retired nBASIS teller is shut, though forged signatures would satisfy it"
status: confirmed
severity: LOW
justification: "Shut twice: paused, and its vault no longer lets it mint. Both its owner and the vault's authority must act to open it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  name: "MultiChainLayerZeroTellerWithMultiAssetSupport"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b#code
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
action: "Never let this teller mint again, and keep it paused; the newer contract 0x5f35d1ce replaces it."
evidence_level: onchain
checks:
- id: "mint"
  source: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered message has the vault mint shares, with nothing paid in"
  for: [what]
- id: "vault"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  fn: "vault()(address)"
  is: "0x11113ff3a60c2450f4b22515cb760417259ee94b"
  says: "the vault whose shares it would mint, nBASIS"
  for: [what]
- id: "authority"
  call: "0x11113ff3a60c2450f4b22515cb760417259ee94b"
  fn: "authority()(address)"
  is: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  says: "the contract that says who may call the vault's mint"
  for: [notes]
- id: "no-mint-right"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b", "0x11113ff3a60c2450f4b22515cb760417259ee94b", "0x39d6ba32"]
  is: false
  says: "the vault no longer lets this teller mint"
  for: [what, evidence-1, justification]
- id: "refused"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076a2000000000000000000000000ad60d43a33ca26e40eacc5bbc60f1c7136ffb89b0000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0xe0f9e71d"
  says: "a message the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "paused"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  fn: "isPaused()(bool)"
  is: true
  says: "the teller is paused too"
  for: [what, evidence-1, justification, notes]
- id: "pause-rule"
  source: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  file: "src/base/Roles/CrossChain/CrossChainTellerBase.sol"
  line: 128
  has: "if (isPaused) revert TellerWithMultiAssetSupport__Paused();"
  says: "a paused teller refuses every message"
  for: [notes]
- id: "unpause"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  data: "0x3f4ba83a"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "the teller's owner can lift the pause"
  for: [justification, action, notes]
- id: "unpause-stranger"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  data: "0x3f4ba83a"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "route-30168"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30168]
  is: [false, false, "0x0000000000000000000000000000000000000000", 0, 0]
  says: "messages from Solana are switched off as well"
  for: [notes]
- id: "route-30318"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30318]
  is: [false, false, "0x0000000000000000000000000000000000000000", 0, 0]
  says: "messages from Plume's first chain are switched off as well"
  for: [notes]
- id: "route-30370"
  call: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30370]
  is: [false, false, "0x0000000000000000000000000000000000000000", 0, 0]
  says: "messages from Plume are switched off as well"
  for: [notes]
- id: "give-back"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  data: "0x67aff484000000000000000000000000ad60d43a33ca26e40eacc5bbc60f1c7136ffb89b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  is: "0x"
  says: "the authority's owner can give the minting right back"
  for: [justification, action, notes]
- id: "give-back-stranger"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  data: "0x67aff484000000000000000000000000ad60d43a33ca26e40eacc5bbc60f1c7136ffb89b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "authority-owner"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  fn: "owner()(address)"
  is: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  says: "the authority's owner"
  for: [justification, notes]
- id: "authority-owner-delay"
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "it is a timelock: what it does waits at least two days"
  for: [notes]
- id: "replacement"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x5f35d1cef957467f4c7b35b36371355170a0dbb1", "0x11113ff3a60c2450f4b22515cb760417259ee94b", "0x39d6ba32"]
  is: true
  says: "the vault lets the contract that replaced it mint"
  for: [what, evidence-3, action, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ad60d43a33ca26e40eacc5bbc60f1c7136ffb89b00000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume counts with three required verifiers"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "role-mints"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  fn: "doesRoleHaveCapability(uint8,address,bytes4)(bool)"
  args: [3, "0x11113ff3a60c2450f4b22515cb760417259ee94b", "0x39d6ba32"]
  is: true
  says: "the role it would be given is the one that may mint"
  for: [notes]
- id: "vault-owner"
  call: "0x11113ff3a60c2450f4b22515cb760417259ee94b"
  fn: "owner()(address)"
  is: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  says: "the vault's owner is the same timelock"
  for: [justification, notes]
- id: "authority-alone"
  call: "0x5886a35be0bd4533c2295c0e8083364ab0b27205"
  fn: "authority()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "only the authority's owner can change it"
  for: [justification, notes]
- id: "route-rule"
  source: "0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 67
  has: "if (!selectorToChains[_origin.srcEid].allowMessagesFrom) {"
  says: "a message from a chain that is switched off is refused"
  for: [notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ad60d43a33ca26e40eacc5bbc60f1c7136ffb89b00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with the same three verifiers"
  for: [notes]
- id: "owner-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the teller's owner is a Safe that needs three signatures"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: retired nBASIS teller: paused, routes off, minting right withdrawn; a 3-of-6 Safe and a two-day timelock must both act to open it; then four keys are needed"
  claims: "17dbe39e63b4008fad4bda333e1a21078e0f9ba6e63a0957b9b460c1e3f34d38"
related: []
---

## What happens

This LayerZero teller minted nBASIS vault shares on messages from other chains, with nothing paid in. A message counts once three verifiers sign it with ECDSA keys, which a quantum attacker can forge. It is paused and may no longer mint, so every message fails. A newer contract mints nBASIS.

## Evidence

- [Its vault's authority](https://etherscan.io/address/0x5886a35be0bd4533c2295c0e8083364ab0b27205#readContract) no longer lets [the teller](https://etherscan.io/address/0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b#readContract) mint, and the teller is paused; a message delivered to it is refused.
- A message from Plume needs three verifiers, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, each counting ECDSA signatures.
- [The contract that replaced it](https://etherscan.io/address/0x5f35d1cef957467f4c7b35b36371355170a0dbb1#readContract) may mint nBASIS, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The teller refuses every message while paused (CrossChainTellerBase.sol line 128), then a chain that is switched off, and then asks the vault to mint (line 73), which needs a role that its authority took away. Its routes are switched off as well. Each guard has to open before a forged message mints.

Who can open it: the minting right, the TimelockController 0x34e8bb9e, whose changes wait at least two days, the owner of the vault's authority 0x5886a35b; the pause and the routes, the teller's owner, the Safe 0xa08a0dc4. Both must act.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the guards shut it, only the project's own administration can open them, and the contract that replaced it (0x5f35d1ce, card nestvaultoft-5f35d1ce-dvn-share-mint) serves the same vault, so nobody is stranded.

### Checks

- eth_getCode at block 26,740,000: 14,127 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Etherscan for 0xad60d43a33ca26e40eacc5bbc60f1c7136ffb89b: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Once its guards open, a forger needs four keys across three verifiers. It has a sender on file for Plume and Solana only, and both routes ask for the same three (verifiers-solana).
- `value.usd` is what the teller itself holds; it holds nothing.
- No other way to open it: the vault and its authority both answer only to the timelock (vault-owner, authority-alone). The Safe that lifts the pause needs three signatures (owner-threshold).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: filed as a dormant teller for #6611, after the census ruled such tellers LOW cards (a setter can give the minting right back).
- 2027-01-02: confirmed by a second reader, who read every route and who can open it (#7414).
