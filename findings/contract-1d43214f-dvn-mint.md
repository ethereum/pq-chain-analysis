---
id: contract-1d43214f-dvn-mint
format: 2
title: "A retired sSuperUSD teller is shut, though forged signatures would satisfy it"
status: confirmed
severity: LOW
justification: "Its vault no longer lets it mint; only the authority's owner can give that back, and another teller serves its route."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Never let this teller mint again; the live teller 0xb8cbcb50 replaces it."
evidence_level: onchain
checks:
- id: "mint"
  source: "0x3db2085378549c627ba5856db6f0c0d7bfdd8f23"
  file: "src/base/Roles/CrossChain/CrossChainTellerWithGenericBridge.sol"
  line: 168
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "in the verified code it runs, a delivered message has the vault mint shares, with nothing paid in"
  for: [what]
- id: "vault"
  call: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  fn: "vault()(address)"
  is: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  says: "the vault whose shares it would mint, sSuperUSD"
  for: [what]
- id: "authority"
  call: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  fn: "authority()(address)"
  is: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  says: "the contract that says who may call the vault's mint"
  for: [notes]
- id: "no-mint-right"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8", "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd", "0x39d6ba32"]
  is: false
  says: "the vault no longer lets this teller mint"
  for: [what, evidence-1, justification]
- id: "refused"
  call: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076840000000000000000000000001d43214f63ecdf8c3c0f9c22540cb158adab3ce80000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000200000000000000000000f4240000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "UNAUTHORIZED"
  says: "a message the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "give-back"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  data: "0x67aff4840000000000000000000000001d43214f63ecdf8c3c0f9c22540cb158adab3ce800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd261fcc0d8b3855396a74fae3ad393ce54f9d7bf"
  is: "0x"
  says: "the authority's owner can give the minting right back"
  for: [justification, action, notes]
- id: "give-back-stranger"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  data: "0x67aff4840000000000000000000000001d43214f63ecdf8c3c0f9c22540cb158adab3ce800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "anyone else is refused"
  for: [notes]
- id: "authority-owner"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  fn: "owner()(address)"
  is: "0xd261fcc0d8b3855396a74fae3ad393ce54f9d7bf"
  says: "the authority's owner"
  for: [justification, notes]
- id: "authority-owner-key"
  code: "0xd261fcc0d8b3855396a74fae3ad393ce54f9d7bf"
  is: "empty"
  says: "that owner is a plain key"
  for: [notes]
- id: "authority-owner-sent"
  nonce: "0xd261fcc0d8b3855396a74fae3ad393ce54f9d7bf"
  min: 9
  says: "transactions it has sent"
  for: [notes]
- id: "replacement"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e", "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd", "0x39d6ba32"]
  is: true
  says: "the vault lets the contract that replaced it mint"
  for: [what, evidence-3, action, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001d43214f63ecdf8c3c0f9c22540cb158adab3ce80000000000000000000000000000000000000000000000000000000000007684"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Soneium counts with one required verifier"
  for: [what, evidence-2]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "code-compared"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/096a937630850e833bcb71f216ef30ec6ca89512/sister-code/README.md"
  says: "its whole code against the verified contract: only two constructor addresses differ"
  for: [what, notes]
- id: "route-30340"
  call: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30340]
  is: [true, true, 100000]
  says: "messages from Soneium are still let in"
  for: [notes]
- id: "route-30370"
  call: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30370]
  is: [true, true, 100000]
  says: "messages from Plume are still let in"
  for: [notes]
- id: "route-30110"
  call: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30110]
  is: [true, true, 100000]
  says: "messages from Arbitrum are still let in"
  for: [notes]
- id: "verifiers-plume"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001d43214f63ecdf8c3c0f9c22540cb158adab3ce800000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume counts with the same one verifier"
  for: [notes]
- id: "verifiers-arbitrum"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001d43214f63ecdf8c3c0f9c22540cb158adab3ce8000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with two required verifiers"
  for: [notes]
- id: "role-mints"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  fn: "doesRoleHaveCapability(uint8,address,bytes4)(bool)"
  args: [2, "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd", "0x39d6ba32"]
  is: true
  says: "the role it would be given is the one that may mint"
  for: [notes]
- id: "vault-no-owner"
  call: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the vault has no owner who could let it mint another way"
  for: [justification, notes]
- id: "authority-alone"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  fn: "authority()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "only the authority's owner can change it"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: retired sSuperUSD teller: same code as verified 0x3db20853; only the vault's canCall shuts it, a plain key owning the authority can reopen it; then two keys are enough"
  claims: "751289a7a17cd54bbdbf9781457dfc55f7c909846b0b3dd51645eff132dfb05e"
related: []
---

## What happens

This LayerZero teller minted sSuperUSD vault shares on messages from other chains, with nothing paid in. A message counts once one verifier signs it with ECDSA keys, which a quantum attacker can forge. The vault no longer lets it mint, so every message fails. A newer teller mints sSuperUSD.

## Evidence

- [Its vault's authority](https://etherscan.io/address/0xaa718b03071601b02bee0ab672fb9f5997b250e7#readContract) no longer lets [the teller](https://etherscan.io/address/0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8#readContract) mint; a message delivered to it is refused.
- A message from Soneium needs one verifier, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, which counts ECDSA signatures.
- [The contract that replaced it](https://etherscan.io/address/0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e#readContract) may mint sSuperUSD, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The teller checks that the source chain is switched on, then asks the vault to mint (CrossChainTellerWithGenericBridge.sol line 168), which needs a role this teller does not have. That is the only guard: its routes from Soneium, Plume and Arbitrum are still on, and its pause doesn't cover messages it receives.

Its code is not verified. It is LayerZeroTeller 0x3db20853, whose source is verified, but for the vault and accountant addresses the constructor wrote (code-compared). So that source is cited.

Who can open it: the minting right, 0xd261fcc0, a plain key that has sent 9 transactions, the owner of the vault's authority 0xaa718b03.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the guard shuts it, only the project's own administration can open it, and the contract that replaced it (0xb8cbcb50, card contract-b8cbcb50-dvn-mint) serves the same vault, so nobody is stranded.

### Checks

- eth_getCode at block 26,740,000: 18,054 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8ab8aeef444aee718a275a8325795fe90cf162c4
- Sourcify and Etherscan (a Similar Match only) for 0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8: not verified; Etherscan shows only a Similar Match of 0x3db2085378549c627ba5856db6f0c0d7bfdd8f23, a lead
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Once it may mint again, two keys are enough: the one verifier on the routes from Soneium and Plume asks for two signatures. Arbitrum's route adds a second verifier (verifiers-plume, verifiers-arbitrum).
- `value.usd` is what the teller itself holds; it holds nothing.
- No other way to open it: the vault has no owner, and the authority answers only to its own (vault-no-owner, authority-alone). That owner is one plain key, with no delay.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: filed as a dormant teller for #6611, after the census ruled such tellers LOW cards (a setter can give the minting right back).
- 2027-01-02: confirmed by a second reader, who cited the contract that is really verified and read every route and who can open it (#7414).
