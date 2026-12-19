---
id: withdrawpool-0616e610-rotate-signer-before-migrating
format: 2
title: Stored withdrawal signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures work until the signer's account takes real code; the admin can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0616e610403e7b023a1a2031a855cca84d547f65'
  name: WithdrawPool
  code: verified
  code_url: https://etherscan.io/address/0x2352f1f927de7bd4afef09ee57053957363eb843#code
  proxy_of: '0x2352f1f927de7bd4afef09ee57053957363eb843'
  copies: 2
  family: da30c6a40baab7ff4c8b54dc9502c5e8
  upgradeable: 'yes'
  admin: '0x3298d7d1a3136e97abad2ce2a6a348efc3aef40a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x2352f1f927de7bd4afef09ee57053957363eb843'
  file: contracts/WithdrawPool.sol
  line: 14
  has: contract WithdrawPool is AdminBaseUpgradeable {
  says: the code behind the proxy is the contract WithdrawPool
  for:
  - name
- id: ecdsa
  source: '0x2352f1f927de7bd4afef09ee57053957363eb843'
  file: contracts/WithdrawPool.sol
  line: 64
  has: require(digest.recover(_sign) == signAddress, "invalid sign");
  says: withdraw compares the ECDSA-recovered address with signAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2352f1f927de7bd4afef09ee57053957363eb843'
  file: contracts/WithdrawPool.sol
  line: 45
  has: function setSignAddress(address _value) external onlyAdmin {
  says: setSignAddress replaces the signer and is guarded by onlyAdmin
  for:
  - action
  - justification
  - what
- id: onlyadmin
  source: '0x2352f1f927de7bd4afef09ee57053957363eb843'
  file: contracts/common/BaseUpgradeable.sol
  line: 32
  has: require(msg.sender == admin, "onlyAdmin");
  says: onlyAdmin lets only the stored admin address call
  for:
  - action
  - justification
  - what
- id: serving
  source: '0x2352f1f927de7bd4afef09ee57053957363eb843'
  file: contracts/WithdrawPool.sol
  line: 41
  has: require(!isPaused, "!isPaused");
  says: withdraw runs only while isPaused is false
  for:
  - what
- id: signer
  call: '0x0616e610403e7b023a1a2031a855cca84d547f65'
  fn: signAddress()(address)
  is: '0x9E8Fd2F1914Eab58D239aEC032E412b55c7587c0'
  says: the stored signer address
  for:
  - justification
  - what
- id: admin
  call: '0x0616e610403e7b023a1a2031a855cca84d547f65'
  fn: admin()(address)
  is: '0xB64064c281C5B02d6cCd6f6DbC0739055D0fE28E'
  says: the stored admin address
  for:
  - action
- id: paused
  call: '0x0616e610403e7b023a1a2031a855cca84d547f65'
  fn: isPaused()(bool)
  is: false
  says: the pause flag reads false
  for:
  - what
- id: signer-code
  code: '0x9e8fd2f1914eab58d239aec032e412b55c7587c0'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x9e8fd2f1914eab58d239aec032e412b55c7587c0'
  is: 0
  says: the signer account has sent no transactions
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
- who: r-0x0616e610, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures work until the signer''s account takes real code; the admin can
    then set a new signer.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers ECDSA signer vs signAddress (WithdrawPool.sol:64); signer no code/nonce 0, isPaused false, setSignAddress onlyAdmin all read by checks"
  claims: "c859f7f10e0063670d268c6f6d88666056af464803d8cb2660ec799fae65a95b"
related: []
---

## What happens

withdraw pays out when the signature recovers to the stored signer address. That address has no code and has sent no transactions; the pause flag reads false. If it took real code, its signatures would stop counting until the admin sets a new one.

## Evidence

- [withdraw](https://etherscan.io/address/0x2352f1f927de7bd4afef09ee57053957363eb843#code) requires the recovered address to equal signAddress.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with signAddress; signer reads the stored value; setter and onlyadmin show who may replace it; admin reads the admin account; signer-code and signer-nonce read the signer account; paused and serving read the pause guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
