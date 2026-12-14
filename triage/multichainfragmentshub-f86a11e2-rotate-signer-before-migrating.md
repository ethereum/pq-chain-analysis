---
id: multichainfragmentshub-f86a11e2-rotate-signer-before-migrating
format: 2
title: Hub proxy stops checking owner signatures if the owner takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner's account holds only an EIP-7702 delegation, which still verifies; real code would stop it until replaced.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf86a11e2fa4e71f6351091250cf1d02487783c19"
  name: "MultiChainFragmentsHub"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf86a11e2fa4e71f6351091250cf1d02487783c19#code
  proxy_of: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the owner's account takes real code, move the owner role by transferOwnership and acceptOwnership.
evidence_level: source
checks:
- id: impl
  storage: "0xf86a11e2fa4e71f6351091250cf1d02487783c19"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000e5db1a5b74222631892fbde85f185c01f199d058"
  says: the proxy runs the MultiChainFragmentsHub implementation
  for: [what, evidence-1]
- id: owner
  call: "0xf86a11e2fa4e71f6351091250cf1d02487783c19"
  fn: owner()(address)
  is: "0x00000000000000000000000082f8e33a12bacc50e89a0da1ec8e39d71417f364"
  says: the stored owner that signatures must recover to is this account
  for: [what, evidence-2]
- id: ownercode
  code: "0x82f8e33a12bacc50e89a0da1ec8e39d71417f364"
  is: delegation
  says: the owner's account holds only an EIP-7702 delegation, which still verifies, not real contract code
  for: [what, justification, evidence-2]
- id: recover
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 796
  has: _recover(hash, signature) == _s().owner
  says: a 65-byte signature is valid only if it recovers to the stored owner; no call to the owner
  for: [what, evidence-1, justification]
- id: ecrecover
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 808
  has: return ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 branch for an owner with code
  for: [what, justification]
- id: owner-direct
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 446
  has: require(msg.sender == _s().owner, "Not owner");
  says: owner-only functions test the caller, so an owner that still signs acts by direct call
  for: [action, notes]
- id: rotate
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 613
  has: $.owner = msg.sender;
  says: acceptOwnership makes the pending owner the new owner, a direct call
  for: [action]
- id: upgrade
  selector: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  fn: proxiableUUID()
  says: the implementation has the UUPS marker function, so the code is an upgradeable-proxy implementation
  for: [upgradeable]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [justification]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- multichainfragmentshub-e5db1a5b-rotate-signer-before-migrating
---

## What happens

This proxy runs the hub code, whose signature check accepts a 65-byte signature only when it recovers to the stored owner. The owner's account holds an EIP-7702 delegation today, which still verifies; if it takes real code, owner signatures stop until the owner role moves.

## Evidence

- The [verified code](https://etherscan.io/address/0xe5db1a5b74222631892fbde85f185c01f199d058#code) compares the recovered address with the stored owner in `isValidSignature`, and this proxy runs it.
- [The proxy](https://etherscan.io/address/0xf86a11e2fa4e71f6351091250cf1d02487783c19) reads its owner as 0x82f8E33A, an account whose code is only an EIP-7702 delegation, at block 26,590,000.

## Reviewer notes

### Mechanism

Checks recover, ecrecover: the proxy runs the hub implementation (impl), whose owner path is a plain precompile recovery compared with the stored owner. At the proxy that owner reads 0x82f8E33A (owner), an account whose code is the EIP-7702 delegation indicator 0xef0100 pointing at 0x63c0c19a (ownercode) — a delegation still verifies, and the account keeps its key. Under EIP-8151, real code on that account would stop the verification until the owner role moves: owner-only calls and ownership transfer test the caller, so the owner can move the role by direct call (owner-direct, rotate). The proxy delegatecalled the implementation at blocks 26,485,887 to 26,486,024, shortly after deployment (Blockscout internal transactions).

### Checks

- The EIP-1967 slot holds the implementation (impl); the proxy is verified as MultiChainFragmentsHubProxy and the implementation as MultiChainFragmentsHub.
- The owner reads 0x82f8E33A and that account's code is only a delegation (owner, ownercode).
- The signature check, the owner gate and the rotation are read from the implementation's verified source (recover, ecrecover, owner-direct, rotate).
- Not read: what relies on the hub's signatures; the notice does not depend on it.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: filed as the proxy's card while settling triage/multichainfragmentshub-e5db1a5b-rotate-signer-before-migrating (task #2434): the implementation slot names this proxy and the owner reads a 7702-delegated key (parithosh:01a25f3a-cd7a).

### Questions
