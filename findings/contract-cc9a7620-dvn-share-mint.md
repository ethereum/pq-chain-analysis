---
id: contract-cc9a7620-dvn-share-mint
format: 2
title: "Forged bridge messages could mint ether.fi dollar shares once a route reopens"
status: confirmed
severity: MEDIUM
justification: "Shut today, but holders on other chains have no way back, so it's rated as open; no verifier resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  name:
  project: etherfi
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcc9a7620d0358a521a068b444846e3d5debea8fa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep both routes shut until a verifier checks post-quantum signatures, and give holders on other chains another way out."
evidence_level: executed
checks:
- id: mint
  source: "0x6ee3aaccf9f2321e49063c4f8da775ddbd407268"
  file: "LayerZeroTellerWithRateLimiting.sol"
  line: 5162
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "a delivered message mints shares to the account it names, and no asset comes in"
  for: [what, evidence-1, justification]
- id: allow
  source: "0x6ee3aaccf9f2321e49063c4f8da775ddbd407268"
  file: "LayerZeroTellerWithRateLimiting.sol"
  line: 5394
  has: "if (!source.allowMessagesFrom) revert LayerZeroTeller__MessagesNotAllowedFrom(_origin.srcEid);"
  says: "a message from a chain that is switched off is refused"
  for: [what, evidence-2, notes]
- id: limit-code
  source: "0x6ee3aaccf9f2321e49063c4f8da775ddbd407268"
  file: "LayerZeroTellerWithRateLimiting.sol"
  line: 5396
  has: "_checkAndUpdateInboundRateLimit(_origin.srcEid, message.uint256ToMessage().shareAmount);"
  says: "each source chain has its own limit on what may arrive"
  for: [notes]
- id: pay-out
  source: "0x6ee3aaccf9f2321e49063c4f8da775ddbd407268"
  file: "LayerZeroTellerWithRateLimiting.sol"
  line: 4929
  has: "vault.exit(to, withdrawAsset, assetsOut, msg.sender, shareAmount);"
  says: "bulkWithdraw burns the caller's shares and pays the vault's asset at once"
  for: [what, notes]
- id: same-code
  bytecode: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  has: "1f60e41b815260040160405180910390fd5b505050505050565b5f825f190484118302158202613421575f80fd5b5091020490565b5f80806134358642614aaa"
  says: "64 bytes of the cited code are in this one; the whole comparison is in the notes"
  for: [evidence-1, notes]
- id: vault
  call: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  fn: "vault()(address)"
  is: "0x939778d83b46b456224a33fb59630b11dec56663"
  says: "the vault whose shares it mints"
  for: [what, evidence-1]
- id: project
  call: "0x939778d83b46b456224a33fb59630b11dec56663"
  fn: "name()(string)"
  is: "ether.fi USD"
  says: "the vault whose shares it mints is named ether.fi USD on chain"
  for: [project, what]
- id: shut-30111
  call: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30111]
  is: [false, false, 200000]
  says: "messages from and to Optimism are switched off"
  for: [what, evidence-2, justification, notes]
- id: shut-30214
  call: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30214]
  is: [false, false, 200000]
  says: "messages from and to Scroll are switched off"
  for: [what, evidence-2, justification, notes]
- id: verifiers-30111
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000cc9a7620d0358a521a068b444846e3d5debea8fa000000000000000000000000000000000000000000000000000000000000759f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "messages from Optimism need four verifiers, all required, none optional"
  for: [what, evidence-3, justification, notes]
- id: limit-30111
  call: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  fn: "inboundRateLimits(uint32)(uint256,uint256,uint256,uint256)"
  args: [30111]
  is: [500000000000000000, 1786470611, 2000000000000000000000000, 14400]
  says: "from Optimism: used, last time, the limit of 2,000,000 shares, and its window of four hours"
  for: [evidence-3, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own signers"
  for: [justification, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own signers"
  for: [justification, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own signers"
  for: [justification, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own signers"
  for: [justification, notes]
- id: authority
  call: "0xcc9a7620d0358a521a068b444846e3d5debea8fa"
  fn: "authority()(address)"
  is: "0x83da0eabc45b14bbfaec94a1f4de0901db6b9633"
  says: "the contract that says who may call what here"
  for: [notes]
- id: reopen
  call: "0x83da0eabc45b14bbfaec94a1f4de0901db6b9633"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xcea8039076e35a825854c5c2f85659430b06ec96", "0xcc9a7620d0358a521a068b444846e3d5debea8fa", "0x202eac57"]
  is: true
  says: "a Safe may let messages in again"
  for: [what, evidence-2, action, notes]
- id: reopen-other
  call: "0x83da0eabc45b14bbfaec94a1f4de0901db6b9633"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0xcc9a7620d0358a521a068b444846e3d5debea8fa", "0x202eac57"]
  is: false
  says: "another account may not"
  for: [notes]
- id: switch
  call: "0x83da0eabc45b14bbfaec94a1f4de0901db6b9633"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xcea8039076e35a825854c5c2f85659430b06ec96", "0xcc9a7620d0358a521a068b444846e3d5debea8fa", "0xca5eb5e1"]
  is: true
  says: "the same Safe may name who sets the verifiers"
  for: [justification, action, notes]
- id: no-delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xcc9a7620d0358a521a068b444846e3d5debea8fa"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set on LayerZero's endpoint, so the Safe names one before any verifier changes"
  for: [justification, action, notes]
- id: authority-owner
  call: "0x83da0eabc45b14bbfaec94a1f4de0901db6b9633"
  fn: "owner()(address)"
  is: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  says: "the same Safe owns the contract that says who may call what"
  for: [notes]
- id: safe-no-module
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has no module"
  for: [notes]
- id: safe-no-guard
  storage: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "and no guard, so nothing delays what four owners sign"
  for: [notes]
- id: redeem
  call: "0x83da0eabc45b14bbfaec94a1f4de0901db6b9633"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0xcc9a7620d0358a521a068b444846e3d5debea8fa", "0x3e64ce99"]
  is: true
  says: "any holder may redeem shares here"
  for: [what, notes]
- id: safe
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that Safe needs four of its owners"
  for: [evidence-2, notes]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x939778d83b46b456224a33fb59630b11dec56663"]
  is: 148282151738
  says: "the vault holds 148,282 USDC"
  for: [what, evidence-3, notes]
- id: supply
  call: "0x939778d83b46b456224a33fb59630b11dec56663"
  fn: "totalSupply()(uint256)"
  is: 138959687455866788247130
  says: "138,960 shares exist on Ethereum"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0f77aa6fb0d417562d98fb1310bf32a8167a1d0b/share-minters/eusd-run.txt"
  says: "the runs: refused today, minted and paid once the Safe lets messages in, and what is refused then"
  for: [what, evidence-3, justification, notes]
- id: other-chains
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0f77aa6fb0d417562d98fb1310bf32a8167a1d0b/share-minters/README.md"
  says: "shares left on the other chains, read from their own nodes"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: switch: canCall(Safe, teller, 0xca5eb5e1=setDelegate, requiresAuth -> endpoint.setDelegate, line 3531) true; reopen=allowMessagesFromChain; eusd-run.txt mints 2,000,000 and pays 148,282 USDC"
  claims: "dfdff8735b25f0a12ffc13a44250c8ac7f171b4cd98a3c6027fbf78e1b8ea676"
related: []
---

## What happens

This contract mints shares of ether.fi USD when LayerZero delivers a message from another chain, and takes nothing in. The team has shut both its routes. If one reopens, an attacker who recovers six keys of four verifiers mints shares and redeems them at once, for all 148,282 USDC of the vault.

## Evidence

- [The code](https://etherscan.io/address/0x6ee3aaccf9f2321e49063c4f8da775ddbd407268#code), which this address shares with a verified sister contract, mints shares of [the vault](https://etherscan.io/address/0x939778d83b46b456224a33fb59630b11dec56663) for each message delivered.
- [Its settings](https://etherscan.io/address/0xcc9a7620d0358a521a068b444846e3d5debea8fa#readContract) refuse messages from Optimism and Scroll. [A Safe](https://etherscan.io/address/0xcea8039076e35a825854c5c2f85659430b06ec96) that needs four owners can let them in again in one call.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0f77aa6fb0d417562d98fb1310bf32a8167a1d0b/share-minters/eusd-run.txt), the Safe does so, test keys in the verifiers' place mint 2,000,000 shares, and the forger is paid 148,282 USDC.

## Reviewer notes

### Mechanism

lzReceive accepts a message that the endpoint delivers from the known sender of a source chain. It refuses a chain that is switched off, checks that chain's limit, and mints with vault.enter, which takes no asset. Any holder then calls bulkWithdraw here, which burns shares and pays USDC in the same transaction.

What must be forged from Optimism: four verifiers, six signer keys (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433). Scroll needs the same four, with a limit of 200 shares.

No delegate is set on LayerZero's endpoint (no-delegate). The Safe, which also owns the authority (authority-owner), names one in one call (switch), and that delegate sets the verifiers. The Safe has no module or guard, so no delay stands in the way (safe-no-module, safe-no-guard).

Rating: both routes are shut, at block 26,006,950, and the Safe can reopen them. About 129,000 shares are left on Optimism, where messages to Ethereum are stopped too, so keeping the routes shut strands their holders. So it is rated as open, as the other shut minters are. The Safe can switch the verifiers, but none checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 20,173 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xcc9a7620d0358a521a068b444846e3d5debea8fa: not verified; Etherscan shows only a Similar Match of 0x6ee3aaccf9f2321e49063c4f8da775ddbd407268, a lead
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- The runtime code was compared byte by byte with 0x6ee3aaccf9f2321e49063c4f8da775ddbd407268, whose source is verified. Both have 20,173 bytes, and they differ only where the constructor wrote the vault, the accountant and the size of one share. So its source is cited.
- `value.usd` is 0: a forged message releases nothing while the routes are shut.
- Refused in the runs: today, a message with all four verifiers forged, on both routes; once open, one with a verifier missing and one above the limit; and a stranger who tries to open a route.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: judgment, checks and runs written for #6611, from skylenet's reading of who may set the verifiers.
- 2027-01-01: confirmed at MEDIUM; the Safe can switch the verifiers, so the minter ruling's HIGH row doesn't apply (#7322).
