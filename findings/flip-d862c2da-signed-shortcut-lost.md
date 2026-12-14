---
id: flip-d862c2da-signed-shortcut-lost
format: 2
title: FLIP permit stops for holders whose accounts take real code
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
  address: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  name: FLIP
  code: verified
  code_url: https://etherscan.io/address/0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3#code
  copies: 3
  family: ca2fe9728bfa9312415d8f77df1a05a6
  upgradeable: 'no'
  admin: '0xa6a1f137d07be21a0bf4d15b11d295a09df04d22'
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
  code: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  is: contract
  bytes: 6602
  says: the address runs its own 6,602 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: mint
  source: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  file: src/FLIP.sol
  line: 55
  has: _mint(msg.sender, flipAmount);
  says: flipUp mints a supply against USDC
  for:
  - what
- id: supply
  call: '0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero at this block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d862c2da, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FLIP: permit (ERC20Permit.sol line 42) hashes the EIP-2612 Permit struct with the owner nonce, recovers
    with ECDSA (line 59) and reverts ERC2612InvalidSigner unless it equals the owner (line 60), then writes the
    allowance (line 64); approve (ERC20.sol line 120) sets the caller''s own allowance. PQ-19, INFORMATIONAL: a
    holder whose account takes real code loses permit, approve keeps working, so nothing is locked. The supply is
    zero at the block and flipUp mints against USDC. The refuter agreed with no objection and executed a real permit
    (value 12345 accepted, the same signature over 999 refused) and an approve.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "c9daed23c4858bbe2d2fda4d5cee7787c65b7540e2b9692658f65850919ebd81"
related: []
---

## What happens

FLIP sets a spender allowance by signed permit or by approve. The permit recovers with ECDSA and requires the signer to equal the owner in the call. A holder whose account takes real code loses permit; approve works. The supply is zero at this block; flipUp mints against USDC.

## Evidence

- [permit](https://etherscan.io/address/0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3#code) recovers the signature with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xd862c2dae0ce546c4cc3f3c5eaec93c17cd8c9a3#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 42) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 59) and reverts ERC2612InvalidSigner unless it equals the owner (line 60), then writes the allowance (line 64). approve (ERC20.sol, line 120) sets the caller's own allowance with no signature. flipUp (src/FLIP.sol, line 47) mints against USDC (line 55), so a supply can arrive later; the supply is zero at this block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: no other function in the source recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
