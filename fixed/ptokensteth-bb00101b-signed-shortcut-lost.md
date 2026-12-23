---
id: ptokensteth-bb00101b-signed-shortcut-lost
format: 2
title: pstETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb00101b19c0b1511730aca582fbcc3c25fe9e9e'
  name: PTokenStETH
  code: verified
  code_url: https://etherscan.io/address/0x4d9573871c38328ce378301a148b4c5c68a3dc43#code
  proxy_of: '0x4d9573871c38328ce378301a148b4c5c68a3dc43'
  copies: 1
value:
  usd: 792
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, or accept ERC-1271 in permit, before their accounts take real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x4d9573871c38328ce378301a148b4c5c68a3dc43'
  file: contracts/protocol/tokenization/PToken.sol
  line: 277
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit accepts only an ECDSA signature recovering to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4d9573871c38328ce378301a148b4c5c68a3dc43'
  file: contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 169
  - 176
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xbb00101b19c0b1511730aca582fbcc3c25fe9e9e'
  fn: totalSupply()(uint256)
  is: '298623955601135903'
  says: the token has holders at the block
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
- who: r-bb00101b-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs implementation 0x4d957387 (PTokenStETH). permit (PToken.sol lines 248-280) builds
    the EIP-712 digest and requires owner == ecrecover(digest, v, r, s), then sets the allowance. approve (IncentivizedERC20.sol
    lines 169-176) sets the caller''s allowance directly. Under EIP-8151 ecrecover returns nothing for an account
    with real code, so its permits fail; approve from that account still works. The token is in use: its total supply
    is nonzero at the block. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit only accepts owner == ecrecover (no ERC-1271 path) and approve stays open by a direct call, both backed by re-run source checks; PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "f7869142e4b46284db5f1210ba725ae767ada8462163b0e5af50c649f63c65c3"
related: []
---

## What happens

This pstETH token lets a holder approve a spender by an ECDSA-signed permit, checked against the holder's address. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x4d9573871c38328ce378301a148b4c5c68a3dc43#code) requires owner == ecrecover(digest, v, r, s), with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x4d9573871c38328ce378301a148b4c5c68a3dc43#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x4d957387 (PTokenStETH). permit (PToken.sol lines 248-280) builds the EIP-712 digest and requires owner == ecrecover(digest, v, r, s), then sets the allowance. approve (IncentivizedERC20.sol lines 169-176) sets the caller's allowance directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permits fail; approve from that account still works. The token is in use: its total supply is nonzero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with owner only (PToken.sol line 277).
- Ruled out: an unused implementation: the proxy's total supply is nonzero at the block.
- Ruled out: a fixed gas amount: permit uses the ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
