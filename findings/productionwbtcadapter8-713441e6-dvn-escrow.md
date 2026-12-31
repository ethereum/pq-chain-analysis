---
id: productionwbtcadapter8-713441e6-dvn-escrow
format: 2
title: 'WBTC lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x713441e6e7865ad91c3a89620dff1cdad49900a6"
  name: "ProductionWBTCAdapter8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x713441e6e7865ad91c3a89620dff1cdad49900a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8893335cb1d4638020c66a88c08726373f119169"
value:
  usd: 857952
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- id: adapter
  call: '0x713441e6e7865ad91c3a89620dff1cdad49900a6'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x713441e6e7865ad91c3a89620dff1cdad49900a6'
  fn: token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the adapter's token is WBTC
  for:
  - what
  - evidence-1
- id: held
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args: ['0x713441e6e7865ad91c3a89620dff1cdad49900a6']
  is: 1806939401
  says: the adapter holds 18.07 WBTC
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x713441e6e7865ad91c3a89620dff1cdad49900a6', 30465]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30465
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000713441e6e7865ad91c3a89620dff1cdad49900a60000000000000000000000000000000000000000000000000000000000007701'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4'
  says: the ULN config for endpoint 30465 needs 2 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x713441e6e7865ad91c3a89620dff1cdad49900a6']
  is: '0x8893335cb1d4638020c66a88c08726373f119169'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OFTAdapter._credit safeTransfers escrowed WBTC on lzReceive; node checks show 18.07 WBTC held and a 2-required plus 1-of-2-optional DVN config for eid 30465; delegate can reconfigure. PQ-5 fits."
  claims: "eb137209e8d6bea6b5ed09419e640e5d01b7403a53ae6d128e9d7d8f403f4f32"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-589dedbd-ecdsa-signer-quorum, dvn-3a4636e9-dvn-ecdsa-signers, dvn-58249a2e-dvn-ecdsa-signers, safe-8893335c-admin-owner-keys]
---

## What happens

This LayerZero adapter holds 18.07 WBTC and releases them on a verified cross-chain transfer. Its endpoint 30465 pathway needs 2 required DVNs plus 1 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x713441e6e7865ad91c3a89620dff1cdad49900a6#readContract) is an OFT adapter for WBTC and holds 18.07 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 1 of 2 optional DVNs for messages from endpoint 30465.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30465 (endpoint 30465), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x38027580, 0x589dedbd) and 1 of 2 optional DVNs (0x3a4636e9, 0x58249a2e), 5 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x8893335c can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x8893335cb1d4638020c66a88c08726373f119169
- Sourcify/Blockscout for 0x713441e6e7865ad91c3a89620dff1cdad49900a6: verified, name ProductionWBTCAdapter8
- value at block 26,588,000: 0.00 ETH + 1 priced token = $857,952
- Found from XATU traces: the endpoint called lzReceive on it, and it called WBTC.transfer in 38 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30465 only; owner() is 0x8893335cb1d4638020c66a88c08726373f119169.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
