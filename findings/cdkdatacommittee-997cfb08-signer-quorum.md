---
id: cdkdatacommittee-997cfb08-signer-quorum
format: 2
title: "Rollup data committee attests on forgeable ECDSA signatures"
status: confirmed
severity: LOW
justification: "A forged attestation only vouches for batch data nobody has; the owner can upgrade the committee."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x997cfb0838544f68e59f877edc905001456f125b"
  name: "CDKDataCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x997cfb0838544f68e59f877edc905001456f125b#code
  proxy_of: "0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb57b9101dec7dc1635b576fff71f2f522c970ef3"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the committee to check post-quantum signatures, or publish batch data on chain."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc"
  file: "CDKDataCommittee.sol"
  has: "address currentSigner = ECDSA.recover("
  says: "each signature is recovered with ECDSA"
  line: 1333
  for: [evidence-1, what, justification, action, notes]
- id: "cmp"
  source: "0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc"
  file: "CDKDataCommittee.sol"
  has: "if (committeeAddr == currentSigner) {"
  says: "the signer must be in the committee list"
  line: 1344
  for: [what, justification, action, notes]
- id: "setup"
  source: "0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc"
  file: "CDKDataCommittee.sol"
  has: ") external onlyOwner {"
  says: "the owner replaces the committee"
  lines: [1259, 1263]
  for: [evidence-1, notes]
- id: "req"
  call: "0x997cfb0838544f68e59f877edc905001456f125b"
  fn: "requiredAmountOfSignatures()(uint256)"
  is: 3
  says: "three signatures required"
  for: [what, notes]
- id: "n"
  call: "0x997cfb0838544f68e59f877edc905001456f125b"
  fn: "getAmountOfMembers()(uint256)"
  is: 5
  says: "five members"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0x997cfb0838544f68e59f877edc905001456f125b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000b57b9101dec7dc1635b576fff71f2f522c970ef3"
  says: "the proxy's admin contract is 0xb57b…0ef3"
  for: [justification, action]
- id: "upgrader"
  call: "0xb57b9101dec7dc1635b576fff71f2f522c970ef3"
  fn: "owner()(address)"
  is: "0x52882c7564faca480549145fac4d0b09ed0d9c17"
  says: "the admin contract's owner is 0x5288…9c17"
  for: [justification, action]
- id: "do-upgrade"
  call: "0xb57b9101dec7dc1635b576fff71f2f522c970ef3"
  data: "0x99a88ec4000000000000000000000000997cfb0838544f68e59f877edc905001456f125b00000000000000000000000063150fa72c1c9ff8fe4438f8355927d3415b0fdc"
  from: "0x52882c7564faca480549145fac4d0b09ed0d9c17"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x5288…9c17 calls the admin contract"
  for: [justification, action]
- id: "do-upgrade-other"
  call: "0xb57b9101dec7dc1635b576fff71f2f522c970ef3"
  data: "0x99a88ec4000000000000000000000000997cfb0838544f68e59f877edc905001456f125b00000000000000000000000063150fa72c1c9ff8fe4438f8355927d3415b0fdc"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers with ECDSA.recover against the stored member hash, 3 of 5; setupCommittee is the owner's; the admin's owner upgrades it (do-upgrade passes)"
  claims: "74790959e85546e44d1253214ae8f65da8aa6f9fb2680c295ade3d3106abade1"
related:
- cdkdatacommittee-997cfb08-rotate-signer-before-migrating
---

## What happens

This committee tells a rollup contract that a batch's data is available when three of its five members sign with ECDSA. A quantum attacker who derives those keys can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc#code) recovers each signature with ECDSA; setupCommittee, owner only, replaces the members.

## Reviewer notes

### Mechanism

verifyMessage recovers each signature with OpenZeppelin ECDSA.recover and reverts unless the address is in the member list whose hash is stored. setupCommittee, the owner's, installs a new list. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc
- EIP-1967 admin slot at block 26,700,000: 0xb57b9101dec7dc1635b576fff71f2f522c970ef3
- Sourcify for 0x997cfb0838544f68e59f877edc905001456f125b: verified, name TransparentUpgradeableProxy
- Sourcify for 0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc: verified, name CDKDataCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): kept to what the checks show; the owner's upgrade is backed; LOW stands.
