---
id: pendleaavev3withrewardssyupg-60ac70d1-signed-shortcut-lost
format: 2
title: Pendle SY holders lose permit once their accounts take real code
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
  address: '0x60ac70d1646c7b49840313ef8008bd78f8901d75'
  name: PendleAaveV3WithRewardsSYUpg
  code: verified
  code_url: https://etherscan.io/address/0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65#code
  proxy_of: '0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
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
  source: '0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 144
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x60ac70d1646c7b49840313ef8008bd78f8901d75'
  fn: totalSupply()(uint256)
  is: '96933972'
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
- who: r-60ac70d1-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over the PendleAaveV3WithRewardsSYUpg implementation 0x3702fbd1, whose PendleERC20PermitUpg
    recovers the signer and requires it to equal the owner, next to PendleERC20Upg''s approve. PQ-19 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed; a first refuter had noted my checks
    cited OpenZeppelin''s files rather than the Pendle ones the contract runs, so the card now cites PendleERC20PermitUpg.sol
    lines 51-52 and PendleERC20Upg.sol line 144.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PendleERC20PermitUpg recovers with ECDSA and requires signer == owner (lines 51-52), PendleERC20Upg approve (line 144) grants the caller's allowance, and no ERC-1271 selector exists."
  claims: "5db06a73ccc038ae500b86a2fd1c5bc012849a928e2f3f838432d9a99a5b8f51"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [The implementation](https://etherscan.io/address/0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65#code) recovers the permit signature and requires it to equal the owner named in the call.
- [The same source](https://etherscan.io/address/0x3702fbd11c3caf6e1e21ed00f6fa6d6434404c65#code) approves from the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs the PendleAaveV3WithRewardsSYUpg implementation 0x3702fbd1, whose PendleERC20PermitUpg recovers the signer at line 51 and requires it to equal the owner at line 52; PendleERC20Upg's approve (line 144) grants the same allowance from the caller. The token's supply at the proxy is 96,933,972 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
