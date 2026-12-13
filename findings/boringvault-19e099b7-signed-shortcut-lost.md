---
id: boringvault-19e099b7-signed-shortcut-lost
format: 2
title: Turbo ETH holders whose accounts take real code lose permit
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
  address: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x19e099b7aed41fa52718d780dda74678113c0b32#code
  copies: 27
  family: 94042787139162a3d7728d64a19688f5
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 579994
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: name
  call: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  fn: name()(string)
  is: Eclipse Turbo ETH
  says: the token is Eclipse Turbo ETH
  for:
  - what
- id: supply
  call: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  fn: totalSupply()(uint256)
  is: '311829451420653753027'
  says: the token has a supply at the block
  for:
  - what
- id: supply-before
  call: '0x19e099b7aed41fa52718d780dda74678113c0b32'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '318803981579152093044'
  says: the supply was different at block 26,000,000, so it moved
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (ERC20.sol:130,154), no ERC-1271 selector, direct approve at line 68 stays open: PQ-19 fits."
  claims: "ab5723f49e212ef4e97b2937badf528371a392cafb71a51e803973c9ca362ef8"
related: []
---

## What happens

The Eclipse Turbo ETH token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved before the block, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0x19e099b7aed41fa52718d780dda74678113c0b32#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x19e099b7aed41fa52718d780dda74678113c0b32#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer on line 130 and requires it to equal the holder (line 154) before setting the allowance. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() differs between blocks 26,000,000 and 26,438,999.
- Ruled out: a different product from the parent card's earnETH: name() here is Eclipse Turbo ETH, symbol tETH; only the code is the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
