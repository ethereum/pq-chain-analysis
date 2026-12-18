---
id: fwastrategy-1dd6bcf8-signed-shortcut-lost
format: 2
title: FWASTR holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed permit shortcut by moving its account to real code; approve still sets
  the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  name: FWAStrategy
  code: verified
  code_url: https://etherscan.io/address/0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae#code
  copies: 2
  family: 12277bbb9df2e185c97b708b29561852
  upgradeable: 'no'
  admin: '0xb61017896cbf5e9ff0880f53fb2d8f4d26b52a78'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell FWASTR holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: inherits
  source: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  file: src/FWAStrategy.sol
  line: 27
  has: contract FWAStrategy is Ownable, ReentrancyGuard, ERC20 {
  says: the token inherits Solady's ERC20, which defines permit and approve
  for:
  - notes
- id: permit-fn
  selector: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - action
  - evidence-1
  - what
- id: permit-body
  source: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  file: src/imports/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: function permit(
  says: permit is defined in the token's ERC-20 source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  file: src/imports/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls ecrecover (address 0x01) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  file: src/imports/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  file: src/imports/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a public function in the token's ERC-20 source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-caller
  source: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  file: src/imports/solady/src/tokens/ERC20.sol
  lines:
  - 202
  - 203
  has: mstore(0x00, caller())
  says: approve stores an allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  fn: symbol()(string)
  is: FWASTR
  says: the token's symbol is FWASTR
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a total supply at this block: it is in use here'
  for:
  - evidence-3
- id: trading
  call: '0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae'
  fn: tradingEnabled()(bool)
  is: true
  says: trading is enabled at this block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1dd6bcf8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FWASTR at 0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae: Solady permit recovers the signer with
    ecrecover and compares it with the named holder, with no ERC-1271 path; approve (ERC20.sol line 186) sets the
    caller''s own allowance. LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses
    only permit; direct approve still works. Total supply 1e27 and tradingEnabled true at block 26,438,999. The
    refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit recovers the signer and requires it to equal the named holder (line 454), while approve stores the caller's own allowance (lines 202-203); the PQ-19 migration notice holds."
  claims: "46f5415ab7c89c8bb121d34d8a883cf96dd28cdcd6ca1cc7ad587637009ba5fc"
related: []
---

## What happens

FWASTR is an ERC-20 token with trading enabled. Its permit function recovers the signer with ECDSA and requires it to equal the holder named in the call, with no ERC-1271 path. A holder whose account takes real code loses permit; direct approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae#code) calls ecrecover and requires the returned address to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x1dd6bcf8fe93e704c274c6d5e44642c0be245eae#readContract) has a total supply of 1,000,000,000 tokens and trading is enabled.

## Reviewer notes

### Mechanism

FWAStrategy is an ERC-20 (FWAStrategy.sol line 27) that inherits Solady's ERC20 and does not override permit or approve. permit (src/imports/solady/src/tokens/ERC20.sol, lines 389-469) builds the EIP-712 digest, calls ecrecover with staticcall(gas(), 1, ...) on line 448 forwarding all gas, requires the returned address to equal the owner named in the call on line 454 (reverting InvalidPermit otherwise), then increments the nonce and stores the allowance (lines 459-463). It never calls the holder's account, and no ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing once the holder's account has real code, so returndatasize is 0 and the comparison fails; an EIP-7702 delegation still recovers. approve (ERC20.sol, line 186) writes the caller's own allowance (lines 202-203) without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path for holders with real code: neither isValidSignature selector is in the bytecode and the permit source has no such branch (no-1271, no-1271-legacy, permit-body).
- Ruled out: Not a fixed-gas or activation-day break: the precompile call forwards all gas with staticcall(gas(), 1, ...), so the extra 3,100 gas does not fail a signature (recover).
- Ruled out: Not an own-signature-only exit or a stored signer: the recovered address is compared with the owner argument named in the call, and approve sets the same allowance by a direct call (match, approve-body, approve-caller).
- Ruled out: Not another signed function: the verified sources recover no signature except permit, and FWAStrategy inherits ERC20 without overriding permit or approve (inherits).
- Ruled out: Not an unused address or an implementation: this is the token itself, with total supply and trading enabled at the block (supply, trading, symbol).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
