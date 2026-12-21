---
id: contract-1bf68f77-signed-shortcut-lost
format: 2
title: Gainswap LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bf68f7759c11e6c603871b0735ebd505dd20f65#code
  copies: 2
  family: cdd33723f5eac0b43b564fc4c05d929d
  upgradeable: 'no'
  admin: '0x58f0964e9e5360b58da7b4c0a5b7f5f7c363dc16'
value:
  usd: 21
  whose: operator
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Use approve instead of permit for this LP once the fee account that holds nearly all of it moves to real
  code.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - evidence-1
  - what
- id: recover-match
  bytecode: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  has: 5afa1580156122e9573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061231f5750886001600160a01b0316816001600160a01b031614
  says: permit calls the ecrecover precompile with all gas, then requires the recovered address to be non-zero and
    equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  has: 4761696e737761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''Gainswap: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  fn: name()(string)
  is: Gainswap LP Token
  says: the token's name is Gainswap LP Token
  for:
  - what
- id: supply
  call: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  fn: totalSupply()(uint256)
  is: '242899156029'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: lp-sole-holder
  call: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58f0964e9e5360b58da7b4c0a5b7f5f7c363dc16'
  is: '242899155029'
  says: one EOA holds all LP but 1,000
  for:
  - action
  - whose
- id: lp-locked
  call: '0x1bf68f7759c11e6c603871b0735ebd505dd20f65'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the rest is the locked minimum liquidity
  for:
  - whose
- id: feeto
  call: '0x47a2985d79c9270b73d2f12053999b255df9d650'
  fn: feeTo()(address)
  is: '0x58F0964e9e5360B58DA7b4C0a5B7f5f7c363Dc16'
  says: the sole LP holder is the factory's fee recipient
  for:
  - whose
- id: feesetter
  call: '0x47a2985d79c9270b73d2f12053999b255df9d650'
  fn: feeToSetter()(address)
  is: '0x58F0964e9e5360B58DA7b4C0a5B7f5f7c363Dc16'
  says: 'and the factory''s fee setter: the operator'
  for:
  - whose
- id: holder-eoa
  code: '0x58f0964e9e5360b58da7b4c0a5b7f5f7c363dc16'
  is: empty
  says: the sole LP holder is an EOA
  for:
  - action
- id: holder-nonce
  nonce: '0x58f0964e9e5360b58da7b4c0a5b7f5f7c363dc16'
  is: 29
  says: 'the key has sent transactions: it is live'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bf68f77, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: should be operator: the factory''s feeTo/feeToSetter EOA 0x58f0964e... holds all LP but
    the locked 1,000; action: should be addressed to that single key holder (use approve, not permit, before moving
    0x58f0964e... to code), not to holders in general (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gainswap LP token (unverified, bytecode): permit accepts only a non-zero recovered signer equal to
    the owner, no ERC-1271; open (deadline only); approve works directly. Refuter objected that whose should be
    operator (one EOA, the factory''s feeTo and feeToSetter, holds all LP but the locked 1,000) and the action should
    speak to it: both corrected by the reader, with checks added. Candidate. PQ-19, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gainswap LP token (unverified, bytecode): permit accepts only a non-zero recovered signer equal to the owner, no ERC-1271; open (deadline only); approve works directly. Refuter objected that whose ..."
  claims: "1593839e8e9e4b7bf40a05b20671bcd9563f4dc1097310e85f435094f6f60ec7"
related: []
---

## What happens

The Gainswap LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1bf68f7759c11e6c603871b0735ebd505dd20f65#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1bf68f7759c11e6c603871b0735ebd505dd20f65#code) is in the code and sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead and confirmed in the disassembly. permit (selector 0xd505accf) requires the deadline not to have passed, increments the holder's nonce, hashes the EIP-2612 PERMIT_TYPEHASH (pushed at 0x21fa) into an EIP-712 digest (0x1901 at 0x225b), and calls the ecrecover precompile with all remaining gas (GAS; STATICCALL at 0x22d7). The returned address must be non-zero and equal the owner argument (0x22f7 to 0x231e), else it reverts with 'Gainswap: INVALID_SIGNATURE'; then it sets the allowance. approve (0x095ea7b3) sets msg.sender's allowance with no further guard. No flag, pause or owner setting sits on the permit path; its only guards are the deadline and the nonce. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and no code-size test sits between the recovery and the comparison (0x22d7 to 0x231e).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at 0x22d7), so nothing breaks with nobody migrating.
- Ruled out: an unused copy: totalSupply() at this address is 242,899,156,029 base units and the dossier counts 33 transactions calling it in the 90 days to the block; the family's other address, 0xc1054153b9c0a551442ce183e5118395f34e108f, is its own row.
- Ruled out: a team name for project: the only name is the token's own name, 'Gainswap LP Token'; no line names the team, so project is left empty.
- Ruled out: another signed function: the only call to the ecrecover precompile is the one in permit; the other static calls go to token balanceOf and the factory's feeTo.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
