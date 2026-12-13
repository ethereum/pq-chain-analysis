---
id: apxusd-15c91ebc-signed-shortcut-lost
format: 2
title: alqUSD holders lose gasless permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15c91ebccb2c659b3a208214a103cbcb9d5f9671'
  name: ApxUSD
  label: 'Apyx: alqUSD Token'
  code: verified
  code_url: https://etherscan.io/address/0x7263857e9c0f59eb33e3cd9a130cb46827d97125#code
  proxy_of: '0x7263857e9c0f59eb33e3cd9a130cb46827d97125'
  copies: 4
  family: 3c7d52b8ff4c56cb443cbc2cb9e33c4c
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 151
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a permit signature, once their accounts
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0x7263857e9c0f59eb33e3cd9a130cb46827d97125'
  file: ApxUSD.sol
  lines:
  - 6308
  - 6311
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7263857e9c0f59eb33e3cd9a130cb46827d97125'
  file: ApxUSD.sol
  lines:
  - 4671
  - 4675
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: impl
  storage: '0x15c91ebccb2c659b3a208214a103cbcb9d5f9671'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007263857e9c0f59eb33e3cd9a130cb46827d97125'
  says: the address runs the ApxUSD implementation
  for:
  - notes
- id: name
  call: '0x15c91ebccb2c659b3a208214a103cbcb9d5f9671'
  fn: name()(string)
  is: alqUSD
  says: the token at this address is named alqUSD
  for:
  - what
- id: supply
  call: '0x15c91ebccb2c659b3a208214a103cbcb9d5f9671'
  fn: totalSupply()(uint256)
  is: '5100300000000000000000000'
  says: 5,100,300 tokens are held by holders
  for:
  - whose
- id: unpaused
  call: '0x15c91ebccb2c659b3a208214a103cbcb9d5f9671'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15c91ebc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The alqUSD proxy runs the ApxUSD implementation, whose
    permit recovers the owner with ECDSA and has no ERC-1271 path, while approve needs no signature and works even
    when paused; the family replay passes under EIP-8151 alone and fails only with code at the signer. It breaks
    only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL migration notice. project
    stays empty: nothing checked shows who deployed this instance. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA.recover with no ERC-1271 branch (ApxUSD.sol:6308-6311) beside signature-free approve (4671-4675); all six checks ok, no duplicate filed"
  claims: "dbdfbce3f696a5c38d09066b87685e3cb6fb70a72a8174c4dc8a0bdbd1046ef5"
related: []
---

## What happens

The alqUSD token lets a holder approve a spender with an ECDSA-signed permit, which must recover to that holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x7263857e9c0f59eb33e3cd9a130cb46827d97125#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to ApxUSD (UUPS, upgrades restricted by an AccessManager). permit (ERC20PermitUpgradeable, ApxUSD.sol lines 6291-6314) builds the EIP-712 hash, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals owner; there is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (lines 4671-4675) sets the caller's allowance with no signature and does not pass through the pause or deny-list hooks. At the block the token is not paused, its supply is 5,100,300 tokens and the proxy itself holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for owners with code: permit has none (lines 6308-6311).
- Ruled out: A direct path: approve (lines 4671-4675) gives the same allowance from the holder's own call.
- Ruled out: The family replay 0x1e8f7a1f9804c465e94e4449618022cff55df79b3e5310de4c25e91e4c904e69 is a CoW settlement (root selector 0x13d79a0b) whose order the same account signs; its revert with code at the signer does not show this token's check failing, so it is not cited. It passes under EIP-8151 alone, so nothing breaks with nobody migrating.
- Ruled out: Paused or unused: paused() is false at the block, and 151 transactions called the address in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
