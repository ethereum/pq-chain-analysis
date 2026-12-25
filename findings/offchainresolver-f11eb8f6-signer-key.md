---
id: offchainresolver-f11eb8f6-signer-key
format: 2
title: "x402card.eth resolver accepts answers on a forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "A forged answer moves nothing here; the owner Safe can replace the key by a direct call."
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
impact: liveness
action: "Deploy a resolver that checks a post-quantum gateway signature."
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
related:
- offchainresolver-f11eb8f6-rotate-signer-before-migrating
---

## What happens

This ENS resolver for x402card.eth names accepts a gateway's answer that an allowed key signed with ECDSA. A quantum attacker who derives that key can sign false answers, but must also get a wallet to fetch them instead of the gateway's. The contract holds nothing.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0#code) recovers the signature with ecrecover and requires the signer to be in the allowed list.
- The [owner](https://etherscan.io/address/0x5a578eddd28bac066464bb2462ff052a65103602), a 2-of-3 Safe, calls setSigner; the key set at deployment is still allowed.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (OffchainResolver.sol 121-126). SignatureVerifier.recover (42-58) calls ecrecover and signers[signer] is required. setSigner is the owner's, a 2-of-3 Safe. The signed path is live: a key is listed and resolveWithProof is open to any account. Rated LOW (exposure rubric): an auxiliary check through which nothing the contract holds can be taken.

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
