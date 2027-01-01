---
id: multichainlayerzerotellerwithmultiassetsupport-1492062b-dvn-mint
format: 2
title: "A retired nTBILL teller is shut, though forged signatures would satisfy it"
status: candidate
severity: LOW
justification: "Shut twice: paused, and its vault no longer lets it mint. Both its owner and the vault's authority must act to open it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  name: "MultiChainLayerZeroTellerWithMultiAssetSupport"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1492062b3ae7996c71f87a2b390b6b82afea0c59#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Never let this teller mint again, and keep it paused; the newer contract 0x250c2d14 replaces it."
evidence_level: onchain
checks:
- id: "mint"
  source: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered message has the vault mint shares, with nothing paid in"
  for: [what]
- id: "vault"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  fn: "vault()(address)"
  is: "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"
  says: "the vault whose shares it would mint, nTBILL"
  for: [what]
- id: "authority"
  call: "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"
  fn: "authority()(address)"
  is: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  says: "the contract that says who may call the vault's mint"
  for: [notes]
- id: "no-mint-right"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1492062b3ae7996c71f87a2b390b6b82afea0c59", "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9", "0x39d6ba32"]
  is: false
  says: "the vault no longer lets this teller mint"
  for: [what, evidence-1, justification]
- id: "refused"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000766e0000000000000000000000001492062b3ae7996c71f87a2b390b6b82afea0c590000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0xe0f9e71d"
  says: "a message the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "paused"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  fn: "isPaused()(bool)"
  is: true
  says: "the teller is paused too"
  for: [what, evidence-1, justification, notes]
- id: "pause-rule"
  source: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  file: "src/base/Roles/CrossChain/CrossChainTellerBase.sol"
  line: 128
  has: "if (isPaused) revert TellerWithMultiAssetSupport__Paused();"
  says: "a paused teller refuses every message"
  for: [notes]
- id: "unpause"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  data: "0x3f4ba83a"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "the teller's owner can lift the pause"
  for: [justification, action, notes]
- id: "unpause-stranger"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  data: "0x3f4ba83a"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "give-back"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  data: "0x67aff4840000000000000000000000001492062b3ae7996c71f87a2b390b6b82afea0c5900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  is: "0x"
  says: "the authority's owner can give the minting right back"
  for: [justification, action, notes]
- id: "give-back-stranger"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  data: "0x67aff4840000000000000000000000001492062b3ae7996c71f87a2b390b6b82afea0c5900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "authority-owner"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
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
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12", "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9", "0x39d6ba32"]
  is: true
  says: "the vault lets the contract that replaced it mint"
  for: [what, evidence-3, action, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001492062b3ae7996c71f87a2b390b6b82afea0c59000000000000000000000000000000000000000000000000000000000000766e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume's first chain counts with one required verifier"
  for: [what, evidence-2]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This LayerZero teller minted Nest Treasuries Vault shares (nTBILL) on messages from other chains, with nothing paid in. A message counts once one verifier signs it with ECDSA keys, which a quantum attacker can forge. It is paused, and the vault no longer lets it mint, so every message fails. A newer contract mints nTBILL instead.

## Evidence

- [Its vault's authority](https://etherscan.io/address/0x0a4f939b5d51157c58ba053275eaf77a782b4996#readContract) no longer lets [the teller](https://etherscan.io/address/0x1492062b3ae7996c71f87a2b390b6b82afea0c59#readContract) mint, and the teller is paused; a message delivered to it is refused.
- A message from Plume's first chain needs one verifier, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, which counts ECDSA signatures.
- [The contract that replaced it](https://etherscan.io/address/0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12#readContract) may mint nTBILL, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The teller refuses every message while paused (CrossChainTellerBase.sol line 128), then a chain that is switched off, and then asks the vault to mint (line 73), which needs a role that its authority took away. Each guard has to open before a forged message mints.

Who can open it: the minting right, the TimelockController 0x8faacdc6, whose changes wait at least two days, the owner of the vault's authority 0x0a4f939b; the pause, the teller's owner, the Safe 0xa08a0dc4. Both must act.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the guards shut it, only the project's own administration can open them, and the contract that replaced it (0x250c2d14, card contract-250c2d14-dvn-mint) serves the same vault, so nobody is stranded.

### Checks

- eth_getCode at block 26,740,000: 14,012 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Sourcify for 0x1492062b3ae7996c71f87a2b390b6b82afea0c59: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Forging it needs two keys of the one verifier on the route from Plume's first chain, once its guards open.
- `value.usd` is what the teller itself holds; it holds nothing.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: filed as a dormant teller for #6611, after the census ruled such tellers LOW cards (a setter can give the minting right back).
