---
id: multisig-cc1fb945-rotate-signer-before-migrating
format: 2
title: MultiSig signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signers are matched by ecrecover; a signer can move its entry with migrate.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  name: MultiSig
  code: verified
  code_url: https://etherscan.io/address/0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call migrate from a signer's address to move its entry to a new address before that account moves to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  line: 10
  has: contract MultiSig {
  says: the contract is named MultiSig
  for:
  - name
- id: ecdsa
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  line: 126
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  lines:
  - 127
  - 128
  has: uint8 cosignaturesNeeded = signers[signer];
  says: the recovered address is looked up in the signers mapping and must be listed
  for:
  - evidence-1
  - justification
  - what
- id: vsig
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  lines:
  - 122
  - 133
  has: function verifySignatures(
  says: the whole function recovers with ecrecover and compares with the mapping
  for:
  - evidence-1
- id: exec
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  lines:
  - 64
  - 70
  has: verifySignatures(transactionHash, v, r, s);
  says: execute verifies the signatures before it makes the call
  for:
  - what
- id: migrate
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  lines:
  - 151
  - 153
  has: function migrate(address destination) public {
  says: an address can call migrate for itself, which moves its signers entry to destination
  for:
  - action
  - justification
- id: migrate-priv
  source: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  file: MultiSig.sol
  lines:
  - 160
  - 164
  has: _setSigner(destination, signers[source]);
  says: migrate copies the source's entry to the destination and clears the source
  for:
  - action
- id: count
  call: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  fn: signerCount()(uint16)
  is: '3'
  says: signerCount reads 3
  for:
  - what
- id: s1log
  logs: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  topic: '0x7f00bf87056fc9622b70d830cce34aa24d6c12881ebbc71d3bf22d0c5ae295b7'
  topics:
  - '0x00000000000000000000000029fe8914e76da5ce2d90de98a64d0055f199d06d'
  from: 10567750
  to: 10567750
  count: 1
  says: a SignerChange event for 0x29fe...d06d in that block
  for:
  - notes
- id: s1
  call: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  fn: signers(address)(uint8)
  args:
  - '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: '1'
  says: that address reads 1 in signers at the block
  for:
  - what
- id: s1code
  code: '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: empty
  says: that address holds no code
  for:
  - what
- id: s2log
  logs: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  topic: '0x7f00bf87056fc9622b70d830cce34aa24d6c12881ebbc71d3bf22d0c5ae295b7'
  topics:
  - '0x0000000000000000000000007497493f6259e2b34d2b8dabbfde5a85870c88fb'
  from: 10567965
  to: 10567965
  count: 1
  says: a SignerChange event for 0x7497...88fb in that block
  for:
  - notes
- id: s2
  call: '0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad'
  fn: signers(address)(uint8)
  args:
  - '0x7497493f6259e2b34d2b8dabbfde5a85870c88fb'
  is: '2'
  says: that address reads 2 in signers at the block
  for:
  - what
- id: s2code
  code: '0x7497493f6259e2b34d2b8dabbfde5a85870c88fb'
  is: empty
  says: that address holds no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xcc1fb945, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signers are matched by ecrecover; a signer can move its entry with migrate.;
    the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover+signers lookup (lines 126-128, vsig), execute calls verifySignatures (exec), migrate moves the caller's own entry (migrate, migrate-priv), signerCount 3, two signers read 1 and 2 with empty code. Path is live: execute is public, signers are listed non-zero, nothing closes it."
  claims: "47eb9f71b552f39bf27b07c7a6738ce9094acb28b7756b316226534b7dd696fa"
related: []
---

## What happens

MultiSig runs a call when signatures recovered with ecrecover match addresses in its signers mapping. A signer whose account moves to real code stops matching. At the block signerCount reads 3 and the two signers read from logs hold no code.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xcc1fb945ed5652c150cf00c0e495b76bf22cc7ad#code) recovers each signature with ecrecover and looks the result up in signers.

## Reviewer notes

### Mechanism

ecdsa and match: the recovery and the signers lookup. exec: execute calls verifySignatures then the target. migrate and migrate-priv: a signer moves its own entry to a new address. s1, s2 and the logs checks read two signers; count reads the signer count.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: vsig reads lines 122-133 whole: the recovery is the ecrecover line shown by ecdsa.
- Ruled out: A third signer is not read: count reads 3 and two SignerChange events were found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
