---
id: acurasttoken-c7064148-signed-shortcut-lost
format: 2
title: HyperdriveToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  name: AcurastToken
  code: verified
  code_url: https://etherscan.io/address/0xc70641481e51f4b4446affb1dcb2b430acb4ee85#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d9649ef2b751d94f6dbb1370f1ee052f33107d4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all gas
  for:
  - notes
- id: approve
  source: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 131
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token-name
  call: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  fn: name()(string)
  is: HyperdriveToken
  says: the token's name is HyperdriveToken
  for:
  - what
- id: disabled
  call: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  fn: enabled()(bool)
  is: false
  says: transfers are switched off at the block
  for:
  - what
- id: owner
  call: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  fn: owner()(address)
  is: '0x0d9649ef2b751d94f6dbb1370f1ee052f33107d4'
  says: the owner of the token
  for:
  - what
  - whose
- id: owner-balance
  call: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d9649ef2b751d94f6dbb1370f1ee052f33107d4'
  is: 1000000000000000
  says: the owner holds 1,000 tokens
  for:
  - what
  - whose
- id: supply
  call: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: the whole supply is 1,000 tokens, all the owner's
  for:
  - what
  - whose
- id: no-proxy
  storage: '0xc70641481e51f4b4446affb1dcb2b430acb4ee85'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c7064148, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open; the owner holds the whole supply'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open though transfers are off; the owner holds the whole supply: PQ-19, INFORMATIONAL."
  claims: "cd6e80abd8ae47f17b8653af929648aad9861e99c365de19832397682b774097"
related: []
---

## What happens

HyperdriveToken lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps working. Transfers are switched off, and the owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xc70641481e51f4b4446affb1dcb2b430acb4ee85#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller's own approval.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover (the ecrecover precompile, ECDSA.sol line 148) and reverts unless it equals owner; then it sets the allowance. approve (ERC20.sol lines 127-131) sets the same allowance for the caller with no signature. transfer and transferFrom are gated by onlyIfEnabled (acu-erc20.sol lines 33-36 and 48-54); enabled() is false at the block, and only the IBC contract's processMessage (action 1) turns it on; the owner can replace the IBC contract with updateIbcContract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit asks ECDSA only (lines 61-64), no isValidSignature in the source.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 148).
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is empty and no upgradeTo selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
