---
id: layerzerotellerwithratelimiting-4de413a2-dvn-share-mint
format: 2
title: "Forged bridge messages mint dollar vault shares backed by other holders' money"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint shares that pay out; a timelock can switch verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  name: "LayerZeroTellerWithRateLimiting"
  project: etherfi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4de413a26fc24c3fc27cc983be70aa9c5c299387#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 32285
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Lower the receive limits, and require a verifier with post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  file: "src/base/Roles/CrossChain/CrossChainTellerWithGenericBridge.sol"
  line: 168
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "a delivered message mints shares to the account it names, and no asset comes in"
  for: [what, evidence-1]
- id: limit-code
  source: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  file: "src/base/Roles/CrossChain/Bridges/LayerZero/LayerZeroTellerWithRateLimiting.sol"
  line: 217
  has: "_checkAndUpdateInboundRateLimit(_origin.srcEid, message.uint256ToMessage().shareAmount);"
  says: "each source chain has its own limit on what may arrive"
  for: [what, notes]
- id: vault
  call: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  fn: vault()(address)
  is: "0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"
  says: "the vault whose shares it mints"
  for: [what, evidence-1]
- id: open
  call: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  fn: isPaused()(bool)
  is: false
  says: "the teller is not paused"
  for: [what]
- id: verifiers-30111
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004de413a26fc24c3fc27cc983be70aa9c5c299387000000000000000000000000000000000000000000000000000000000000759f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "messages from Optimism need four verifiers, all required, none optional"
  for: [what, evidence-2, justification]
- id: limit-30111
  call: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  fn: inboundRateLimits(uint32)(uint256,uint256,uint256,uint256)
  args: [30111]
  is: [22000000, 1798270163, 2000000000000, 14400]
  says: "from Optimism: used, last time, limit, and its window of 14,400 seconds"
  for: [evidence-2, notes]
- id: verifiers-30214
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004de413a26fc24c3fc27cc983be70aa9c5c2993870000000000000000000000000000000000000000000000000000000000007606"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "messages from Scroll need four verifiers, all required, none optional"
  for: [evidence-2, notes]
- id: limit-30214
  call: "0x4de413a26fc24c3fc27cc983be70aa9c5c299387"
  fn: inboundRateLimits(uint32)(uint256,uint256,uint256,uint256)
  args: [30214]
  is: [8754725604, 1779039659, 100000000000, 14400]
  says: "from Scroll: used, last time, limit, and its window of 14,400 seconds"
  for: [evidence-2, notes]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: quorum()(uint64)
  is: 1
  says: "signatures this verifier needs of its own signers"
  for: [notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: quorum()(uint64)
  is: 2
  says: "signatures this verifier needs of its own signers"
  for: [notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: quorum()(uint64)
  is: 2
  says: "signatures this verifier needs of its own signers"
  for: [notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: quorum()(uint64)
  is: 1
  says: "signatures this verifier needs of its own signers"
  for: [notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: quorum()(uint64)
  is: 1
  says: "signatures this verifier needs of its own signers"
  for: [notes]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"]
  is: 32296819060
  says: "the vault holds 32,296.82 USDC"
  for: [notes, whose]
- id: supply
  call: "0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"
  fn: totalSupply()(uint256)
  is: 15189585318795
  says: "shares that exist"
  for: [notes, whose]
- id: queue
  call: "0x38fc1ba73b7ed289955a07d9f11a85b6e388064a"
  data: "0xaa5a0ffd000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000e10000000000000000000000000000000000000000000000000000000000003f4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000"
  says: "the withdrawal queue is open for this asset, with a wait of one hour"
  for: [what, notes]
- id: ask
  call: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  fn: canCall(address,address,bytes4)(bool)
  args: ["0x1111111111111111111111111111111111111111", "0x38fc1ba73b7ed289955a07d9f11a85b6e388064a", "0x6bb3b476"]
  is: true
  says: "any account may ask the queue for a withdrawal"
  for: [what]
- id: settle-other
  call: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  fn: canCall(address,address,bytes4)(bool)
  args: ["0x1111111111111111111111111111111111111111", "0x92b10e02825986bac2375bdacafa3e89e3f612aa", "0x72faf4a4"]
  is: false
  says: "a holder cannot settle its own request here"
  for: [notes]
- id: settle-operator
  call: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  fn: canCall(address,address,bytes4)(bool)
  args: ["0xdb8345450b0e4d28514a1c18ee1110c417b5b0a2", "0x92b10e02825986bac2375bdacafa3e89e3f612aa", "0x5ff8a71f"]
  is: true
  says: "this operator account settles requests"
  for: [what, evidence-3]
- id: operator-key
  code: "0xdb8345450b0e4d28514a1c18ee1110c417b5b0a2"
  is: empty
  says: "the operator is a plain account, so its key can be recovered as well"
  for: [what, notes]
- id: operator-sent
  nonce: "0xdb8345450b0e4d28514a1c18ee1110c417b5b0a2"
  min: 1741
  says: "it has signed over a thousand transactions, so its public key is known"
  for: [what, notes]
- id: switch
  call: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  fn: canCall(address,address,bytes4)(bool)
  args: ["0xd829f278016b90fec735f9a12bf8b75e06102c89", "0x4de413a26fc24c3fc27cc983be70aa9c5c299387", "0xca5eb5e1"]
  is: true
  says: "the timelock may name who sets the verifiers"
  for: [justification, action]
- id: switch-other
  call: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  fn: canCall(address,address,bytes4)(bool)
  args: ["0x1111111111111111111111111111111111111111", "0x4de413a26fc24c3fc27cc983be70aa9c5c299387", "0xca5eb5e1"]
  is: false
  says: "another account may not"
  for: [notes]
- id: timelock-delay
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: getMinDelay()(uint256)
  is: 86400
  says: "the timelock waits one day"
  for: [justification, notes]
- id: timelock-proposer
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xcea8039076e35a825854c5c2f85659430b06ec96"]
  is: true
  says: "a Safe may propose there"
  for: [justification, notes]
- id: timelock-executor
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xcea8039076e35a825854c5c2f85659430b06ec96"]
  is: true
  says: "a Safe may execute there"
  for: [justification, notes]
- id: safe
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: getThreshold()(uint256)
  is: 4
  says: "that Safe needs four of its owners"
  for: [justification, notes]
- id: safe-owners
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: getOwners()(address[])
  is: ["0x95a2115018b84cfe0630c16cca277e1569a84bef", "0x4a4e996dd8f36dcf46b30a7f97877da922323eeb", "0x3de2da610996ea5a72b9af7cb8740cac48a9329f", "0x83954fbd07f8a868f4a72103e7bbcc8ec59cea1c", "0xe63794cf405678382764a4dec1e56c43b45605c9", "0x9eac7114d1a1eabc4732a886795cfd9e6e35843f"]
  says: "the Safe's 6 owners"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/90866e22cb246127b90edf5c7e47d6d6c8ea021f/share-minters/tellers-run.txt"
  says: "the runs: minted, worth, held, paid out, and what was refused"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/90866e22cb246127b90edf5c7e47d6d6c8ea021f/share-minters/Tellers.t.sol"
  says: "the test that made them"
  for: [evidence-3, notes]
- id: project
  call: "0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"
  fn: name()(string)
  is: "Ether.Fi Liquid USD"
  says: "the vault whose shares it mints is named Ether.Fi Liquid USD on chain"
  for: [project]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint path (line 178), 4 required DVNs on both routes, per-route limits, the plain-key operator that settles, the timelock's Safe and the vault's name all re-read; the pinned run pays out"
  claims: "22be9dfffc9472fa51c72c1a63ffcc56fe161dd4162edb92605e188cb602ba67"
related: []
---

## What happens

When LayerZero delivers a message from another chain, this contract mints shares of Liquid USD and takes nothing in. A quantum attacker who recovers the signer keys of the four verifiers mints shares; one operator key, forgeable too, settles the withdrawal after one hour.

## Evidence

- [_completeMessageReceive](https://etherscan.io/address/0x4de413a26fc24c3fc27cc983be70aa9c5c299387#code) mints shares of [the vault](https://etherscan.io/address/0x08c6f91e2b681faf5e17227f2a44c307b3c1364c) for each message delivered.
- [Its settings](https://etherscan.io/address/0x4de413a26fc24c3fc27cc983be70aa9c5c299387#readContract) need four verifiers on each of its 2 routes, and let in up to 2,100,000 shares in four hours.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/90866e22cb246127b90edf5c7e47d6d6c8ea021f/share-minters/tellers-run.txt), test keys in the verifiers' place mint 2,000,000 shares, and the forger is paid 32,293.59 USDC once the operator key signs.

## Reviewer notes

### Mechanism

lzReceive accepts a message that the endpoint delivers from the known sender of a source chain, checks the chain's own limit, and mints with vault.enter, which takes no asset. The shares have no lock. The withdrawal queue 0x38fc1ba7 then turns shares into USDC at the vault's rate: anyone may ask, and after one hour the operator account 0xdb834545 settles it. That account is a plain ECDSA key, so a quantum attacker signs that step as well, and the run includes it. That the operator could refuse is no protection.

What must be forged on the route run: four verifiers, six signer keys (0x06559ee3, 0x38027580, 0x589dedbd, 0xa59ba433). Each has its own card.

Three amounts:
- The vault holds 32,296.82 USDC itself; 15,189,585 shares exist. What else stands behind them was not added up here.
- The most a forger can mint in four hours: 2,000,000 shares over Optimism and 100,000 over Scroll. The limits are separate, so 2,100,000 shares in all. A run mints on every route in one block.
- The run on one route minted 2,000,000 shares, worth 2,389,882 USDC, and paid out 32,293.59 USDC.

Rating: the timelock 0xd829f278, run by a 4-of-6 Safe, may switch the verifiers, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 20,352 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x4de413a26fc24c3fc27cc983be70aa9c5c299387: verified, name LayerZeroTellerWithRateLimiting
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run paid out, by the escrow rule: what a forged message releases at the block. The vault pays only from USDC it holds, so a forger could come back when it is refilled.
- Refused in the runs: a message with one verifier missing, one from an unknown sender, and one above the limit.
- Not run: a sale of the shares on a market, and a pause by the team, which would stop deliveries.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by following who may mint the shares of vaults (#209); judgment, checks and runs written.
- 2026-12-30: #6563: the team set to etherfi, from the vault's own on-chain name (check project).
- 2026-12-30: #6563: confirmed by a second reader (not the finder): every fact and check re-read at the block; the verifier settings, limits, withdrawal steps and who switches the verifiers hold; MEDIUM stands.
