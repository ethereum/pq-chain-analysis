---
id: revenueoracle-66a78119-rotate-signer-before-migrating
format: 2
title: RevenueOracle signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is an account with no code now; a signer can add another signer, then remove the
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  name: RevenueOracle
  code: verified
  code_url: https://etherscan.io/address/0x66a781191cf7deb67a02a700721c4811a70237ac#code
  copies: 2
  family: 5a57a74dad92c2fa8667273b7efe4eb1
  upgradeable: 'no'
  admin: '0xe48501531b9be1047b59db1382cde8bf63ed933b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a second signer with addSigner, then remove the first with removeSigner, before the first signer account
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 6
  has: contract RevenueOracle {
  says: the contract declaration
  for:
  - name
- id: attest
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 70
  has: function attestRevenue(
  says: the signed entry point
  for:
  - what
- id: ecrecover
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 138
  has: return ecrecover(ethSigned, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 108
  has: require(isSigner[recovered], "Invalid signer");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - what
- id: add-signer
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 147
  has: function addSigner(address s) external onlySigner {
  says: addSigner adds a stored signer
  for:
  - action
  - justification
- id: remove-signer
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 155
  has: function removeSigner(address s) external onlySigner {
  says: removeSigner removes a stored signer
  for:
  - action
  - justification
- id: signer-guard
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 27
  has: modifier onlySigner() {
  says: onlySigner is the guard of both
  for:
  - action
- id: signer-guard-req
  source: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  file: Contracts/oracle/RevenueOracle.sol
  line: 28
  has: require(isSigner[msg.sender], "Not signer");
  says: onlySigner requires the caller to be a stored signer
  for:
  - action
- id: owner
  call: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  fn: owner()(address)
  is: '0xe48501531b9be1047b59db1382cde8bf63ed933b'
  says: the owner
  for:
  - what
- id: signer-count
  call: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  fn: signerCount()(uint256)
  is: '1'
  says: one signer is stored
  for:
  - justification
  - what
- id: owner-signer
  call: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  fn: isSigner(address)(bool)
  args:
  - '0xe48501531b9be1047b59db1382cde8bf63ed933b'
  is: 'true'
  says: the owner is a stored signer
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xe48501531b9be1047b59db1382cde8bf63ed933b'
  is: empty
  says: the signer account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xe48501531b9be1047b59db1382cde8bf63ed933b'
  is: 39
  says: the signer account has sent 39 transactions
  for:
  - what
- id: last-epoch
  call: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  fn: lastFinalizedEpoch()(uint256)
  is: '0'
  says: no epoch is finalized
  for:
  - what
- id: probe-closed
  call: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  data: '0x62344a09000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041485cfd3a2e9e8652cd7c4dbb7d461caac98f2e10a390d3f27eb7c10093c033843db5b4145bde8e25158c04c13809c27fe63995a23edbb2b75d67574b432290601b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signer
  says: a signature of a throwaway key that is not stored reverts
  for:
  - what
- id: probe-open
  call: '0x66a781191cf7deb67a02a700721c4811a70237ac'
  data: '0x62344a09000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041485cfd3a2e9e8652cd7c4dbb7d461caac98f2e10a390d3f27eb7c10093c033843db5b4145bde8e25158c04c13809c27fe63995a23edbb2b75d67574b432290601b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x66a781191cf7deb67a02a700721c4811a70237ac':
      stateDiff:
        '0x7d17196e887a926f84c93063a2632d993c948dbb0b6bb1d8f239f33dae86956c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same call succeeds once that key is stored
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
- who: r-0x66a78119, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is an account with no code now; a signer can add another
    signer, then remove the first.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover at L138, isSigner at L108, signerCount 1, owner signer with no code and nonce 39; probe-open succeeds, so the path is live at epoch 0."
  claims: "908643098787b69bd837743fbe0a73dd9449ae4b08c4a06690a37f1a5392f240"
related: []
---

## What happens

attestRevenue recovers signatures with ecrecover and requires a stored signer. One signer is stored: the owner, an account with no code that has sent 39 transactions. The last finalized epoch reads 0. A signer account that takes real code stops recovering.

## Evidence

- [attestRevenue](https://etherscan.io/address/0x66a781191cf7deb67a02a700721c4811a70237ac#code) recovers each signature with ecrecover and requires the recovered address to be a stored signer.

## Reviewer notes

### Mechanism

attest, ecrecover and compare show the signed path; add-signer, remove-signer and signer-guard show the setters; probe-open and probe-closed differ only in the stored flag of a throwaway test signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: probe-closed and probe-open: the same call reverts without the test signer stored and succeeds with it stored.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
