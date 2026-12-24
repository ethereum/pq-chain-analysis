---
id: stakemanagerproxy-e887512a-signer-quorum
format: 2
title: "Copy of Polygon's stake manager trusts validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged validator keys pass a false checkpoint; the owner can replace the code behind the proxy."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b"
  name: "StakeManagerProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x4fb08a8288f39d4fece57e881ab0740202d26b9b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the staking contract to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xdb28719f7f938507dbfe4f0eae55668903d34a15"
  file: "contracts/staking/stakeManager/StakeManager.sol"
  line: 623
  has: "ECVerify.ecrecovery(voteHash, sigs[i])"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
- id: "sum"
  source: "0xdb28719f7f938507dbfe4f0eae55668903d34a15"
  file: "contracts/staking/stakeManager/StakeManager.sol"
  line: 643
  has: "signedStakePower = signedStakePower.add("
  says: "the stake of each signer is added"
  for:
  - what
  - evidence-1
- id: "caller"
  source: "0xdb28719f7f938507dbfe4f0eae55668903d34a15"
  file: "contracts/staking/stakeManager/StakeManager.sol"
  line: 606
  has: "external onlyRootChain"
  says: "only the root chain contract can call it"
  for:
  - evidence-2
- id: "root"
  call: "0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b"
  fn: "rootChain()(address)"
  is: "0x98dfb360cbc65045a8415fa2514f549cd3000f02"
  says: "the root chain contract it obeys"
  for:
  - what
  - evidence-2
- id: "impl"
  call: "0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b"
  fn: "implementation()(address)"
  is: "0xdb28719f7f938507dbfe4f0eae55668903d34a15"
  says: "the code the proxy runs"
  for:
  - justification
  - action
- id: "owner"
  call: "0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b"
  fn: "owner()(address)"
  is: "0x4fb08a8288f39d4fece57e881ab0740202d26b9b"
  says: "the owner, a contract"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This is a copy of Polygon's staking contract, set up for another network. It checks the validators' ECDSA signatures on each checkpoint of that network. A quantum attacker who derives keys with two thirds of the stake can pass a false checkpoint.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xdb28719f7f938507dbfe4f0eae55668903d34a15#code) recovers each signature with ECDSA and adds up the stake of the validators that signed.
- The [root chain contract](https://etherscan.io/address/0x98dfb360cbc65045a8415fa2514f549cd3000f02) that takes checkpoints is the only caller.

## Reviewer notes

### Mechanism

RootChain passes the checkpoint vote and the signatures to checkSignatures (StakeManager.sol, line 599), which recovers each signer (line 623), looks up its validator and sums the signed stake. Withdrawals from the child network are proven against accepted checkpoints. updateImplementation belongs to the proxy's owner. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 1,914 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x4fb08a8288f39d4fece57e881ab0740202d26b9b
- Sourcify for 0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b: verified, name StakeManagerProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
