---
id: multichainfragmentshub-e5db1a5b-rotate-signer-before-migrating
format: 2
title: Hub code accepts owner signatures only from a plain owner key
status: candidate
severity: INFORMATIONAL
justification: Owner signatures stop validating once the owner takes real code; a rotation by direct call fixes it, so a notice only.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  name: MultiChainFragmentsHub
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5db1a5b74222631892fbde85f185c01f199d058#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Move the owner role by transferOwnership and acceptOwnership before its account takes real code.
evidence_level: source
checks:
- id: name
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 348
  has: contract MultiChainFragmentsHub
  says: the verified contract names itself MultiChainFragmentsHub
  for: [name]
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
- id: passkey
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 799
  has: verifyPasskey(abi.encodePacked(hash), a)
  says: any other signature length is checked as a WebAuthn assertion against the registered passkey, not the owner
  for: [notes]
- id: ctor
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 457
  has: _s().initialized = true;
  says: the constructor marks this code as initialized in its own storage
  for: [what, evidence-2]
- id: init
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 469
  has: require(!$.initialized, "Already initialized");
  says: initialize refuses once the initialized flag is set, whoever calls
  for: [what, evidence-2]
- id: owner-direct
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 446
  has: require(msg.sender == _s().owner, "Not owner");
  says: owner-only functions test the caller, so an owner with code still acts by direct call
  for: [action, notes]
- id: rotate
  source: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  file: MultiChainFragmentsHub_flat.sol
  line: 613
  has: $.owner = msg.sender;
  says: acceptOwnership makes the pending owner the new owner, a direct call
  for: [action]
- id: initialized
  storage: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  slot: "0x781a427ae3cc0a15a2c3230e821c36077297f22cfd089ee4bfde5c9634304e00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the hub storage slot holding the initialized flag reads true at this address
  for: [what, evidence-2]
- id: init-reverts
  call: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  data: "0xab5104e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: Already initialized
  says: initialize reverts at this address for an arbitrary caller, so its owner can never be set
  for: [what, evidence-2]
- id: owner
  call: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at this address at the block
  for: [what, evidence-2]
- id: upgrade
  selector: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  fn: proxiableUUID()
  says: the code has the UUPS marker function, so it is an upgradeable-proxy implementation
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L438
  says: the post-snapshot bytecode sweep found this code comparing an ecrecover result with a stored address
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [justification]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This hub code accepts a 65-byte ERC-1271 signature only if it recovers to its stored owner, and never asks an owner that has code. At this address the code is locked: it is marked initialized and its owner is unset.

## Evidence

- The [verified code](https://etherscan.io/address/0xe5db1a5b74222631892fbde85f185c01f199d058#code) compares the recovered address with the stored owner in `isValidSignature`.
- At block 26,590,000 `initialize` reverts with "Already initialized" and `owner()` reads the zero address ([the account](https://etherscan.io/address/0xe5db1a5b74222631892fbde85f185c01f199d058)).

## Reviewer notes

### Mechanism

Checks recover, ecrecover: the owner path is a plain precompile recovery compared with the stored owner. Under EIP-8151 an owner whose account takes real code stops validating there (eip). Checks owner-direct and rotate: owner-only calls and ownership transfer use the caller, so a direct call still works and the owner role can be moved first. Check passkey: any other signature length goes to a registered passkey, a separate path.

### Checks

- State: closed at this address. Checks ctor, init, initialized, init-reverts and owner show the code is locked and no owner can be set here, so no signature here depends on a key. A proxy running this code is where the owner would live; none is named.
- Not read: any proxy's owner, passkey registration or holdings; the proxy contract's source is not in the verified file.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-12: #1996: rewritten to checked facts: the code is locked at this address (initialized flag, initialize reverts), owner path is plain ecrecover. Earlier text said the owner is unset and no signature is checked, and named a factory and mirror functions; none was backed, removed.

### Questions

- Which account, if any, runs this code as a proxy, and who holds its owner key? This address cannot be initialized and no check lists proxies; a proxy whose implementation slot holds this address would settle it.
