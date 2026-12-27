---
id: contract-3d3158ea-schnorr-wallet-signer
format: 2
title: A smart wallet's Schnorr signer uses a key a quantum attacker could recover
status: confirmed
severity: MEDIUM
justification: Forging the stored key authorizes the wallet; its admin account can upgrade the implementation to fix it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03#code
  proxy_of: "0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb11b37a47b120beaed9b06910d951209d5cf80f1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade to a post-quantum signer from the admin account, and move the admin role off plain keys to post-quantum accounts.
evidence_level: bytecode
checks:
- id: curve-check
  bytecode: "0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  has: "fffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f8060078180"
  says: "the implementation checks a point (x, y) against the secp256k1 curve equation y^2 = x^3 + 7 mod p"
  for: [what, evidence-1, notes]
- id: ecrecover-gadget
  bytecode: "0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  has: "60015afa"
  says: "the code calls the ecrecover precompile (address 1) with all available gas"
  for: [what, evidence-1, notes]
- id: frost
  bytecode: "0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  has: "46524f5354"
  says: "the code carries the text FROST"
  for: [notes]
- id: eip1271
  selector: "0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  fn: "isValidSignature(bytes32,bytes)"
  says: "the wallet answers ERC-1271 signature checks"
  for: [what]
- id: key
  call: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  fn: PX()(uint256)
  is: 39834994416480151807156242934517675019244953997689478588736438783316429723980
  says: "the x coordinate of the wallet's key, public on chain"
  for: [what, justification, notes]
- id: impl-slot
  storage: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000bdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  says: "an EIP-1967 proxy pointing at the implementation above"
  for: [proxy_of, upgradeable]
- id: upgrade-fn
  selector: "0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85"
  fn: "upgradeToAndCall(address,bytes)"
  says: "the implementation has a UUPS upgrade function"
  for: [upgradeable, justification, action]
- id: admin-role
  call: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xb11b37a47b120beaed9b06910d951209d5cf80f1"]
  is: true
  says: "a plain account holds the admin role"
  for: [admin, justification, action, notes]
- id: admin-role-safe
  call: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x7e9799a28893a33e192285deed6a9cff043c36ec"]
  is: true
  says: "so does a Safe that one of its owners can use alone"
  for: [notes]
- id: safe-threshold
  call: "0x7e9799a28893a33e192285deed6a9cff043c36ec"
  fn: getThreshold()(uint256)
  is: 1
  says: "that Safe needs one signature"
  for: [notes]
- id: upgraded
  tx: "0x51ba69a48783fa56023ebcf4bd1c4082fb8bbac9fbaea0b74edfa818607e53d0"
  to: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  ok: true
  says: "the admin account upgraded the wallet to this implementation"
  for: [evidence-2, justification, action]
- id: admin-eoa
  code: "0xb11b37a47b120beaed9b06910d951209d5cf80f1"
  is: empty
  says: "the admin account that sent the upgrades is a plain key"
  for: [admin, action, notes]
- id: admin-upgrade
  call: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  data: "0x4f1ef286000000000000000000000000bdc1ab9f29af9fa03b03c9802dc2809b91e76b8500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb11b37a47b120beaed9b06910d951209d5cf80f1"
  is: "0x"
  says: "an upgrade sent by that account goes through at the block"
  for: [justification, action, evidence-2]
- id: admin-upgrade-control
  call: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  data: "0x4f1ef286000000000000000000000000bdc1ab9f29af9fa03b03c9802dc2809b91e76b8500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0xe2517d3f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000"
  says: "the same upgrade from an account without the admin role is refused"
  for: [justification, action]
- id: admin-role-third
  call: "0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3066fc3d1e2707843d52c77d433e529a74033b67"]
  is: true
  says: "a third account, a contract, also holds the admin role"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at block 26,720,000. The implementation holds the secp256k1 curve check and an ecrecover call, answers ERC-1271, and the wallet's key point is public (PX). The proxy is EIP-1967 with a UUPS upgradeToAndCall; the plain key 0xb11b37a4 holds the admin role, sent the upgrade to this implementation, and an upgrade from it succeeds at the block while one from another account reverts with AccessControlUnauthorizedAccount. The fix is a contract upgrade by one live team: MEDIUM for PQ-12 as one wallet. The action now also moves the admin role, a side authority that can replace the signer. Bytecode-level evidence matches evidence_level and the confirmed sister card."
  claims: "0f811d889276e3465f915567b2962545483ca82d6efda38a2ec44f36485cf2a1"
related: [contract-40a93f68-schnorr-wallet-signer]
---

## What happens

This wallet's signer is a secp256k1 public key, stored as a curve point, and it checks ERC-1271 signatures with a Schnorr verifier built from ecrecover. A quantum attacker who recovers the key's secret from the point could sign for this wallet. An admin account can upgrade the implementation.

## Evidence

- The [implementation](https://etherscan.io/address/0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85#code) checks the stored point against the curve equation `y^2 = x^3 + 7 mod p` and calls ecrecover to verify a Schnorr signature.
- [The admin account upgraded the wallet](https://etherscan.io/tx/0x51ba69a48783fa56023ebcf4bd1c4082fb8bbac9fbaea0b74edfa818607e53d0) to this implementation, so it can install another verifier.

## Reviewer notes

### Mechanism

The sister of 0x40a93f68 (contract-40a93f68-schnorr-wallet-signer), on the same implementation with a key of its own. initialize stores the point after the curve check; isValidSignature verifies a Schnorr signature against it with an ecrecover call. The implementation was replaced twice since that card was read (0x74ad27e3 at block 26,642,185, this one at 26,688,567); the curve check and the ecrecover call are still in the code.

Three accounts hold the admin role at the block: the plain key 0xb11b37a4, which sent every upgrade, a Safe that one owner can use alone, and the contract 0x3066fc3d. Each can upgrade the wallet, so a forged admin key takes it too.

### Checks

- Role holders from the wallet's RoleGranted and RoleRevoked logs since its creation (block 26,205,543), each checked with hasRole at block 26,720,000. An upgrade to the current implementation, sent by 0xb11b37a4, succeeds at the block; from another account it reverts with AccessControlUnauthorizedAccount.
- eth_getCode at block 26,720,000: 141 bytes
- EIP-1967 implementation slot at block 26,720,000: 0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,720,000: no answer
- Sourcify for 0x3d3158ea79a204aadb379f6a77fd3fd8fad5bc03: verified, name ParkERC1967Proxy
- Sourcify and Etherscan for 0xbdc1ab9f29af9fa03b03c9802dc2809b91e76b85: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- The wallet holds nothing at the block.
- Read from bytecode, storage and calls; the implementation has no verified source.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: confirmed for #5828 by skylenet: the admin's upgrade run at the block; the action now also moves the admin role. MEDIUM unchanged.
