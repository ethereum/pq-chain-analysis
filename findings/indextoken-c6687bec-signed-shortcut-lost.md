---
id: indextoken-c6687bec-signed-shortcut-lost
format: 2
title: Index holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6687becac64ee65f07d28996d7f19018637ed1e'
  name: IndexToken
  code: verified
  code_url: https://etherscan.io/address/0xc6687becac64ee65f07d28996d7f19018637ed1e#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2008a397ffb9e5c46074dbbce4f16cb28f7c2f14'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: the permit signature is recovered
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x2008a397ffb9e5c46074dbbce4f16cb28f7c2f14'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x2008a397ffb9e5c46074dbbce4f16cb28f7c2f14'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc6687becac64ee65f07d28996d7f19018637ed1e'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6687bec, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: non-blocking: the card does not add that an EIP-7702 delegation keeps working, which AUTHOR.md asks
    for where a reader could worry; its ''real code'' wording keeps every claim true.'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 44-byte Solady minimal proxy that delegatecalls the IndexToken implementation 0x2008a397; its
    permit recovers the signer and requires it to equal the owner, approve grants the same allowance from the caller,
    and no ERC-1271 selector exists. PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    The refuter agreed: a real EIP-2612 signature is accepted and a changed value reverts InvalidPermit.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit recovers the signer and requires it to equal the owner (Solady ERC20.sol lines 351-357), approve (line 172) grants the same allowance from the caller, and no ERC-1271 selector exists."
  claims: "0fb734b5541cc2de6b05e7d08bd77da7ab870c2f02fab8d28b1b40d93600879a"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [The implementation](https://etherscan.io/address/0x2008a397ffb9e5c46074dbbce4f16cb28f7c2f14#code) recovers the permit signature and requires it to equal the owner named in the call.
- [The same source](https://etherscan.io/address/0x2008a397ffb9e5c46074dbbce4f16cb28f7c2f14#code) approves from the caller with no signature, so a holder keeps the direct path.

## Reviewer notes

### Mechanism

The proxy runs the implementation 0x2008a397ffb9e5c46074dbbce4f16cb28f7c2f14. Its permit recovers the signer at line 351 and requires it to equal the owner at line 357; approve at line 172 grants the same allowance from the caller. The token's supply at this address is 1000 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
