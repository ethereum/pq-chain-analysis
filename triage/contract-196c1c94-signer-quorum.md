---
id: contract-196c1c94-signer-quorum
format: 2
title: "Old bridge pays ETH on three fixed peers' forgeable ECDSA signatures"
status: candidate
severity: CRITICAL
justification: "Three forged keys empty the bridge; nobody can change its code or its peers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 72
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the peers pay out what is left; the contract itself cannot be fixed."
evidence_level: bytecode
checks:
- id: "sel-withdraw"
  selector: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  fn: "withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)"
  says: "the runtime code has the withdraw selector, the function that pays out ETH and tokens"
  for:
  - what
  - evidence-1
- id: "peer-check"
  bytecode: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  has: "6040016000205460ff161515600114"
  says: "a recovered address counts only when its entry in the peers mapping is 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "peers-count"
  storage: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3"
  for:
  - what
  - evidence-1
  - justification
- id: "peer-1"
  storage: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  slot: "0x314f29690b4cbfa13111c963b8d768e2e05d1986008cdbe190210c02ca04be38"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x02179c40 is marked as a peer"
  for:
  - what
- id: "peer-2"
  storage: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  slot: "0x1de92cf1c073a7e3772d1a23008b109843c439c631dbd6a4899563396393b298"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x3d655228 is marked as a peer"
  for:
  - what
- id: "peer-3"
  storage: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  slot: "0x5bed244cef4f7602bde39701d517fa41531dc933bb71b55d9c2f7abc054849db"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xf0e85920 is marked as a peer"
  for:
  - what
- id: "peer-write"
  bytecode: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  has: "600160a060020a03166000908152600160208190526040909120805460ff191682179055"
  says: "the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer"
  for:
  - evidence-3
  - justification
- id: "flag"
  storage: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the adding-disabled flag in slot 8 is set"
  for:
  - evidence-3
  - justification
- id: "flag-write"
  bytecode: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  has: "6008805460ff19166001179055"
  says: "the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it"
  for:
  - evidence-3
- id: "addpeer-closed"
  call: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  fn: "addPeer(address)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  reverts: true
  says: "addPeer reverts even for the owner now that adding is disabled"
  for:
  - evidence-3
  - justification
- id: "owner"
  storage: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  slot: "0x0"
  is: "0x000000000000000000000000180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  says: "the owner in slot 0, which may only add tokens now"
  for:
  - notes
- id: "live"
  call: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000096cb51dfd06d9001f83557c65207c2ed126e0665abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000008d9903369728ca2cc719063ea83523988587810e0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000347d7316d90eef448f245e2177d771c0df05ff8354879d456bbf2aa76faecdd08d5d77dee31b4d0329840635100f9666fb50682129f892bf8eefb6ce730bd14e2f5c906376d3139d130bdc3e52c00fb664a0cddc882465d8945d695dc4d84431c0000000000000000000000000000000000000000000000000000000000000003632f1c8ad2bc26fef6167281ea02c0aa96b4275d31ed346ebd326412ce282f1f042a8def0d530ba8891c33ce3b6f4e67673b2de419af6dc7897460e0ee08423901c2de6c4eac59c916718ca6960c0ff4720a8f0f5929fcd967ec34a7d14d0e91"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x"
  override: {"0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24": {"stateDiff": {"0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them"
  for:
  - what
  - evidence-1
- id: "deployed"
  call: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000096cb51dfd06d9001f83557c65207c2ed126e0665abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000008d9903369728ca2cc719063ea83523988587810e0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000347d7316d90eef448f245e2177d771c0df05ff8354879d456bbf2aa76faecdd08d5d77dee31b4d0329840635100f9666fb50682129f892bf8eefb6ce730bd14e2f5c906376d3139d130bdc3e52c00fb664a0cddc882465d8945d695dc4d84431c0000000000000000000000000000000000000000000000000000000000000003632f1c8ad2bc26fef6167281ea02c0aa96b4275d31ed346ebd326412ce282f1f042a8def0d530ba8891c33ce3b6f4e67673b2de419af6dc7897460e0ee08423901c2de6c4eac59c916718ca6960c0ff4720a8f0f5929fcd967ec34a7d14d0e91"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "the same withdrawal reverts with the deployed peers"
  for:
  - evidence-1
- id: "paid"
  tx: "0xb10f7b7b78f61de86f585d736abca0d843ab1545733515b9b94d52504c425f97"
  to: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  ok: true
  says: "a withdrawal signed by the peers paid out 0.0001 ETH in 2018"
  for:
  - evidence-2
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"]
  is: "45884706654546455"
  says: "the contract holds 0.0459 ETH"
  for:
  - what
- id: "no1271"
  bytecode: "0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24"
  has: "1626ba7e"
  absent: true
  says: "no ERC-1271 selector in the runtime code"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-196c1c94-fixed-peers
---

## What happens

This bridge from 2018 pays out ETH and tokens when all three of its peers sign the withdrawal with ECDSA. A quantum attacker who derives the three keys can withdraw what it holds. No function changes the peers any more.

## Evidence

- [The code](https://etherscan.io/address/0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24#code) recovers each signature with ecrecover and counts only its stored peers; with three peers, all three must sign.
- [A withdrawal](https://etherscan.io/tx/0xb10f7b7b78f61de86f585d736abca0d843ab1545733515b9b94d52504c425f97) signed by the peers paid out in 2018.
- The owner [switched off](https://etherscan.io/address/0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24) adding peers, and nothing in the code removes one.

## Reviewer notes

### Mechanism

Unverified. withdraw (0xeea29e3e) requires the adding-disabled flag and an unspent id, recovers each signature over (token, amount, to, id, from) and needs peersCount - (peersCount - 1) / 3 of them, three. It then pays. Anyone submits; a registered relay can pay only the recipients on its own list, any other sender address is free. The contract isn't a proxy and the owner can only add tokens. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and nothing shows that the signers still sign.

### Checks

- eth_getCode at block 26,700,000: 3,405 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x196c1c94f0aeadcd90d84dc07fe4a6f38fe69d24: not verified
- value at block 26,700,000: 0.05 ETH + 0 priced tokens = $72
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
