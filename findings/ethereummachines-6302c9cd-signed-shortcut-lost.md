---
id: ethereummachines-6302c9cd-signed-shortcut-lost
format: 2
title: Ethereum Machines holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6302c9cd8796d02456b1f92c723cf94a1e014444'
  name: EthereumMachines
  code: verified
  code_url: https://etherscan.io/address/0x6302c9cd8796d02456b1f92c723cf94a1e014444#code
  copies: 1
  admin: '0x3855d7da6a4d3bc9838b83592b8340899cfa6a39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x6302c9cd8796d02456b1f92c723cf94a1e014444'
  file: lib/erc404/contracts/ERC404.sol
  line: 384
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6302c9cd8796d02456b1f92c723cf94a1e014444'
  file: lib/erc404/contracts/ERC404.sol
  line: 408
  has: recoveredAddress != owner_
  says: the recovered address must equal the owner
  for:
  - evidence-1
- id: permit-fn
  selector: '0x6302c9cd8796d02456b1f92c723cf94a1e014444'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6302c9cd8796d02456b1f92c723cf94a1e014444'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc20-approve
  source: '0x6302c9cd8796d02456b1f92c723cf94a1e014444'
  file: lib/erc404/contracts/ERC404.sol
  line: 200
  has: allowance[msg.sender][spender_] = value_;
  says: approve sets the caller's allowance with no signature
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6302c9cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner_ (ERC404.sol:384,408), no ERC-1271; approve calls erc20Approve setting allowance[msg.sender] unsigned (line 200)."
  claims: "b5bb668e9af10a147a88c846539543824c708ddfd5d8554bf018278dd67bf496"
related: []
---

## What happens

Ethereum Machines is an ERC-404 token with an EIP-2612 permit that accepts only the owner's ECDSA signature. A holder whose account takes real code can no longer use permit; approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x6302c9cd8796d02456b1f92c723cf94a1e014444#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x6302c9cd8796d02456b1f92c723cf94a1e014444#code) sets the allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 360-405) builds the EIP-712 digest, calls ecrecover and reverts unless the result is nonzero and equals owner_. No isValidSignature path exists. approve(spender, value) with a non-token-id value calls erc20Approve, which sets allowance[msg.sender][spender] with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so only permit fails for that holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 360-405).
- Ruled out: a locked direct path: erc20Approve (lines 191-205) needs only the caller.
- Ruled out: an EIP-7702 delegation: still recovers under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
