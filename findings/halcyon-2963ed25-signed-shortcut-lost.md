---
id: halcyon-2963ed25-signed-shortcut-lost
format: 2
title: Halcyon holders whose accounts take real code lose permit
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
  address: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  name: Halcyon
  code: verified
  code_url: https://etherscan.io/address/0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b#code
  copies: 3
  family: d5c59bb77f7a302c0a4922ef9fa4bb18
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  file: Halcyon.sol
  line: 1596
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  file: Halcyon.sol
  line: 1611
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  file: Halcyon.sol
  line: 1612
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  file: Halcyon.sol
  lines:
  - 1298
  - 1301
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-plain
  source: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  file: Halcyon.sol
  lines:
  - 404
  - 406
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover directly and treats an empty result as an invalid signature
  for:
  - what
- id: supply
  call: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: 'the token''s total supply is 10,000,000 HALC: it is in use here'
  for:
  - notes
- id: symbol
  call: '0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b'
  fn: symbol()(string)
  is: HALC
  says: the token's symbol is HALC
  for:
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
- who: r-2963ed25, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Halcyon (HALC) at 0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b: permit recovers the signer with
    ECDSA/ecrecover and requires signer == owner (Halcyon.sol lines 1596-1616; ecrecover at lines 404-406); approve
    sets the caller''s own allowance directly (lines 1298-1301). No ERC-1271 selector exists and the recovery has
    no fixed gas cap. A valid permit succeeds at the block and a mismatched owner reverts ERC20Permit: invalid signature;
    direct approve succeeds. A holder whose account takes real code loses permit, while an EIP-7702 delegation keeps
    working and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. totalSupply is 10,000,000 HALC,
    not paused, holds 0 ETH and 0 priced tokens; not a proxy. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/pause facts match the node."
  claims: "a5bf9f1f83dce415dbbbbf9d56be867330f71d9c999987a5a793d737ceefcbad"
related: []
---

## What happens

The HALC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2963ed254c9cc88f807662cf57dfa9246a0f3a6b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Halcyon.sol, line 1596) builds its EIP-712 digest and recovers the signer on line 1611; the recovered address must equal the holder (line 1612) before the allowance is set. approve (Halcyon.sol, lines 1298-1301) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a fixed gas amount on the recovery: the ECDSA library calls ecrecover directly (Halcyon.sol line 404) and treats an empty result as an invalid signature (line 405); permit forwards the remaining gas.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000 HALC.
- Ruled out: Copies: the header lists 3 addresses running this code; this card is about this address alone.
- Ruled out: a rated issue: permit is checked in the same call that uses it and approve does the same act directly, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
