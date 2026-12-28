---
id: witoracletrustabledefault-e1b5faae-rotate-signer-before-migrating
format: 2
title: Data reports need a signature from a listed reporter
status: candidate
severity: INFORMATIONAL
justification: The report path checks a recovered address against a reporter list.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  name: WitOracleTrustableDefault
  code: verified
  code_url: https://etherscan.io/address/0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c#code
  copies: 1
  admin: '0x03232abe800d1638b30432feef300581de323a4e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  file: project:/contracts/core/trustable/WitOracleTrustableDefault.sol
  line: 9
  has: contract WitOracleTrustableDefault
  says: the contract is WitOracleTrustableDefault
  for:
  - name
- id: owner
  call: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  fn: owner()(address)
  is: '0x03232aBE800D1638B30432FeEF300581De323a4E'
  says: the owner reads 0x03232abe800d1638b30432feef300581de323a4e
  for:
  - what
- id: owner-code
  code: '0x03232abe800d1638b30432feef300581de323a4e'
  is: contract
  says: the owner address holds code
  for:
  - what
- id: owner-nonce
  nonce: '0x03232abe800d1638b30432feef300581de323a4e'
  is: 47
  says: the owner address nonce reads 47
  for:
  - what
- id: isrep-fn
  source: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  file: project:/contracts/core/base/WitOracleBaseQueriableTrustable.sol
  line: 131
  has: function isReporter(address _queryResponseReporter)
  says: isReporter is declared here
  for:
  - what
- id: isrep
  call: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  fn: isReporter(address)(bool)
  args:
  - '0x03232abe800d1638b30432feef300581de323a4e'
  is: false
  says: isReporter of the owner reads false
  for:
  - what
- id: setrep
  source: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  file: project:/contracts/core/base/WitOracleBaseQueriableTrustable.sol
  lines:
  - 139
  - 142
  has: onlyOwner
  says: setReporters is guarded by onlyOwner
  for:
  - what
- id: recover
  source: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  file: project:/contracts/data/WitOracleDataLib.sol
  lines:
  - 208
  - 209
  has: require(data().reporters[_evmReporter]
  says: the address recovered from the signature must be in the reporters mapping
  for:
  - evidence-1
  - justification
  - what
- id: push
  source: '0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c'
  file: project:/contracts/core/base/WitOracleBaseQueriableTrustable.sol
  lines:
  - 64
  - 80
  has: function pushDataReport(
  says: the whole body of the function that takes a signed report
  for:
  - notes
- id: deployer-owner
  call: "0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c"
  fn: "owner()(address)"
  is: "0x03232abe800d1638b30432feef300581de323a4e"
  says: "the owner is the WitnetDeployer contract"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe1b5faae, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: no reporter (signer) is shown to exist at this address; the owner not being a reporter
    says nothing about a key to rotate; action/upgradeable left empty while isUpgradable reads true; card should
    be a removal as an unused implementation or name the reporter and a runner that uses this code'
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL (candidate): The report path checks a recovered address against a reporter
    list.; three first refuters disagreed in turn on wording and on empty fields; the reader keeps it a candidate:
    its Questions state the reporter set and upgradeability as unread, the reviewer checks the sentences.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner code, nonce 47, isReporter false, onlyOwner setter and the line-209 reporter require are each read; push body shows the path, and reporter membership is stated as an open question."
  claims: "328c84ca60fb5208618eb92ae1c1114ebc4be512e9f9941494469e534dcfa951"
related: []
---

## What happens

The owner is an address with real code and nonce 47, and isReporter(owner) reads false. setReporters carries onlyOwner. The report path checks a recovered address against the reporter list.

## Evidence

- [The recovered address must be a reporter](https://etherscan.io/address/0xe1b5faae40bfabe3af85f97e2bd9a6a172c5128c#code) on line 209 of the data library.

## Reviewer notes

### Mechanism

recover shows the recovery and the reporter requirement; setrep shows the setter guard; push shows the whole signed function body.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: push shows the signed function body read whole.

### Questions

- Should this card be removed as not affected? The address is an implementation. The only caller found is the proxy 0x77703ae126b971c9946d562f41dd47071da00777, last in block 23,575,475 (execution traces). Its own owner, WitnetDeployer, has no function that can call setReporters.
- Which accounts are reporters was not read: a log scan of 40 windows after creation found no ReportersSet event.
- Whether anything else gates the signed path: read the whole push body (check push) before settling.
- Whether the contract is upgradeable was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: from fixed/ to triage/: its owner can't call setReporters, and the address is an implementation (#6132).
