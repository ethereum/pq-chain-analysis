---
id: qubitsbridge-71c1020a-attester-signatures
format: 2
title: QubitsBridge releases locked tokens on two attesters' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Two forged attester keys release the locked tokens; no upgrade, so a new bridge users move to is the fix.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x71c1020abf460342a3d5b6a96c719b95d1dfee40"
  name: "QubitsBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x71c1020abf460342a3d5b6a96c719b95d1dfee40#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5cc95f47da9606bdd023adaf821b72262bf98942"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum attester signatures and have the attesters release the locked tokens to it.
evidence_level: source
checks:
- id: recover
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 88
  has: address signer = ECDSA.recover(hash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 89
  has: if (!isAttester[signer]) revert NotAnAttester(signer);
  says: the recovered address must be a stored attester
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  fn: threshold()(uint256)
  is: 2
  says: two attester signatures are required
  for:
  - what
  - evidence-1
- id: release
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 99
  has: bits.safeTransfer(r.to, r.amount);
  says: a signed batch sends the locked token to each recipient
  for:
  - what
  - evidence-2
  - justification
  - action
- id: lock
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 77
  has: bits.safeTransferFrom(msg.sender, address(this), amount - fee);
  says: users lock the token here to bridge it
  for:
  - whose
  - evidence-2
- id: paused
  call: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 124
  has: function setAttesters(address[] calldata attesters_, uint256 threshold_) external onlyOwner {
  says: the owner sets attesters, which are ECDSA keys
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 16
  has: contract QubitsBridge is Ownable2Step, Pausable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled: release recovers 2 stored-attester ECDSA sigs (QubitsBridge.sol:88-89, threshold=2) and pays locked tokens (99); not paused, no upgrade, no owner withdrawal"
  claims: "730283fc22a706854c790b88cd3890403cc6fe1172e4e97c6ba95c1c8c57a300"
related: []
---

## What happens

Users lock a token here to bridge it, and the bridge releases it on a batch that two of its attesters sign with ECDSA; anyone may submit the batch. A quantum attacker who derives two attester keys can sign releases of all the locked tokens to itself.

## Evidence

- [release](https://etherscan.io/address/0x71c1020abf460342a3d5b6a96c719b95d1dfee40#code) recovers each signature with ECDSA and needs two stored attesters.
- It then [sends the locked token](https://etherscan.io/address/0x71c1020abf460342a3d5b6a96c719b95d1dfee40#code) to each recipient in the signed batch; users' locks fill the bridge.
- The [bridge](https://etherscan.io/address/0x71c1020abf460342a3d5b6a96c719b95d1dfee40#code) has no upgrade; the owner can only set other ECDSA attesters or pause it.

## Reviewer notes

### Mechanism

release (QubitsBridge.sol 83-102, any caller, whenNotPaused) hashes the batch, requires threshold (2) signatures, each recovered with ECDSA (88), a stored attester (89) and ascending; then for each unreleased id it sends the token to r.to (99). lock (73-78) takes users' tokens in. setAttesters (124) is onlyOwner, and no owner function moves the locked token: only a signed release does; the contract inherits Ownable2Step and Pausable, with no upgrade. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new bridge.

### Checks

- eth_getCode at block 26,600,000: 5,704 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x5cc95f47da9606bdd023adaf821b72262bf98942
- Sourcify/Blockscout for 0x71c1020abf460342a3d5b6a96c719b95d1dfee40: verified, name QubitsBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): action corrected (no owner withdrawal: only attester-signed releases move the token); MEDIUM kept, confirmed.
