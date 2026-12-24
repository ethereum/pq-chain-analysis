---
id: contract-a6a02d65-signer-quorum
format: 2
title: "Butter bridge accepts payments on two of three forgeable oracle keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys fake any payment; the team's access manager can upgrade the verifier."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa6a02d654c9a941eb95e8a925655903ad77bbe6b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa6a02d654c9a941eb95e8a925655903ad77bbe6b#code
  proxy_of: "0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3"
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
impact: funds-loss
action: "Upgrade the verifier to check post-quantum oracle signatures."
evidence_level: source
checks:
- id: "bridgeverifier"
  call: "0x0000317bec33af037b5fab2028f52d14658f6a56"
  fn: "verifier()(address)"
  is: "0xa6a02d654c9a941eb95e8a925655903ad77bbe6b"
  says: "the bridge names this contract as its verifier at the block"
  for: [evidence-1, what]
- id: "messagein"
  source: "0x5d287a93366c0ada471440699966b34b6cd6bfa6"
  file: "contracts/Bridge.sol"
  lines: [194, 195]
  has: "_getBridgeStorage().verifier.verify(_proof)"
  says: "the bridge hands each inbound proof to this verifier and reverts unless it succeeds"
  for: [evidence-1, what, justification, action]
- id: "oracle"
  source: "0x5d287a93366c0ada471440699966b34b6cd6bfa6"
  file: "IVerifierBase.sol"
  lines: [10, 12]
  has: "an Oracle signer actually signed over"
  says: "the bridge's verified interface names the signing party the Oracle"
  for: [what]
- id: "quorum"
  call: "0xa6a02d654c9a941eb95e8a925655903ad77bbe6b"
  fn: "quorum()(uint256)"
  is: 2
  says: "two signatures are required"
  for: [what, notes]
- id: "signerset"
  call: "0xa6a02d654c9a941eb95e8a925655903ad77bbe6b"
  fn: "signers()(address[])"
  is: ["0x852635f18c394a39aea93813d36ad1077b8dc9d9", "0xd010dd77c70de861731eb7ea5adeb322e229df90", "0x868576f89abecc902f808f1ee0de872e1eb59435"]
  says: "three signer addresses are stored"
  for: [what]
- id: "ecrecover"
  bytecode: "0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3"
  has: "60015afa"
  says: "each signature is recovered with a precompile call that forwards all remaining gas"
  for: [what, justification, action]
- id: "updaters"
  selector: "0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3"
  fn: "updateSigners(uint256,uint256,address[])"
  says: "the code has a function that replaces the signer set"
  for: [what, justification, evidence-2]
- id: "authority"
  call: "0xa6a02d654c9a941eb95e8a925655903ad77bbe6b"
  fn: "authority()(address)"
  is: "0xacc31a6756b60304c03d6626fc98c062e4539cca"
  says: "the authority is the access-manager contract at this address"
  for: [justification, evidence-2]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-a6a02d65-rotate-signer-before-migrating
---

## What happens

The Butter bridge accepts a payment from another chain when two of the three oracle signers stored here signed it with ECDSA. A quantum attacker who derives two keys can fake inbound payments and take what the bridge pays out.

## Evidence

- Every inbound proof goes to this contract's [verify](https://etherscan.io/address/0x5d287a93366c0ada471440699966b34b6cd6bfa6#code); the bridge reverts unless it succeeds (Bridge.sol line 194).
- The [access manager](https://etherscan.io/address/0xacc31a6756b60304c03d6626fc98c062e4539cca) decides who replaces the signers and upgrades the code.

## Reviewer notes

### Mechanism

The bridge (0x0000317b) hands each inbound proof to verify here and reverts unless it passes (Bridge.sol 194). verify hashes the relayed log, recovers each signature with ecrecover over an eth-signed hash and needs quorum() (2) stored signers. updateSigners and the upgrade ask the access manager. The last proof was in block 26,700,214. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 133 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0xa6a02d654c9a941eb95e8a925655903ad77bbe6b: verified, name FortuneFiProxy
- Sourcify and Etherscan for 0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signer being enough: quorum() is 2.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
