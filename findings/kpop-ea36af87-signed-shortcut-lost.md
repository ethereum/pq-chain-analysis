---
id: kpop-ea36af87-signed-shortcut-lost
format: 2
title: KPOP holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose the signed path; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  name: KPop
  code: verified
  code_url: https://etherscan.io/address/0xea36af87df952fd4c9a05cd792d370909bbda8db#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 457
impact: liveness
action: Tell holders whose accounts will take real code to use approve and delegate directly; permit and delegateBySig
  stop for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - what
- id: approve
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
  - what
- id: delegatebysig-recover
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20Votes.sol
  line: 184
  has: signer := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegatebysig-signer
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20Votes.sol
  lines:
  - 188
  - 198
  has: _delegate(signer, delegatee);
  says: delegateBySig reverts when the precompile returns nothing and otherwise delegates the recovered signer's
    votes
  for:
  - evidence-2
  - what
- id: delegate
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20Votes.sol
  lines:
  - 140
  - 142
  has: _delegate(msg.sender, delegatee);
  says: delegate sets the caller's delegate without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-caller
  source: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  file: solady/src/tokens/ERC20.sol
  lines:
  - 217
  - 218
  has: function transfer(address to, uint256 amount)
  says: holders move their own balances; the tokens are the users'
  for:
  - whose
- id: permit2
  call: '0xea36af87df952fd4c9a05cd792d370909bbda8db'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2's allowance is fixed at the maximum for any holder
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea36af87, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KPOP token: permit and delegateBySig accept ECDSA only; approve and delegate stay open by direct
    call, and Permit2''s allowance is fixed at maximum. INFORMATIONAL PQ-19; project left empty. Refuter agreed;
    no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:448,454) and delegateBySig (ERC20Votes.sol:184-198) check only ecrecover; approve (186-203) and delegate (140-142) remain by direct call; no other card"
  claims: "f769c21e5ecaf60efe01e017f06c5cf2e1fe37446f3bce9eb25bb885c0518675"
related: []
---

## What happens

The KPOP token lets a holder approve a spender by an ECDSA-signed permit, and delegate votes by an ECDSA signature. A holder whose account takes real code loses both signed paths; approve and delegate by direct call still work, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xea36af87df952fd4c9a05cd792d370909bbda8db#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0xea36af87df952fd4c9a05cd792d370909bbda8db#code) sets the delegate of the recovered signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, lines 389-469) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals the owner argument (line 454); then it sets the allowance. delegateBySig (ERC20Votes.sol, lines 145-199) recovers the signer the same way (line 184), reverts when the precompile returns nothing (lines 188-190) and delegates the recovered signer's votes (line 198). Under EIP-8151 the precompile returns nothing for an account with real code, so both revert for such a holder. The same acts stay open by direct call: approve (ERC20.sol lines 186-209) sets the caller's allowance and delegate (ERC20Votes.sol lines 140-142) delegates the caller's votes. KPop.sol adds burn, burnFrom and the zero-address checks, and no other signed path. The token has no owner, proxy or admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig have none; both compare only the precompile's result (ERC20.sol line 454, ERC20Votes.sol lines 184-190).
- Ruled out: a fixed gas amount: both calls forward gas() to the precompile (ERC20.sol line 448, ERC20Votes.sol line 184), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a rated issue: a permit or delegation signature is consumed in the same call that checks it; no party holds one that the contract checks later.
- Ruled out: Permit2 flows: the contract fixes Permit2's allowance at the maximum for every holder (allowance call), so those flows do not depend on this contract's permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
