---
id: bladeapproximateexchange-719df930-signed-shortcut-lost
format: 2
title: Blade LP holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for an LP holder that moves its account to real code, and a direct approve does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  name: BladeApproximateExchange
  code: verified
  code_url: https://etherscan.io/address/0x719df930aec4fe1202e1356720c74f3a830c726b#code
  copies: 2
  family: e031608b35f7be3af2b1756dfd13de87
  upgradeable: 'no'
  admin: '0xd8cc0304de58fce5147796606db14500d94b5ef2'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve directly, not by permit, once their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: permit
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA and reverts unless it equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 130
  has: address owner = _msgSender();
  says: approve sets an allowance from the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: supply
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: totalSupply()(uint256)
  is: '4554379600000000512'
  says: the LP supply is 4.55 tokens
  for:
  - what
  - whose
- id: pool-lp
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x719df930aec4fe1202e1356720c74f3a830c726b'
  is: '4554379600000000512'
  says: the pool itself holds the whole LP supply
  for:
  - what
  - whose
- id: vest
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: vestingDeposits(address)(uint256,uint256)
  args:
  - '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is:
  - '1760659211'
  - '4554379600000000512'
  says: one depositor's vested deposit holds all 4.55 LP tokens
  for:
  - what
  - whose
- id: canunlock
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: canUnlockDeposit(address)(bool)
  args:
  - '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is: true
  says: that deposit can be unlocked now
  for:
  - what
- id: lp-code
  code: '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is: empty
  says: the depositor's account has no code today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-719df930, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Blade pool LP token (verified, OZ 5 ERC20Permit): permit is ECDSA-only with no ERC-1271, and
    approve does the same act. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed; the immutable quote signer is
    the separate fixed-signer card. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit.permit (lines 61-64) needs ECDSA.recover == owner and is not overridden; ERC20.approve (126-130) uses msg.sender; no 1271; LP state matches the node"
  claims: "59ed700b5e08ad3ac2cda69b8bcdf34142be9fc7d7002705bb1e7de35489b042"
related: []
---

## What happens

The pool's LP token accepts a permit: an approval signed with the holder's ECDSA key, with no ERC-1271 path. A holder whose account takes real code can no longer sign one; a direct approve still works. All LP tokens sit in one vested deposit that its depositor can unlock now.

## Evidence

- [permit](https://etherscan.io/address/0x719df930aec4fe1202e1356720c74f3a830c726b#code) reverts unless ECDSA recovers the named owner; [approve](https://etherscan.io/address/0x719df930aec4fe1202e1356720c74f3a830c726b#code) needs no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 5 ERC20Permit.sol, lines 44-67) hashes the EIP-712 permit, recovers it with ECDSA.recover (line 61) and reverts ERC2612InvalidSigner unless the recovered address equals the owner named in the call (lines 62-64), then approves. There is no ERC-1271 branch; the runtime code holds no 0x1626ba7e. Under EIP-8151 recovery returns nothing for an owner whose account has real code, so its permit reverts; ERC20.approve (lines 126-130) approves from msg.sender with no signature, so the same allowance stays reachable by a direct call. permit is not behind marketIsRunning. At the block the LP supply is 4.55 tokens, all held by the pool for one vested deposit of 0xe60e...f3df that can be unlocked now; that depositor has no real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol lines 61-64) and the code holds no 0x1626ba7e.
- Ruled out: a closed path: permit carries no pause or market guard, and LP tokens exist (a vested deposit that can be unlocked now).
- Ruled out: a break with nobody migrating: the dossier lists no replay of this code.
- Ruled out: the designated quote signer, an immutable that swaps, deposits and single-asset withdrawals depend on, is a separate issue with its own card on this address (fixed-signer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
