---
id: offchainresolver-f11eb8f6-signer-key
format: 2
title: "x402card.eth resolver accepts answers on a forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5a578eddd28bac066464bb2462ff052a65103602"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: source
checks:
- id: "purpose"
  source: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  file: "contracts/OffchainResolver.sol"
  line: 4
  has: "offchain resolver for *.x402card.eth"
  says: "the resolver serves names under x402card.eth"
  for: [what, notes]
- id: "recover"
  source: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  file: "contracts/OffchainResolver.sol"
  line: 55
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the gateway signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action, notes]
- id: "zero"
  source: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  file: "contracts/OffchainResolver.sol"
  line: 56
  has: "require(signer != address(0), \"SignatureVerifier: invalid signature\");"
  says: "a recovery that returns nothing reverts"
  for: [evidence-1, what, notes]
- id: "trust"
  source: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  file: "contracts/OffchainResolver.sol"
  line: 124
  has: "require(signers[signer], \"SignatureVerifier: Invalid signature\");"
  says: "the recovered address must be in the allowed list"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  file: "contracts/OffchainResolver.sol"
  lines: [94, 97]
  has: "function setSigner(address signer, bool allowed) external onlyOwner {"
  says: "the owner can allow or remove a signer key"
  for: [evidence-2, what, notes]
- id: "modifier"
  source: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  file: "contracts/OffchainResolver.sol"
  lines: [73, 76]
  has: "if (msg.sender != owner) revert NotOwner();"
  says: "onlyOwner admits only the stored owner"
  for: [evidence-2, notes]
- id: "owner"
  call: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  fn: "owner()(address)"
  is: "0x5a578eddd28bac066464bb2462ff052a65103602"
  says: "the owner at the block"
  for: [evidence-2, notes]
- id: "ownercode"
  code: "0x5a578eddd28bac066464bb2462ff052a65103602"
  is: "contract"
  says: "the owner is a contract, not a dead or empty address"
  for: [evidence-2, notes]
- id: "threshold"
  call: "0x5a578eddd28bac066464bb2462ff052a65103602"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs 2 owner approvals"
  for: [evidence-2, notes]
- id: "deploysigner"
  logs: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  topic: "0x70f1a3dba165402559aaa92407aa69ed152f584fde0bc213bcf1c47acef771b6"
  from: 26128085
  to: 26128085
  count: 1
  has: "10d95862957943f0b488ceab7043ada8d23e123a"
  says: "the constructor allowed one signer, 0x10d9...123a, in the deployment block"
  for: [evidence-2, notes]
- id: "signerallowed"
  call: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  fn: "signers(address)(bool)"
  args: ["0x10d95862957943f0b488ceab7043ada8d23e123a"]
  is: true
  says: "that key is still allowed at the block"
  for: [evidence-2, notes]
- id: "set-signer"
  call: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  data: "0x31cb610500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x5a578eddd28bac066464bb2462ff052a65103602"
  is: "0x"
  says: "the owner can allow another key"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  data: "0x31cb610500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x8acf298c7886505c71778f1b7891c8beabadd14e19414ac5ed8f7f92e93e5fea"]
  is: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  says: "the ENS registry names this contract the resolver of x402card.eth"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x8acf298c7886505c71778f1b7891c8beabadd14e19414ac5ed8f7f92e93e5fea"]
  is: "0x5a578eddd28bac066464bb2462ff052a65103602"
  says: "the owner of x402card.eth in the ENS registry is 0x5a578edd"
  for: [evidence-3, action, justification, notes]
- id: name-resolver-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x5504b0eb85da1c30350b588f0064ad580434fdf8a7b62f2b20abb59b1cf1b88c"]
  is: "0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0"
  says: "the ENS registry names this contract the resolver of xcard.eth"
  for: [justification, notes]
- id: name-owner-2
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["38454880574877518555836704123402604280270038045757258181662034836936333572236"]
  is: "0x5a578eddd28bac066464bb2462ff052a65103602"
  says: "the owner of xcard.eth, which is held in the ENS name wrapper, is 0x5a578edd"
  for: [justification, notes]
- id: name-safe
  call: "0x5a578eddd28bac066464bb2462ff052a65103602"
  fn: getThreshold()(uint256)
  is: "2"
  says: "that owner is a Safe that needs 2 approvals"
  for: [evidence-3, notes]
- id: name-safe-guard
  storage: "0x5a578eddd28bac066464bb2462ff052a65103602"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: x402card.eth resolver accepts answers on a forgeable ECDSA signature."
  claims: "318d85d0316b9c71f088adf0c7816fae60f9e9e9e8e64ed29706edf5abc5a2c4"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; Two names use it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "316da79de2219dd8c745a29a1d88714e423651215cf0d7881ffd27323ba6c022"
related:
- offchainresolver-f11eb8f6-rotate-signer-before-migrating
---

## What happens

This ENS resolver for x402card.eth names accepts a gateway's answer that an allowed key signed with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0#code) recovers the signature with ecrecover and requires the signer to be in the allowed list.
- The [owner](https://etherscan.io/address/0x5a578eddd28bac066464bb2462ff052a65103602), a 2-of-3 Safe, calls setSigner; the key set at deployment is still allowed.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of x402card.eth. Its [owner](https://etherscan.io/address/0x5a578eddd28bac066464bb2462ff052a65103602), a 2-of-3 Safe, can pick another.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (OffchainResolver.sol 121-126). SignatureVerifier.recover (42-58) calls ecrecover and signers[signer] is required. setSigner is the owner's, a 2-of-3 Safe. The signed path is live: a key is listed and resolveWithProof is open to any account. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. Two names use it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of x402card.eth, a 2-of-3 Safe, 0x5a578edd, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 3,907 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x5a578eddd28bac066464bb2462ff052a65103602
- Sourcify for 0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: the resolver stores none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
