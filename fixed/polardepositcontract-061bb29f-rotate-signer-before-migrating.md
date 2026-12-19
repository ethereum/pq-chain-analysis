---
id: polardepositcontract-061bb29f-rotate-signer-before-migrating
format: 2
title: Deposit signer role holder must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A deposit needs a signature from a deposit-role holder; the role can be granted to another account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  name: PolarDepositContract
  code: verified
  code_url: https://etherscan.io/address/0x061bb29f047472eef713b994c7320ef95e1f86aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: cname
  source: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  file: contracts/PolarDepositContract.sol
  line: 27
  has: contract PolarDepositContract is AccessControl
  says: the contract declaration
  for:
  - name
- id: verify
  source: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  file: contracts/PolarDepositContract.sol
  lines:
  - 131
  - 135
  has: return hasRole(DEPOSIT_ROLE, ECDSA.recover(digest, signature));
  says: the signature is recovered with ECDSA and the recovered address is tested for the deposit role
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  file: contracts/PolarDepositContract.sol
  line: 97
  has: require(_verify(_hash(
  says: depositToken requires _verify to pass
  for:
  - evidence-1
  - justification
  - what
- id: dep
  source: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  file: contracts/PolarDepositContract.sol
  line: 84
  has: function depositToken(
  says: the signed function
  for:
  - what
- id: setup
  source: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  file: contracts/PolarDepositContract.sol
  line: 65
  has: function setupDepositRole(address account) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: granting the deposit role is guarded by the admin role
  for:
  - justification
- id: grant
  logs: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 16433560
  to: 16433560
  topics:
  - '0x2561bf26f818282a3be40719542054d2173eb0d38539e8a8d3cff22f29fd2384'
  has: 60f433b642b0f6da7838f981c1f2e3925c627467
  says: the deposit role was granted to this account in the creation block
  for:
  - what
- id: has
  call: '0x061bb29f047472eef713b994c7320ef95e1f86aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2561bf26f818282a3be40719542054d2173eb0d38539e8a8d3cff22f29fd2384'
  - '0x60f433b642b0f6da7838f981c1f2e3925c627467'
  is: 'true'
  says: that account holds the deposit role at the block
  for:
  - justification
  - what
- id: code
  code: '0x60f433b642b0f6da7838f981c1f2e3925c627467'
  is: empty
  says: it has no code
  for:
  - what
- id: nonce
  nonce: '0x60f433b642b0f6da7838f981c1f2e3925c627467'
  is: 0
  says: it has sent no transaction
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
- who: r-0x061bb29f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A deposit needs a signature from a deposit-role holder; the role can be
    granted to another account. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: _verify (lines 131-135) and depositToken (97) read in source; role log in block 16433560, hasRole true, no code, nonce 0 for the holder"
  claims: "92c2f85e831b184368c04937aa67b194ca911b8c3e952846fe4e5493485b4dec"
related: []
---

## What happens

depositToken requires that the signature recovers, with ECDSA, to an account holding the deposit role. The account granted the role at creation holds it, has no code and has sent no transactions; holders granted later were not read.

## Evidence

- [_verify](https://etherscan.io/address/0x061bb29f047472eef713b994c7320ef95e1f86aa#code) checks the recovered address against the deposit role.

## Reviewer notes

### Mechanism

verify recovers with ECDSA and tests the deposit role (checks verify, rec). setup grants the role, guarded by the admin role. Role grant read in one block by logs check grant; has, code and nonce read that holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: _verify (verify) holds one hasRole call over one ECDSA recovery.

### Questions

- Who holds the admin role that setupDepositRole needs is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
