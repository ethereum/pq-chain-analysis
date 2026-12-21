---
id: contract-02adba76-signed-shortcut-lost
format: 2
title: BORGZ holders lose signed permit approvals once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02adba76f82311dbd3a0cdda2e27a6567b21fc08'
  code: bytecode
  code_url: https://etherscan.io/address/0x02adba76f82311dbd3a0cdda2e27a6567b21fc08#code
  copies: 33
  family: 56bba65dd1dddc2dc1e5a369e9ef6d4b
  admin: '0xc88a72ebb1927bb63975acab65d337e40d2e4a73'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, after moving a holder account to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x02adba76f82311dbd3a0cdda2e27a6567b21fc08'
  has: 73c931ea35093de3cd045f69258f107cd567fe47595af4
  says: the address is a minimal clone that delegates every call to the LaunchToken implementation
  for:
  - what
- id: is-token
  source: '0xc931ea35093de3cd045f69258f107cd567fe4759'
  file: src/pools/PrecisionLauncher.sol
  line: 26
  has: contract LaunchToken is ERC20, Ownable {
  says: LaunchToken is a Solady ERC-20 token
  for:
  - what
- id: name
  call: '0x02adba76f82311dbd3a0cdda2e27a6567b21fc08'
  fn: symbol()(string)
  is: BORGZ
  says: the clone is initialized as the BORGZ token
  for:
  - what
- id: supply
  call: '0x02adba76f82311dbd3a0cdda2e27a6567b21fc08'
  fn: totalSupply()(uint256)
  is: '999999999999999999999816483'
  says: the token has a supply held by its holders
  for:
  - what
  - whose
- id: permit-recover
  source: '0xc931ea35093de3cd045f69258f107cd567fe4759'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xc931ea35093de3cd045f69258f107cd567fe4759'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc931ea35093de3cd045f69258f107cd567fe4759'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xc931ea35093de3cd045f69258f107cd567fe4759'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 path
  for:
  - what
- id: permit2-1271
  source: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  line: 43
  has: IERC1271(claimedSigner).isValidSignature(hash, signature)
  says: Permit2 asks a signer with code through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02adba76, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BORGZ clone of LaunchToken (Solady ERC20): permit recovers only the holder, approve stays open; INFORMATIONAL
    PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit recovers with ecrecover and reverts unless it equals owner (ERC20.sol 389-466); approve needs no signature; the clone delegates to LaunchToken 0xc931\u20264759"
  claims: "6291c51517b2c61155d3774ea6a9b5667543b3ce27af96bc0cfb2c76965b8bbc"
related: []
---

## What happens

BORGZ is a launched ERC-20 token whose permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0xc931ea35093de3cd045f69258f107cd567fe4759#code) recovers the signer with ecrecover and reverts unless it equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone that delegates every call to the LaunchToken implementation 0xc931ea35093de3cd045f69258f107cd567fe4759 (Solady ERC20). permit (lib/solady/src/tokens/ERC20.sol, lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); it then sets the allowance. There is no ERC-1271 branch. approve (line 186) sets an allowance for msg.sender with no signature. At the block the clone is initialized: name borgz, symbol BORGZ, total supply 999999999999999999999816483 raw units. The gas forwarded to the precompile is gas(), not a constant, so the higher recovery price breaks nothing by itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: permit forwards gas() to the precompile (line 448), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path in the token: the implementation code has no isValidSignature selector.
- Ruled out: an unused address: the clone is initialized, with symbol BORGZ and a total supply of 999999999999999999999816483 raw units at the block.
- Ruled out: Permit2 as another signed path: the token gives Permit2 an infinite allowance, and Permit2 asks a signer with code through ERC-1271 (SignatureVerification.sol line 43); not written on the card because it is Permit2's behaviour, not this token's.
- Ruled out: copies: 32 more addresses run the same implementation; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
