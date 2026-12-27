---
id: scgai-93af10e7-signed-shortcut-lost
format: 2
title: SCGAI holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder with real code; approve and delegate by direct call keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  name: SCGAI
  code: verified
  code_url: https://etherscan.io/address/0x93af10e74f46f8f50e940d8f483f8e6f640f3d91#code
  copies: 1
  upgradeable: 'no'
  admin: '0x039ca630f1b8c0c4f4952c343cbbf4f02fa491ea'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: source
checks:
- id: inherits
  source: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  file: contracts/SCGAI.sol
  lines:
  - 16
  - 19
  has: ERC20Permit,
  says: SCGAI inherits ERC20Permit and ERC20Votes
  for:
  - what
- id: permit
  source: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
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
- id: delegatebysig
  source: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the supply is 100 billion tokens
  for:
  - whose
- id: owner
  call: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  fn: owner()(address)
  is: '0x039ca630f1b8c0c4f4952c343cbbf4f02fa491ea'
  says: the owner at the block
  for:
  - whose
- id: owner-balance
  call: '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  fn: balanceOf(address)(uint256)
  args:
  - '0x039ca630f1b8c0c4f4952c343cbbf4f02fa491ea'
  is: '85000000000000000000000000000'
  says: the owner holds 85 billion of the 100 billion tokens; the rest is with other holders
  for:
  - whose
- id: owner-eoa
  code: '0x039ca630f1b8c0c4f4952c343cbbf4f02fa491ea'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x039ca630f1b8c0c4f4952c343cbbf4f02fa491ea'
  is: 10
  says: the owner has sent 10 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x93af10e74f46f8f50e940d8f483f8e6f640f3d91'
  is: 0
  says: the token contract holds no ETH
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
- who: r-93af10e7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit and delegateBySig are ECDSA-only, and approve and delegate stay open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate do both acts by a direct call: PQ-19, INFORMATIONAL."
  claims: "275075c84d8ec13c450342a5076e39dc5c1a0bf8b26c1d5c295b8bb519142787"
related: []
---

## What happens

The SCGAI token lets a holder approve a spender with a signed permit, or delegate votes with a signature, both checked with ECDSA. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working, and approve and delegate by direct call stay open.

## Evidence

- [permit](https://etherscan.io/address/0x93af10e74f46f8f50e940d8f483f8e6f640f3d91#code) recovers the signer with ECDSA and requires it to be the owner; approve does the same by direct call.
- [delegateBySig](https://etherscan.io/address/0x93af10e74f46f8f50e940d8f483f8e6f640f3d91#code) delegates the votes of the recovered signer; delegate does it for the caller.

## Reviewer notes

### Mechanism

SCGAI (SCGAI.sol) inherits OpenZeppelin 5 ERC20Permit and ERC20Votes. permit (ERC20Permit.sol, lines 44-67) recovers the EIP-712 signer with ECDSA.recover and reverts unless it equals owner, then sets the allowance. delegateBySig (Votes.sol, lines 143-162) recovers the signer, uses its nonce and delegates its votes. Neither path asks ERC-1271. Under EIP-8151 a holder whose account has real code no longer recovers, so both revert for it, unless its wallet vouches in the same transaction under the amended text. approve (ERC20.sol, lines 126-130) and delegate (Votes.sol, lines 135-138) do the same acts for msg.sender with no signature. At the block the token is not paused, the owner is an EOA with nonce 10, and it holds 85 of the 100 billion tokens; the contract itself holds no ETH and none of the priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call ECDSA.recover only (ERC20Permit.sol line 61, Votes.sol line 154).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover uses the ecrecover built-in with all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: a permit or delegation acts at once, and the holder can always approve or delegate again by direct call.
- Ruled out: a paused token: paused() is false at the block, so the direct paths are open; transfers would stop only if the owner pauses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
