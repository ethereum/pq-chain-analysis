---
id: wrappedasset-86b495e4-signed-shortcut-lost
format: 2
title: wJAAA holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86b495e4cb00ab18ad94bfd7920479cc79e8ebfe'
  name: WrappedAsset
  code: verified
  code_url: https://etherscan.io/address/0x949a1d8bb6d79af138ccf9836af9f846180a7f9a#code
  proxy_of: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  copies: 5
  family: 268732a9dfd1497582af6dc514746ff4
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x86b495e4cb00ab18ad94bfd7920479cc79e8ebfe'
  fn: symbol()(string)
  is: wJAAA
  says: the token's symbol is wJAAA
  for:
  - what
- id: supply-now
  call: '0x86b495e4cb00ab18ad94bfd7920479cc79e8ebfe'
  fn: totalSupply()(uint256)
  is: '2154141761590'
  says: the token has a supply at the block
  for:
  - what
- id: supply-before
  call: '0x86b495e4cb00ab18ad94bfd7920479cc79e8ebfe'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '3013899365691'
  says: the supply was different at an earlier block
  for:
  - what
- id: no-1271
  bytecode: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x949a1d8bb6d79af138ccf9836af9f846180a7f9a'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires holder (ERC20.sol:448,454); no ERC-1271; direct approve (line 186) remains, matching PQ-19; supply moved."
  claims: "3e0dfbe7d4118e9072145e781bde4218eece7fe8bd1f28ff3e4ad42cffa5804b"
related: []
---

## What happens

The wJAAA token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The supply moved between blocks 25,000,000 and 26,438,999, so the token is in use.

## Evidence

- [permit](https://etherscan.io/address/0x949a1d8bb6d79af138ccf9836af9f846180a7f9a#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x949a1d8bb6d79af138ccf9836af9f846180a7f9a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy whose implementation slot holds 0x949a1d8b... (WrappedAsset, Solady ERC20). permit (lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol, line 389) recovers the signer on line 448 and requires it to equal the holder (line 454) before setting the allowance. approve (line 186) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation's code, and permit has no such branch.
- Ruled out: an unused copy: totalSupply() differs between blocks 25,000,000 and 26,438,999.
- Ruled out: another signed function: WrappedAsset.sol adds no recovery; only permit recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
