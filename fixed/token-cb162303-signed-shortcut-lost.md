---
id: token-cb162303-signed-shortcut-lost
format: 2
title: WorldCup token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb162303cfc9da417e537115dd71e477903ec595'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0xcb162303cfc9da417e537115dd71e477903ec595#code
  copies: 3
  family: fd9390be7c9fc762014fa7f983282dd5
  upgradeable: 'no'
  admin: '0x4a5c357b583779a8c9f1f425ce6ad9c80f6eb51f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: code-here
  code: '0xcb162303cfc9da417e537115dd71e477903ec595'
  is: contract
  bytes: 14513
  says: the address runs its own 14,513 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xcb162303cfc9da417e537115dd71e477903ec595'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xcb162303cfc9da417e537115dd71e477903ec595'
  file: WorldCup1.sol
  line: 1394
  has: function permit(
  says: the permit body __Token__ inherits is defined here
  for:
  - what
- id: recover
  source: '0xcb162303cfc9da417e537115dd71e477903ec595'
  file: WorldCup1.sol
  line: 1430
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xcb162303cfc9da417e537115dd71e477903ec595'
  file: WorldCup1.sol
  line: 1431
  has: if (signer != owner_) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xcb162303cfc9da417e537115dd71e477903ec595'
  file: WorldCup1.sol
  line: 1434
  has: _approve(owner_, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0xcb162303cfc9da417e537115dd71e477903ec595'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xcb162303cfc9da417e537115dd71e477903ec595'
  file: WorldCup1.sol
  line: 1117
  has: function approve(address spender, uint256 amount) public virtual override nonReentrant returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcb162303cfc9da417e537115dd71e477903ec595'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xcb162303cfc9da417e537115dd71e477903ec595'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xcb162303cfc9da417e537115dd71e477903ec595'
  fn: totalSupply()(uint256)
  is: '26000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb162303, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The WorldCup token (__Token__, name WorldCup) carries an EIP-2612 permit: permit (WorldCup1.sol line
    1394, the ERC20Permit body __Token__ inherits) hashes the Permit struct with the owner nonce, recovers with
    ECDSA (line 1430) and reverts ERC2612InvalidSigner unless it equals the owner (lines 1431-1432), then writes
    the allowance (line 1434); approve (line 1117) writes the caller''s own allowance. PQ-19, INFORMATIONAL (the
    row was LOW): a holder whose account takes real code loses permit, approve keeps working, so nothing is locked.
    The refuter agreed with no objection and executed a permit and an approve.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the permit hashes the EIP-2612 Permit struct with the owner nonce, recovers with ECDSA and requires the signer to equal the owner, then writes the allowance; approve sets the caller's own allowance with no signature. The row is a migration notice: a holder whose account takes real code loses permit, approve still works, so nothing is locked and INFORMATIONAL fits. Value 0 and the supply state do not change the rating; the address is in use."
  claims: "ca1de314d01185a4750c4c68739a1a132b1cf324fbb8589407d3754094c81067"
related: []
---

## What happens

The WorldCup token sets a spender allowance by signed permit or by direct approve. The permit recovers the signature with ECDSA and requires it to equal the owner in the call. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcb162303cfc9da417e537115dd71e477903ec595#code) recovers the signature with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xcb162303cfc9da417e537115dd71e477903ec595#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (WorldCup1.sol, line 1394) is the ERC20Permit body that __Token__ inherits; it hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 1430) and reverts ERC2612InvalidSigner unless it equals the owner (lines 1431-1432), then writes the allowance (line 1434). approve (line 1117) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: The permit that runs is ERC20Permit.permit at line 1394, which __Token__ inherits; the permit at line 872 is only the IERC20Permit interface declaration.
- Ruled out: One approve body: line 1117 is ERC20's override that __Token__ inherits, and the line at 1042 is the interface declaration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
