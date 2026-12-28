---
id: token-ca5cade3-signed-shortcut-lost
format: 2
title: Cascade holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for a holder that moves to real code; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xca5cade3ae2bd59e7cd16828aea80c23b34bc000#code
  copies: 2
  family: 2c4638abaf128c29b8bc39afd2a459ae
  upgradeable: 'no'
  admin: '0x51e1c46e60ec459ec5d4e0a3e0b9bde61807397d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate with a direct delegate call, not a signature, once their accounts take real code.
evidence_level: source
checks:
- id: symbol
  call: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  fn: symbol()(string)
  is: CADE
  says: the token's symbol is CADE
  for:
  - what
- id: dbs
  source: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-use
  source: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 162
  has: _delegate(signer, delegatee);
  says: the recovered signer's delegate is set
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate sets the caller's delegate with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  file: src/Token.sol
  line: 94
  has: if (from != address(0) && !allowed[address(0)] && !allowed[from]) revert TokenTransferProhibited();
  says: transfers need the sender, or everyone, to be allowed
  for:
  - what
- id: supply
  call: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the supply is 1e27 units
  for:
  - evidence-2
  - what
- id: safe-bal
  call: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe7fc43b60699d20c9ddd2295f0e51398fbbd53a6'
  is: 1000000000000000000000000000
  says: the Safe holds the whole supply
  for:
  - evidence-2
  - what
- id: safe-code
  code: '0xe7fc43b60699d20c9ddd2295f0e51398fbbd53a6'
  is: contract
  says: the holder is a contract (a Safe proxy)
  for:
  - evidence-2
  - what
- id: pending
  call: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  fn: pendingOwner()(address)
  is: '0xe7fc43b60699d20c9ddd2295f0e51398fbbd53a6'
  says: the Safe is the pending owner
  for:
  - evidence-2
- id: allow-all
  call: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  fn: allowed(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: transfers are not open to everyone
  for:
  - what
- id: allow-safe
  call: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  fn: allowed(address)(bool)
  args:
  - '0xe7fc43b60699d20c9ddd2295f0e51398fbbd53a6'
  is: false
  says: the Safe is not allowed to transfer
  for:
  - what
- id: tx-move
  tx: '0xdf2cf0960c85654ca8a1730149a62e7521d2265b8f4138b0b6810f0f95c9e7d6'
  to: '0xca5cade3ae2bd59e7cd16828aea80c23b34bc000'
  ok: true
  says: the owner's transfer of the supply to the Safe succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ca5cade3, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cascade token (CADE): only delegateBySig is signed, ECDSA only; delegate works directly. A 5-of-8
    Safe holds the supply. PQ-19, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig is ECDSA-only and delegate stays direct; the Safe's balance and the closed transfers are read: PQ-19, INFORMATIONAL."
  claims: "4e11fd3e42383bd3b23cb2fb5e1d25e34ef382ff87f8fc760796b892537f2cac"
related: []
---

## What happens

The Cascade token lets a holder pick its vote delegate by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working. Today a Safe holds the whole supply, and transfers stay closed to it.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xca5cade3ae2bd59e7cd16828aea80c23b34bc000#code) recovers the signer with ECDSA and sets that signer's delegate; delegate does the same for the caller.
- The [owner moved the whole supply to a Safe](https://etherscan.io/tx/0xdf2cf0960c85654ca8a1730149a62e7521d2265b8f4138b0b6810f0f95c9e7d6), which is also the pending owner.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol, lines 144-163) recovers the signer of an EIP-712 delegation with ECDSA.recover (line 155), uses that signer's nonce and calls _delegate(signer, delegatee). delegate (lines 136-139) calls _delegate for msg.sender with no signature. ECDSA.recover has no ERC-1271 branch, so under EIP-8151 a holder whose account has real code cannot use delegateBySig without a vouch, and still delegates with a direct call. Token._update (Token.sol, line 94) refuses transfers unless allowed[address(0)] or allowed[from]; at the block allowed[0] and allowed[Safe] are false, so only the owner, which holds none, could transfer. The genesis supply of 1e27 sits in a Safe 1.4.1 (5 of 8), which is pendingOwner and has not accepted. inflate() was never called (timestamp 0), so a mint above genesis reverts today; the owner, an EOA with nonce 5, can call inflate, mint or allow, and the Safe can accept ownership, so the path is not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig uses ECDSA.recover only (Votes.sol, line 155).
- Ruled out: a permit: the token is ERC20Votes without ERC20Permit; delegateBySig is the only signed function.
- Ruled out: a closed path: the owner EOA is live (nonce 5) and can allow transfers or inflate and mint; the Safe can accept ownership.
- Ruled out: anything breaking with nobody migrating: no fixed gas amount and no signed call by anyone at the block; the five calls in January 2026 were the deployment and owner setup.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
