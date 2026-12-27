---
id: oftlockboxbridge-73c0ca08-dvn-escrow
format: 2
title: 'ALCX lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9"
value:
  usd: 0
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
  call: '0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de'
  fn: token()(address)
  is: '0xdbdb4d16eda451d0503b854cf79d55697f90c8df'
  says: the adapter's token is ALCX
  for:
  - what
  - evidence-1
- id: held
  call: '0xdbdb4d16eda451d0503b854cf79d55697f90c8df'
  fn: balanceOf(address)(uint256)
  args: ['0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de']
  is: 13866178683000000000000
  says: the adapter holds 13,866 ALCX
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000073c0ca080a6a22d54f0f36f057aa0b4057ac18de000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for Optimism needs 0 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de']
  is: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show 0 required plus 2-of-3 optional ECDSA-quorum DVNs for eid 30111; the adapter's _credit (OFTLockboxBridge.sol:122-133) transfers ALCX held (13,866) to the recipient on verified lzReceive."
  claims: "afa88e7cbda143a3041a7ff5d22fca74c8b19972ec3fc6f536e733652b5972d1"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds, the name and code facts included: the code is a Similar Match on Etherscan, so code: bytecode is right."
  claims: "066fce86692ec7e578a6fb75fb0287bbf6a4bf7a81180abda0d173077c254d22"
related:
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 13,866 ALCX and releases them on a verified cross-chain transfer. Its Optimism pathway needs 0 required DVNs plus 2 of 3 optional DVNs; all 3 optional DVNs check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de#readContract) is an OFT adapter for ALCX and holds 13,866 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 0 required DVNs plus 2 of 3 optional DVNs for messages from Optimism.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30111 (Optimism), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires no DVNs and 2 of 3 optional DVNs (0x373a6e5c, 0x589dedbd, 0xa59ba433), 5 confirmations. All 3 optional DVNs have cards showing ECDSA signer quorums; forging enough signer keys of 2 of them verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x9e2b6378 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 13,160 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,588,000: 0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9
- Etherscan shows source for 0x73c0ca080a6a22d54f0f36f057aa0b4057ac18de only as a Similar Match of 0xe0d147f23906a723ae1c10753e84a486a7795471 (OFTLockboxBridge), so this address has no verified source of its own.
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called ALCX.transfer in 64 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30111 only; owner() is 0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes; no DVN is required, and all three optional DVNs have a confirmed ECDSA-quorum card, matched by contract address, so the threshold of 2 is met. Corrected the 'what' sentence and the Mechanism, which counted only required DVNs (none here) and so said that 0 DVNs check ECDSA keys. Other pathways are outside this claim, so the question is closed.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
