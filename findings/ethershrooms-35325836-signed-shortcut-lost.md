---
id: ethershrooms-35325836-signed-shortcut-lost
format: 2
title: Ethershrooms permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses only signed approvals; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  name: Ethershrooms
  code: verified
  code_url: https://etherscan.io/address/0x353258361fc370463a2cdabead1d8d1cb775a196#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19ae1a130e5c7c7402925f75e5d3fed784d67e86'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  file: contracts/ERC404.sol
  line: 395
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  file: contracts/ERC404.sol
  line: 419
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  file: contracts/ERC404.sol
  line: 423
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets the holder's own allowance
  for:
  - evidence-1
  - whose
- id: approve
  source: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  file: contracts/ERC404.sol
  lines:
  - 202
  - 211
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  has: 1626ba7e
  absent: true
  says: the runtime code never uses the ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x353258361fc370463a2cdabead1d8d1cb775a196'
  fn: erc20TotalSupply()(uint256)
  is: '133700000000000000000000'
  says: the token has 133,700 units of supply at the block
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
- who: r-35325836, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ethershrooms (ERC404): permit is ecrecover-only, approve stays open. PQ-19, INFORMATIONAL. The refuter
    agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover to return the owner, no ERC-1271 selector in the code; erc20Approve sets the same allowance directly: PQ-19, INFORMATIONAL."
  claims: "15439b2ab9184eceb9fb12e367371159726eb19ca9e853999a51c48ae2ebd943"
related: []
---

## What happens

The Ethershrooms token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. Permit accepts only a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x353258361fc370463a2cdabead1d8d1cb775a196#code) recovers the signer with ecrecover and requires it to equal the owner before setting the allowance.
- [erc20Approve](https://etherscan.io/address/0x353258361fc370463a2cdabead1d8d1cb775a196#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 371-426) builds the EIP-712 Permit digest, calls ecrecover (line 395) and reverts unless the recovered address is non-zero and equals owner_ (line 419); it then sets allowance[recoveredAddress][spender_] (line 423). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts with InvalidSigner for such a holder. approve and erc20Approve (lines 172-215) set allowance[msg.sender][spender_] for the caller with no signature, so the holder keeps the same right by a direct call. At the block the ERC-20 supply is 133,700 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature selector 0x1626ba7e and permit has no such branch (lines 395-421).
- Ruled out: a fixed gas amount for the precompile: ecrecover is called as a Solidity builtin, which forwards all available gas.
- Ruled out: a signature another party already holds and relies on: a permit only sets an allowance when submitted; a holder can revoke it any time with approve, so this is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
