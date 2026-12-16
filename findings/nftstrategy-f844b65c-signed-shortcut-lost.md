---
id: nftstrategy-f844b65c-signed-shortcut-lost
format: 2
title: Token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve stays open; an EIP-7702 delegation
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  name: NFTStrategy
  code: verified
  code_url: https://etherscan.io/address/0xf844b65cda0630b8aba4d092ebfec0a82b317384#code
  copies: 3
  family: e4c2fac41e16cb0a2a3690bdb038260b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: code
  code: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  is: contract
  bytes: 8678
  says: the address holds the token's runtime code
  for:
  - name
  - what
- id: supply
  call: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a supply, so holders exist to approve spenders
  for:
  - what
- id: no-1271
  bytecode: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: inherits
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/NFTStrategy.sol
  line: 15
  has: contract NFTStrategy is ERC20, ReentrancyGuard {
  says: the token inherits the ERC20 that defines permit and approve
  for:
  - what
- id: permit-fn
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token has permit
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit reverts past the caller's deadline
  for:
  - what
- id: nonce
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 427
  has: let nonceValue := sload(nonceSlot)
  says: permit reads the owner's nonce
  for:
  - what
- id: ecrecover
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ECDSA precompile, forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-cmp
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: the token has approve
  for:
  - evidence-2
  - justification
  - what
- id: approve-caller
  source: '0xf844b65cda0630b8aba4d092ebfec0a82b317384'
  file: src/NFTStrategyFactory/tokens/ERC20.sol
  line: 202
  has: mstore(0x00, caller())
  says: approve keys the allowance by the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f844b65c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Token holders whose accounts take real
    code lose permit approvals. The refuter agreed; after its answer (kept as refute-before-edit.json) the card
    was rebased on the verified source NFTStrategy, which the first card check had found, with no change to its
    claims; the second card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20.sol permit (389-466) recovers via precompile 1 and reverts unless it equals owner (454), no 1271 selector; approve (186-209) keys allowance by caller (202); NFTStrategy overrides neither"
  claims: "7fb8746e647b381ae63c8a09893842b1da114ab7fd6f4ca7590cc647aa09aff8"
related: []
---

## What happens

This ERC-20 token lets a holder approve a spender by calling approve or by a signed permit. Permit recovers the signer with ECDSA, checks only the deadline and the owner's nonce, and never asks the account. Once a holder's account takes real code, permit fails for it and approve still works.

## Evidence

- [Permit](https://etherscan.io/address/0xf844b65cda0630b8aba4d092ebfec0a82b317384#code) calls the ECDSA precompile and reverts unless it returns the owner; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0xf844b65cda0630b8aba4d092ebfec0a82b317384#code) sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

NFTStrategy inherits ERC20 (NFTStrategy.sol line 15). permit (ERC20.sol lines 389-466) refuses a Permit2 allowance other than unlimited, reverts PermitExpired past the deadline (415), reads the owner's nonce (427), builds the EIP-712 digest, calls precompile 1 with all gas (448) and reverts InvalidPermit unless the returned word equals the owner (454); it then bumps the nonce, writes the allowance and logs Approval. approve (186-209) writes the allowance keyed by the caller (202) with the same Permit2 rule. No stored flag, pause or phase is read on the permit path, so it is live at the block for any holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f appears in the runtime code, and permit has no branch for an owner with code (lines 389-466).
- Ruled out: a fixed gas amount: the recovery forwards all gas (line 448).
- Ruled out: a proxy or an implementation: the address runs the token's own code, with no delegatecall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
