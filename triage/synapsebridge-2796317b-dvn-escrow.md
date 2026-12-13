---
id: synapsebridge-2796317b-dvn-escrow
format: 2
title: "Synapse bridge releases its held tokens on forgeable DVN signatures"
status: candidate
severity: MEDIUM
justification: "Its only node-group member is a LayerZero adapter whose DVNs check ECDSA; the admin Safe can change that later."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2796317b0ff8538f253012862c06787adfb8ceb6"
  name: "SynapseBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2796317b0ff8538f253012862c06787adfb8ceb6#code
  proxy_of: "0x5b0000258c622551a1c7c45b9f860ef90200005b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7b3c1f09088bdc9f136178e170ac668c8ed095f2"
value:
  usd: 608414
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the adapter to post-quantum DVNs once they exist, or revoke its node-group role and pause withdrawals."
evidence_level: source
checks:
- id: withdraw-role
  source: '0x5b0000258c622551a1c7c45b9f860ef90200005b'
  file: SynapseBridge.sol
  line: 236
  has: require(hasRole(NODEGROUP_ROLE, msg.sender), "Caller is not a node group");
  says: withdraw runs only for a node-group member
  for:
  - what
  - evidence-1
- id: withdraw-pause
  source: '0x5b0000258c622551a1c7c45b9f860ef90200005b'
  file: SynapseBridge.sol
  line: 235
  has: ) external nonReentrant whenNotPaused {
  says: withdraw stops while the bridge is paused
  for:
  - notes
- id: withdraw-pay
  source: '0x5b0000258c622551a1c7c45b9f860ef90200005b'
  file: SynapseBridge.sol
  line: 262
  has: token.safeTransfer(to, amount.sub(fee));
  says: withdraw pays the named token from the bridge's balance to the named recipient
  for:
  - what
  - evidence-1
  - justification
- id: ng-count
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb5c00e6706c3d213edd70ff33717fac657eacc5fe161f07180cf1fcab13cc4cd'
  is: 1
  says: the node-group role has one member
  for:
  - what
  - evidence-1
  - justification
- id: ng-adapter
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb5c00e6706c3d213edd70ff33717fac657eacc5fe161f07180cf1fcab13cc4cd'
  - '0x5ba000bb06230e0582e111f08e1f2f2f200005ba'
  is: true
  says: that member is the LayerZero adapter 0x5ba000bb
  for:
  - what
  - evidence-1
  - justification
- id: adapter-withdraw
  source: '0x5ba000bb06230e0582e111f08e1f2f2f200005ba'
  file: src/SynapseBridgeAdapter.sol
  line: 145
  has: ISynapseBridge(cachedBridge).withdraw(to, token, amount, 0, guid);
  says: the adapter calls withdraw on a delivered LayerZero message
  for:
  - what
  - evidence-2
- id: dvn-ecdsa
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: a DVN the adapter requires recovers its signers with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: paused
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  is: 303964924409296262984
  says: the bridge holds about 304 WETH, bridged users' funds
  for:
  - what
  - whose
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  is: 120302563475
  says: and about 120,303 USDC
  for:
  - what
  - whose
  - evidence-3
- id: admin
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55'
  says: the role admin is the Safe 0x67f60b08, which also is the adapter's endpoint delegate
  for:
  - action
  - notes
- id: admin-count
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: it is the only role admin
  for:
  - action
  - notes
- id: ng-admin
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb5c00e6706c3d213edd70ff33717fac657eacc5fe161f07180cf1fcab13cc4cd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the role admin grants and revokes the node-group role
  for:
  - action
  - notes
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- synapsebridgeadapter-5ba000bb-dvn-escrow
---

## What happens

This Synapse bridge pays out held tokens when a node-group member calls withdraw. Its only member is a LayerZero adapter that calls withdraw on messages two ECDSA-checking DVNs verify, so forging those signer keys releases the bridge's tokens.

## Evidence

- The [bridge](https://etherscan.io/address/0x5b0000258c622551a1c7c45b9f860ef90200005b#code) pays the token and recipient a node-group member names; its one member is the [adapter](https://etherscan.io/address/0x5ba000bb06230e0582e111f08e1f2f2f200005ba#code).
- The adapter calls withdraw on a delivered message, and a DVN it requires recovers its [signers with ECDSA](https://etherscan.io/address/0x589dedbd617e0cbcb916a9223f4d1300c294236b#code).
- It holds about 304 [WETH](https://etherscan.io/token/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0x2796317b0ff8538f253012862c06787adfb8ceb6) and 120,303 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x2796317b0ff8538f253012862c06787adfb8ceb6).

## Reviewer notes

### Mechanism

SynapseBridge.withdraw is whenNotPaused and requires NODEGROUP_ROLE, then pays amount minus fee of the named token to the named recipient. The role has one member, the adapter 0x5ba000bb, whose LayerZero receive path calls withdraw on a delivered message; the adapter's card covers its DVN configuration. Forging the DVN signer keys delivers a message that withdraws a held token. The only default admin, the Safe 0x67f60b08, is the node-group role's admin and can revoke it.

### Checks

- eth_getCode at block 26,590,000: 2,004 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x5b0000258c622551a1c7c45b9f860ef90200005b
- EIP-1967 admin slot at block 26,590,000: 0x7b3c1f09088bdc9f136178e170ac668c8ed095f2
- Sourcify/Blockscout/Routescan for 0x2796317b0ff8538f253012862c06787adfb8ceb6: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x5b0000258c622551a1c7c45b9f860ef90200005b: verified, name SynapseBridge
- value at block 26,590,000: 5.61 ETH + 9 priced tokens = $608,414
- Node-group membership read at the block: one member, the adapter; no other account holds the role.
- value.usd counts the priced tokens only; the bridge also holds tokens the price table lacks.
- Rated MEDIUM like the adapter's card: the fix is a setting by the admin Safe or the adapter's delegate, once a post-quantum verifier exists.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
