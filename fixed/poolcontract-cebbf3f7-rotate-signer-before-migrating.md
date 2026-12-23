---
id: poolcontract-cebbf3f7-rotate-signer-before-migrating
format: 2
title: Signed withdrawals rely on an owner key that must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: The signing key is the owner address, which transferOwnership can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  name: PoolContract
  code: verified
  code_url: https://etherscan.io/address/0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98fd09e5b3c8dd241f860becad131826638a7d5f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new key before moving the owner account to real code.
evidence_level: source
checks:
- id: name
  source: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  file: PoolContract.sol
  line: 1048
  has: contract PoolContract is HasNoEther,Pausable{
  says: the contract's declaration line
  for:
  - name
- id: wd
  source: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  file: PoolContract.sol
  lines:
  - 1145
  - 1152
  has: 'require(ECDSA.recover(message, sign) == owner(),"PTD: PROCEEDING");'
  says: withdraw requires the recovered address to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: rd
  source: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  file: PoolContract.sol
  lines:
  - 1132
  - 1143
  has: 'require(ECDSA.recover(message, sign) == owner(),"PTD: PROCEEDING");'
  says: redemption requires the recovered address to equal owner()
  for:
  - what
- id: ownerfn
  source: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  file: PoolContract.sol
  line: 989
  has: function owner() public view virtual returns (address) {
  says: owner() is a getter
  for:
  - evidence-1
  - what
- id: xfer
  source: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  file: PoolContract.sol
  line: 1016
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership sets a new owner and is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: xferguard
  source: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  file: PoolContract.sol
  lines:
  - 996
  - 999
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  fn: owner()(address)
  is: '0x98fd09e5b3c8dd241f860becad131826638a7d5f'
  says: owner() at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x98fd09e5b3c8dd241f860becad131826638a7d5f'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x98fd09e5b3c8dd241f860becad131826638a7d5f'
  is: 3
  says: the owner account has sent 3 transactions
  for:
  - what
- id: paused
  call: '0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57'
  fn: paused()(bool)
  is: false
  says: paused() reads false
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
- who: r-0xcebbf3f7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signing key is the owner address, which transferOwnership can replace.;
    the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: withdraw and redemption require ECDSA.recover == owner() (wd, rd, lines read), owner() is a getter, transferOwnership is onlyOwner (xfer, xferguard), owner() reads an EOA with no code and nonce 3, paused() false (both withdraw and redemption are whenNotPaused in the source), so the signed path is live from guards read."
  claims: "7a2930b2b193ea6f829aa73086fc29424c28040671493e7bd628dc33ee86370f"
related: []
---

## What happens

withdraw and redemption pay out when the signature recovers to owner(). owner() reads an account with no code that has sent 3 transactions; paused() reads false.

## Evidence

- [withdraw](https://etherscan.io/address/0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57#code) requires the recovered address to equal owner().
- [transferOwnership](https://etherscan.io/address/0xcebbf3f7edb13eb50e19143d6c9c65bc49df1e57#code) can be called by the owner to set a new owner.

## Reviewer notes

### Mechanism

wd and rd recover the signer with ECDSA and require it to equal owner() (ownerfn). xfer is guarded by onlyOwner (xferguard). The owner reads by owner, its code by ownercode, its nonce by ownernonce, paused() by paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: wd and rd show the recovered address compared with owner() in the lines read; the direct owner calls are not claimed to be a twin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
