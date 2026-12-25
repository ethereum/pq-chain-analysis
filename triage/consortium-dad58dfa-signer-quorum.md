---
id: consortium-dad58dfa-signer-quorum
format: 2
title: "Consortium proofs rest on ten of 14 validators' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Forged keys pass any proof; the proxy admin's owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  name: "Consortium"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4#code
  proxy_of: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [207, 208]
  has: ".tryRecover(_payloadHash, 27, r, s);"
  says: "each validator's signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "skip"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [227, 229]
  has: "if (signer != validators[i]) {"
  says: "a signature whose recovered address is not the stored validator is skipped"
  for: [evidence-1, what, justification, action]
- id: "threshold"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [239, 240]
  has: "revert NotEnoughSignatures();"
  says: "the proof reverts when the signed weight is below the set's threshold"
  for: [evidence-1, what, justification, action]
- id: "rotate"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [91, 118]
  has: "checkProof(payloadHash, proof);"
  says: "setNextValidatorSet installs the next epoch's set only with a proof signed by the current set"
  for: [evidence-2, what]
- id: "initonce"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [66, 68]
  has: "revert ValSetAlreadySet();"
  says: "the owner's setInitialValidatorSet reverts once an epoch is set"
  for: [what]
- id: "ownercode"
  code: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  is: "contract"
  says: "the ProxyAdmin's owner is a contract, not a zero or dead address"
  for: [what]
- id: "open-submit"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [84, 87]
  has: ") public view override {"
  says: "checkProof has no caller check: anyone may submit a proof"
  for: [what]
- id: "recent"
  tx: "0x3b05fae8e5f538b0cd43ed20316dcc279c4f9cbcbd4258392b68d276f19c887b"
  ok: true
  says: "a call that had this contract check a proof succeeded in block 26,702,426"
  for: [notes]
- id: "proxy-admin"
  storage: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000001629ae77cc70daac95ec479caaea23ece77c67c5"
  says: "the proxy's admin contract is 0x1629…67c5"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
  fn: "owner()(address)"
  is: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  says: "the admin contract's owner is 0x055e…7e59"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
  data: "0x9623609d000000000000000000000000dad58dfa5c1a7a34419afdbe1f0d610efeea95e4000000000000000000000000ed43b662a6a69d3b2cdd651763435507e920ebe500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x055e…7e59 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
  data: "0x9623609d000000000000000000000000dad58dfa5c1a7a34419afdbe1f0d610efeea95e4000000000000000000000000ed43b662a6a69d3b2cdd651763435507e920ebe500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- consortium-dad58dfa-rotate-signer-before-migrating
---

## What happens

Contracts ask this one whether ten of 14 validators signed a proof with ECDSA before they mint or pay. A quantum attacker who derives ten of those keys can pass any proof, and install a validator set of its own.

## Evidence

- [checkProof](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) recovers each validator's signature with ECDSA, skips a mismatch and requires the set's weight threshold.
- [setNextValidatorSet](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) installs the next set only with a proof signed by the current one.

## Reviewer notes

### Mechanism

_checkProof (165-242) reads the epoch's set, recovers each 64-byte signature with ECDSA.tryRecover, skips one that isn't its validator's, adds the weights and needs weightThreshold (10 of 14). Anyone submits a proof. setNextValidatorSet (91-118) installs the next set on the same check. The proxy admin's owner can change the code. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xed43b662a6a69d3b2cdd651763435507e920ebe5
- EIP-1967 admin slot at block 26,700,000: 0x1629ae77cc70daac95ec479caaea23ece77c67c5
- Sourcify for 0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4: verified, name TransparentUpgradeableProxy
- Sourcify for 0xed43b662a6a69d3b2cdd651763435507e920ebe5: verified, name Consortium
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: checkProof takes any caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
