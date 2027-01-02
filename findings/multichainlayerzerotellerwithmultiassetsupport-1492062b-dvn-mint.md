---
id: multichainlayerzerotellerwithmultiassetsupport-1492062b-dvn-mint
format: 2
title: "A retired nTBILL teller is shut, though forged signatures would satisfy it"
status: confirmed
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
  project: nest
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
- id: "vault-name"
  call: "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"
  fn: "name()(string)"
  is: "Nest Treasuries Vault"
  says: "the vault whose shares it would mint is named Nest Treasuries Vault on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/3f01b6b778d872dd673f1f6bd519e690b66b629c/money-owners/project-pages/nest.md"
  says: "Nest's own documentation names this share token as the nTBILL vault and 0x250c2d14 as its NestVault"
  for: [project, notes]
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
- id: "rolecap-enter"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  fn: "getRolesWithCapability(address,bytes4)(bytes32)"
  args: ["0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9", "0x39d6ba32"]
  is: "0x0000000000000000000000000000000000000000000000000000000000008008"
  says: "roles 3 and 15 may call the vault's mint; the replacement holds role 3 and this teller holds no role"
  for: [notes]
- id: "refused"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000766e0000000000000000000000001492062b3ae7996c71f87a2b390b6b82afea0c590000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0xe0f9e71d"
  says: "a message the endpoint delivers is refused, paused"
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
- id: "route-open-30318"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30318]
  is: [true, true, "0x1492062b3ae7996c71f87a2b390b6b82afea0c59", 100000, 0]
  says: "messages from Plume's first chain are still let in"
  for: [what, notes]
- id: "peer-30318"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  fn: "peers(uint32)(bytes32)"
  args: [30318]
  is: "0x0000000000000000000000001492062b3ae7996c71f87a2b390b6b82afea0c59"
  says: "a sender is set for Plume's first chain"
  for: [notes]
- id: "owner"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  fn: "owner()(address)"
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the teller's owner, which may unpause it and switch its routes"
  for: [notes]
- id: "authority-zero"
  call: "0x1492062b3ae7996c71f87a2b390b6b82afea0c59"
  fn: "authority()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the teller has no authority: its owner alone may pause it or change its routes"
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
  says: "another account is refused"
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
  says: "another account is refused"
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
- id: "timelock-proposer"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"]
  is: true
  says: "the Safe 0xa08a0dc4 proposes what the timelock does"
  for: [notes]
- id: "timelock-executor-open"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "the executor role is open, so what the Safe schedules is executed after the delay"
  for: [notes]
- id: "safe-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe needs three of its six owners"
  for: [notes]
- id: "safe-owners"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the owners of that Safe"
  for: [notes]
- id: "safe-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-no-module"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has no module"
  for: [notes]
- id: "safe-no-guard"
  storage: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "and no guard, so nothing delays what three owners sign"
  for: [notes]
- id: "replacement"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12", "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9", "0x39d6ba32"]
  is: true
  says: "the vault lets the contract that replaced it mint"
  for: [what, evidence-3, action, notes]
- id: "redeem-open"
  call: "0x0a4f939b5d51157c58ba053275eaf77a782b4996"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12", "0x77a84317"]
  is: true
  says: "the replacement redeems nTBILL for USDC at once for any holder"
  for: [notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"]
  is: 99983062
  says: "the share token held 99.98 USDC"
  for: [what, evidence-3, notes]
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
reviews:
- who: "skylenet:T-01a2d40e-ccd4-71be-b486-989a7b1a91db, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the paused teller has no mint right and an open route, the Safe and the two-day timelock can reopen it, and forged nTBILL would redeem 99.98 USDC."
  claims: "b1fa275b877efe46fa6de50e27c9d209a22d77a7b86ddb8f21e42d17d00ce660"
related: []
---

## What happens

This LayerZero teller minted nTBILL shares on messages from other chains, nothing paid in. One verifier signs them with ECDSA keys a quantum attacker forges. It is paused and its vault bars it from minting; a newer one mints nTBILL. If the guards reopen, forged shares take the vault's 99.98 USDC.

## Evidence

- [Its vault's authority](https://etherscan.io/address/0x0a4f939b5d51157c58ba053275eaf77a782b4996#readContract) no longer lets [the teller](https://etherscan.io/address/0x1492062b3ae7996c71f87a2b390b6b82afea0c59#readContract) mint, and the teller is paused; a message delivered to it is refused.
- A message from Plume's first chain needs one verifier, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, which counts ECDSA signatures.
- [The contract that replaced it](https://etherscan.io/address/0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12#readContract) may mint nTBILL, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The teller refuses every message while paused (CrossChainTellerBase.sol line 128), then a chain that is switched off, and then asks the vault to mint (MultiChainLayerZeroTellerWithMultiAssetSupport.sol line 73), which needs a role that its authority took away (no-mint-right, rolecap-enter). The route from Plume's first chain (eid 30318) is still on (route-open-30318, peer-30318), so the pause is the guard that stops a message today (refused).

Who can open it: the pause, the teller's owner, the Safe 0xa08a0dc4 (owner, authority-zero), which needs three of its six plain keys (safe-threshold, safe-owners, safe-owner-1 to 6) and has no module or guard (safe-no-module, safe-no-guard); the minting right, the vault's authority 0x0a4f939b, whose owner is the ProjectTimelock 0x8faacdc6 (give-back, give-back-stranger). That timelock waits at least two days (authority-owner-delay); the Safe 0xa08a0dc4 proposes what it does (timelock-proposer), and its executor role is open (timelock-executor-open). Both must act.

Where forged nTBILL would go if the guards reopen: the replacement NestVaultOFT 0x250c2d14 redeems nTBILL for USDC at once for a holder (redeem-open), paying from the share token's 99.98 USDC (redeem-pot). Its own card covers that route.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: the guards shut it, only the project's own administration can open them, and the contract that replaced it (0x250c2d14, card contract-250c2d14-dvn-mint) serves the same vault, so nobody is stranded.

### Checks

- eth_getCode at block 26,740,000: 14,012 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Sourcify for 0x1492062b3ae7996c71f87a2b390b6b82afea0c59: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the teller itself holds; the teller holds nothing, so `whose` stays empty. The share token's USDC is the holders' money.
- `value.basis` is `held` at $0, as on #7305.
- Forging it needs two keys of the one verifier on the route from Plume's first chain, once its guards open.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: filed as a dormant teller for #6611, after the census ruled such tellers LOW cards (a setter can give the minting right back).
- 2027-01-02: confirmed for #7414; the open route, the pause and mint-right setters read through the Safe and the timelock, where forged shares would go read, and the team named from the vault's name and Nest's own page.
