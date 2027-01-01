---
id: synapsebridge-2796317b-dvn-escrow
format: 2
title: "Synapse bridge releases its held tokens on forgeable DVN signatures"
status: confirmed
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
- id: g-cfg-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  fn: getAppUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args:
  - '0x5ba000bb06230e0582e111f08e1f2f2f200005ba'
  - '30102'
  is:
  - 100
  - 2
  - 0
  - 0
  - - '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
    - '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  - []
  says: the adapter's own config for BNB Chain requires the two DVNs and no optional ones
  for:
  - what
  - notes
- id: g-cfg-30359
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  fn: getAppUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args:
  - '0x5ba000bb06230e0582e111f08e1f2f2f200005ba'
  - '30359'
  is:
  - 100
  - 2
  - 0
  - 0
  - - '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
    - '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  - []
  says: the same for eid 30359, the one peer at another address
  for:
  - notes
- id: g-quorum-589
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: DVN 0x589dedbd needs 2 signatures
  for:
  - what
  - justification
- id: g-size-589
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signerSize()(uint256)
  is: 3
  says: of its 3 signers
  for:
  - what
- id: g-quorum-a59
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: DVN 0xa59ba433 needs 1 signature
  for:
  - what
  - justification
- id: g-size-a59
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signerSize()(uint256)
  is: 2
  says: of its 2 signers
  for:
  - what
- id: g-admin-threshold
  call: '0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe 0x67f60b08 needs 2 signatures
  for:
  - notes
- id: g-delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x5ba000bb06230e0582e111f08e1f2f2f200005ba'
  is: '0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55'
  says: the same Safe is the adapter's endpoint delegate, which sets its DVNs
  for:
  - notes
- id: g-adapter-owner
  call: '0x5ba000bb06230e0582e111f08e1f2f2f200005ba'
  fn: owner()(address)
  is: '0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55'
  says: and owns the adapter
  for:
  - notes
- id: g-gov-count
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x71840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1'
  is: 2
  says: two accounts hold the governance role, which pauses the bridge
  for:
  - notes
- id: g-gov-eoa
  call: '0x2796317b0ff8538f253012862c06787adfb8ceb6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x71840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1'
  - '0xa31c04bfd3545e6d00a80573a0b009f7557d958d'
  is: true
  says: one of them is 0xa31c04bf
  for:
  - notes
- id: g-gov-eoa-code
  code: '0xa31c04bfd3545e6d00a80573a0b009f7557d958d'
  is: empty
  says: an account without code, so one key can pause withdrawals
  for:
  - notes
- id: g-pause-fn
  source: '0x5b0000258c622551a1c7c45b9f860ef90200005b'
  file: SynapseBridge.sol
  lines:
  - 177
  - 178
  has: function pause() external { require(hasRole(GOVERNANCE_ROLE, msg.sender), "Not governance");
  says: the governance role pauses the bridge
  for:
  - notes
- id: g-proxyadmin-owner
  call: '0x7b3c1f09088bdc9f136178e170ac668c8ed095f2'
  fn: owner()(address)
  is: '0x647489df0673e17db3163c47d5233ebb6f5cac70'
  says: the bridge's proxy admin is owned by 0x647489df
  for:
  - notes
- id: g-timelock-delay
  call: '0x647489df0673e17db3163c47d5233ebb6f5cac70'
  fn: getMinDelay()(uint256)
  is: 180
  says: a timelock with a three-minute delay
  for:
  - notes
- id: holds-gohm
  call: "0x0ab87046fbb341d058f17cbc4c1133f25a20a52f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2796317b0ff8538f253012862c06787adfb8ceb6"]
  is: "852589220585750105579"
  says: "the bridge holds 852.6 gOHM"
  for: [evidence-3, notes]
- id: holds-nusd
  call: "0x1b84765de8b7566e4ceaf4d0fd3c5af52d3dde4f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2796317b0ff8538f253012862c06787adfb8ceb6"]
  is: "1845696077107857865748727"
  says: "the bridge holds 1,845,696 nUSD"
  for: [evidence-3, notes]
- id: pays-gohm
  call: "0x2796317b0ff8538f253012862c06787adfb8ceb6"
  data: "0x1cf5f07f000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000ab87046fbb341d058f17cbc4c1133f25a20a52f00000000000000000000000000000000000000000000002e380d62e954cb8deb0000000000000000000000000000000000000000000000000000000000000000abababababababababababababababababababababababababababababababab"
  from: "0x5ba000bb06230e0582e111f08e1f2f2f200005ba"
  is: "0x"
  says: "a withdraw call from the adapter pays all the gOHM to anyone"
  for: [evidence-3, notes]
- id: pays-nusd
  call: "0x2796317b0ff8538f253012862c06787adfb8ceb6"
  data: "0x1cf5f07f000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000001b84765de8b7566e4ceaf4d0fd3c5af52d3dde4f0000000000000000000000000000000000000000000186d762840cacbc7ab0f70000000000000000000000000000000000000000000000000000000000000000abababababababababababababababababababababababababababababababab"
  from: "0x5ba000bb06230e0582e111f08e1f2f2f200005ba"
  is: "0x"
  says: "and all the nUSD"
  for: [evidence-3, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show withdraw needs NODEGROUP_ROLE, held by one adapter whose 17 pathways require two ECDSA DVNs (quorum 2 and 1); withdraw pays held WETH and USDC; not paused."
  claims: "987afd43d48e592f79def4e70cb91ea5d0f4901db14ab365c124c7784833dd63"
- who: "skylenet:T-01a2d0ac-c4d9-763e-8797-cb2b059ba4d8, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: withdraw needs the adapter's node-group role, its DVNs recover ECDSA signers, and the bridge holds and pays out 852.6 gOHM and 1,845,696 nUSD."
  claims: "5cc17066418b49b4c7b2436d0e0490c5d58835972af367486e1cd4cb2f6d0c19"
related:
- synapsebridgeadapter-5ba000bb-dvn-escrow
---

## What happens

This Synapse bridge pays out held tokens when a node-group member calls withdraw. Its only member is a LayerZero adapter that calls withdraw on messages two ECDSA-checking DVNs verify, needing 2 of 3 signers of one and 1 of 2 of the other, so forging those keys releases the bridge's tokens.

## Evidence

- The [bridge](https://etherscan.io/address/0x5b0000258c622551a1c7c45b9f860ef90200005b#code) pays the token and recipient a node-group member names; its one member is the [adapter](https://etherscan.io/address/0x5ba000bb06230e0582e111f08e1f2f2f200005ba#code).
- The adapter calls withdraw on a delivered message, and a DVN it requires recovers its [signers with ECDSA](https://etherscan.io/address/0x589dedbd617e0cbcb916a9223f4d1300c294236b#code).
- It holds 852.6 [gOHM](https://etherscan.io/token/0x0ab87046fbb341d058f17cbc4c1133f25a20a52f?a=0x2796317b0ff8538f253012862c06787adfb8ceb6), 1,845,696 [nUSD](https://etherscan.io/token/0x1b84765de8b7566e4ceaf4d0fd3c5af52d3dde4f?a=0x2796317b0ff8538f253012862c06787adfb8ceb6), 304 [WETH](https://etherscan.io/token/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0x2796317b0ff8538f253012862c06787adfb8ceb6) and 120,303 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x2796317b0ff8538f253012862c06787adfb8ceb6).

## Reviewer notes

### Mechanism

SynapseBridge.withdraw is whenNotPaused and requires NODEGROUP_ROLE, then pays amount minus fee of the named token to the named recipient. The role has one member, the adapter 0x5ba000bb, whose LayerZero receive path calls withdraw on a delivered message; the adapter's card covers its DVN configuration. Forging the DVN signer keys delivers a message that withdraws a held token. The only default admin, the Safe 0x67f60b08, is the node-group role's admin and can revoke it. All 17 peers' pathways use the adapter's own config: these two DVNs required, none optional, so LayerZero's defaults do not apply (checks g-cfg-*). Guards: no cap on withdraw; the governance role, which includes 0xa31c04bf, an account without code, can pause it; the Safe (2 of 3) is the adapter's owner and delegate; a timelock with a three-minute delay owns the proxy admin. The path is live.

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
- The gOHM was worth about $3.0M and the nUSD $1.8M at block 26,738,500, by DefiLlama's prices, which no check re-runs.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read all 17 peers' DVN configs, the DVN quorums, and the guards (governance, pause, delegate, proxy admin); checks g-* added. Confirmed.
- 2026-12-31: the gOHM and the nUSD it holds named (#209).
