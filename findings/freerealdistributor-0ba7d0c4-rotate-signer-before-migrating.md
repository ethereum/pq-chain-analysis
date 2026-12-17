---
id: freerealdistributor-0ba7d0c4-rotate-signer-before-migrating
format: 2
title: Stored claim signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: claimREAL compares the recovered address with a stored key that the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  name: FreeREALDistributor
  code: verified
  code_url: https://etherscan.io/address/0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4106e21f155383dfb947b44e2a846405cd7837a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setClientSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3605
  has: contract FreeREALDistributor is Ownable
  says: the contract is declared FreeREALDistributor
  for:
  - name
- id: fn
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3637
  has: function claimREAL(
  says: claimREAL is the signed function
  for:
  - what
- id: guard
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3640
  has: whenNotPaused
  says: claimREAL carries whenNotPaused
  for:
  - what
- id: rec
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3644
  has: address signer = hash.recover(signature);
  says: the signer address is recovered from the signature
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3646
  has: require(signer == clientSigner, "Invalid signer");
  says: the recovered address is compared with clientSigner
  for:
  - evidence-1
  - justification
  - what
- id: cap
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3657
  has: require(totalClaimed < HARDCAP, "Hardcap reached");
  says: claimREAL requires totalClaimed below HARDCAP
  for:
  - notes
- id: setter
  source: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  file: FreeREALDistributor.sol
  line: 3681
  has: function setClientSigner(address _clientSigner) public onlyOwner {
  says: setClientSigner is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  fn: owner()(address)
  is: '0x4106e21f155383dfb947b44e2a846405cd7837a6'
  says: the owner reads this address
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  fn: clientSigner()(address)
  is: '0xa2f68d47448460c0efaf80a5f3a56bbf4e30a33e'
  says: the current signer
  for:
  - what
- id: signer-code
  code: '0xa2f68d47448460c0efaf80a5f3a56bbf4e30a33e'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xa2f68d47448460c0efaf80a5f3a56bbf4e30a33e'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: paused
  call: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  fn: paused()(bool)
  is: true
  says: paused() reads true
  for:
  - what
- id: claimed
  call: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  fn: totalClaimed()(uint256)
  is: '604000000000000000000'
  says: totalClaimed reads 604 tokens of 18 decimals
  for:
  - notes
- id: hardcap
  call: '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  fn: HARDCAP()(uint256)
  is: '25000000000000000000000'
  says: HARDCAP reads 25,000 tokens of 18 decimals
  for:
  - notes
- id: realbal
  call: '0x325aa344761c19f7ab6dc45a95f01d6907a30dca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f'
  is: '0'
  says: the REAL token balance of this address reads 0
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
- who: r-0x0ba7d0c4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claimREAL compares the recovered address with a stored key that the owner
    can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: claimREAL recovers and compares with clientSigner (lines 3644, 3646), setClientSigner is onlyOwner (3681), owner/signer/code/nonce/paused/totalClaimed/HARDCAP/REAL balance read by checks. Path state is given as read values (paused true, REAL balance 0) and the unread claimableAmt and caller conditions are a stated open question of a candidate."
  claims: "e2bc95313e145722fdde284a183659438afcada0a2d90fd9185dbcb6a8402251"
related: []
---

## What happens

claimREAL compares the address recovered from the signature with clientSigner. clientSigner reads an address with no code that has sent no transaction. paused() reads true and claimREAL has whenNotPaused. The owner can call setClientSigner.

## Evidence

- [claimREAL](https://etherscan.io/address/0x0ba7d0c4cda46dfac00b8172149c8e8e2762ec2f#code) compares the recovered address with clientSigner.

## Reviewer notes

### Mechanism

Checks fn, rec and cmp show claimREAL recovering an address from the signature and comparing it with clientSigner; check setter shows the owner-guarded setter; check owner reads the owner. Path state as read values: paused reads true (paused), totalClaimed reads below HARDCAP (claimed, hardcap; line check cap), the REAL token balance of this address reads 0 (realbal).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The guard on the claimed amount (claimableAmt, a private variable) and each caller's own conditions are not read here; see Questions.

### Questions

- claimableAmt is private and was not read through a function; the claim also depends on the caller's own balance and claimed flag, which are caller inputs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
