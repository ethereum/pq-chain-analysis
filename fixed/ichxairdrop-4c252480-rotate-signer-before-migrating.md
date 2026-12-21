---
id: ichxairdrop-4c252480-rotate-signer-before-migrating
format: 2
title: Airdrop signing key is the owner's; rotate it before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The signing key is the owner, which can pass to a new account by transferOwnership and claimOwnership.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  name: ICHXAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x4c2524807188073516056eadd24753fb3cebf8ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand the owner role to a new account with transferOwnership and claimOwnership before the owner account
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  file: ICHXAirdrop.sol
  line: 287
  has: contract ICHXAirdrop is
  says: the contract declaration
  for:
  - name
- id: ecdsa
  source: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  file: ICHXAirdrop.sol
  line: 203
  has: ecrecover(prefixedHash(amount), v, r, s) != owner
  says: the airdrop signature is recovered and compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  file: ICHXAirdrop.sol
  line: 202
  has: function airdrop(uint8 v, bytes32 r, bytes32 s, uint amount) public whenNotLocked {
  says: the airdrop function header carries whenNotLocked
  for:
  - evidence-1
- id: unlock
  source: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  file: ICHXAirdrop.sol
  line: 169
  has: function unlock() public onlyOwner whenLocked {
  says: unlock is owner-guarded
  for:
  - what
- id: transfer
  source: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  file: ICHXAirdrop.sol
  line: 111
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can name a pending owner
  for:
  - action
  - justification
- id: claim
  source: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  file: ICHXAirdrop.sol
  line: 119
  has: function claimOwnership() public onlyPendingOwner {
  says: the pending owner claims the role
  for:
  - action
  - justification
- id: locked
  call: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  fn: locked()(bool)
  is: true
  says: the locked flag reads true at the block
  for:
  - what
- id: owner
  call: '0x4c2524807188073516056eadd24753fb3cebf8ba'
  fn: owner()(address)
  is: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-code
  code: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4c252480, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signing key is the owner, which can pass to a new account by transferOwnership
    and claimOwnership.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: airdrop (ICHXAirdrop.sol:202-203) is whenNotLocked and requires ecrecover == owner; locked() reads true, unlock is onlyOwner (169); owner no code; transfer/claimOwnership read."
  claims: "460adf67931fc8208957a1f3811622cabf7feeb97693ffe58767649b3e375ae5"
related: []
---

## What happens

The airdrop function pays tokens to a caller whose signature recovers to the contract's owner address. The owner account holds no code. The locked flag reads true, and the owner can unlock it.

## Evidence

- [airdrop](https://etherscan.io/address/0x4c2524807188073516056eadd24753fb3cebf8ba#code) compares the recovered address with the owner and has the whenNotLocked modifier.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with owner; guard shows the whenNotLocked modifier; locked reads true; unlock, transferOwnership and claimOwnership are the source headers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner-code reads empty and owner-nonce reads a transaction count of at least 1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
