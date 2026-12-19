---
id: contract-2dc58647-signed-shortcut-lost
format: 2
title: SoulSwap LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  name: "SoulSwapPair"
  code: verified
  code_url: https://etherscan.io/address/0x2dc5864730caf038d63a24d9117996c1b3a18930#code
  copies: 2
  family: 60f739ecc974d09635539bc35c9d14e2
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell LP holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: name()(string)
  is: SoulSwap LP
  says: the token names itself SoulSwap LP
  for:
  - what
- id: permit
  selector: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the standard EIP-2612 Permit message
  for:
  - what
- id: invalid-sig
  bytecode: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  has: 536f756c537761703a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with SoulSwap: INVALID_SIGNATURE when the recovered signer does not match'
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  has: 508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after the recovery, the recovered address is compared with the owner argument of permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: approve(address,uint256)
  says: a holder can set the same allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: all-gas
  bytecode: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  has: 6020604051602081039080840390855afa
  says: the recovery call forwards all remaining gas
  for:
  - notes
- id: burn
  selector: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: burn(address)
  says: LP holders redeem the pool's reserves by burning their tokens, so what the pool holds is theirs
  for:
  - notes
- id: tx-permit
  tx: '0x3068fe43d5102a50fd5291344b67df4ec5cae66cae03ac38494d47ef0f1a7c69'
  to: '0x2a8b48a8b8a8a8e4a184280333c418bcdce72de9'
  ok: true
  says: a router call removed liquidity with a permit on this LP token (it emitted this token's Approval for the
    holder)
  for:
  - evidence-2
- id: pair-factory
  call: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: factory()(address)
  is: '0x794d858b0b152fb68a5ce465451d729effa67f08'
  says: the pair's factory
  for:
  - whose
- id: feeto
  call: '0x794d858b0b152fb68a5ce465451d729effa67f08'
  fn: feeTo()(address)
  is: '0xfd63bf84471bc55dd9a83fdfa293ccbd27e1f4c8'
  says: the factory's protocol fee recipient is 0xfd63...
  for:
  - whose
- id: lp-holder
  call: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd63bf84471bc55dd9a83fdfa293ccbd27e1f4c8'
  is: 189074972317987364
  says: the fee recipient holds the LP supply less 1,000
  for:
  - whose
- id: lp-supply
  call: '0x2dc5864730caf038d63a24d9117996c1b3a18930'
  fn: totalSupply()(uint256)
  is: 189074972317988364
  says: total LP supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2dc58647, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the factory''s feeTo (SoulSwap''s own fee recipient) holds all but the 1,000 minimum liquidity
    of the LP supply, so value.whose should be operator, not users (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SoulSwap LP token: permit recovers with ECDSA and requires the owner, no ERC-1271 path; approve
    does the same act by a direct call, so PQ-19, re-rated from the old LOW to INFORMATIONAL. The refuter objected
    that the LP supply less 1,000 is held by the factory''s feeTo, SoulSwap''s own fee recipient: the reader changed
    whose from users to operator, with the refuter''s checks. Copy in use 0x9e398931c045579e50e26015522798a12ae546cf
    (same code) is listed on the task, no row. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (all gas), requires recovered != 0 and == owner else INVALID_SIGNATURE; approve exists; cited tx is removeLiquidityETHWithPermit with this pair's Approval."
  claims: "3a86d79dd5cc361fc0a198c1d10d34f7b1ebfe6537cf6a863ce1845281267180"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the permit typehash, the owner-bound recovery with its INVALID_SIGNATURE text, a real permit liquidity removal and the direct approve are all checked at the block"
  claims: "0fd4ec53bf586e486fc2d41498ed94667d7d97e41bcd689e58b3431f80777ef3"
related: []
---

## What happens

This SoulSwap pool's LP token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x2dc5864730caf038d63a24d9117996c1b3a18930#code) has permit, which recovers the signer and reverts unless it is the owner named in the call, and approve.
- A [router call](https://etherscan.io/tx/0x3068fe43d5102a50fd5291344b67df4ec5cae66cae03ac38494d47ef0f1a7c69) removed a holder's liquidity with a signed permit for this LP token.

## Reviewer notes

### Mechanism

Code of a Uniswap V2 style pair (name() returns SoulSwap LP, factory 0x794d858b0b152fb68a5ce465451d729effa67f08). permit (0xd505accf) checks the deadline (SoulSwap: EXPIRED), builds the EIP-712 digest with the standard Permit typehash (PERMIT_TYPEHASH() returns 0x6e71edae...), calls the ecrecover precompile with all remaining gas, then requires recovered != 0 and recovered == the owner argument, else reverts with SoulSwap: INVALID_SIGNATURE; on success it sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account takes real code recovers to nothing, so permit reverts for it; approve, or removeLiquidity after approve, stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call passes GAS to STATICCALL (bytecode 6020604051602081039080840390855afa), so the new price breaks nothing with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a signature checked later by another party: permit is checked and used in the same call.
- Ruled out: the same code also runs at 0x9e398931c045579e50e26015522798a12ae546cf (another SoulSwap LP pair, token0 0x34862060eff6da2af04d382c209a433279377d16); its state is its own and it is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
