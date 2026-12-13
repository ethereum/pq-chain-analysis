---
id: stakedusdat-d1663374-signed-shortcut-lost
format: 2
title: sUSDat holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd166337499e176bbc38a1fbd113ab144e5bd2df7'
  name: StakedUSDat
  code: verified
  code_url: https://etherscan.io/address/0x2b7074cf6681382b70e239063931ebe83c0f4e0a#code
  proxy_of: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  copies: 2
  family: 5df31309b7c190660e353acccec30a35
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16181
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: permit-fn
  selector: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2b7074cf6681382b70e239063931ebe83c0f4e0a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: not-paused
  call: '0xd166337499e176bbc38a1fbd113ab144e5bd2df7'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-2
- id: symbol
  call: '0xd166337499e176bbc38a1fbd113ab144e5bd2df7'
  fn: symbol()(string)
  is: sUSDat
  says: the token's symbol is sUSDat
  for:
  - what
- id: supply
  call: '0xd166337499e176bbc38a1fbd113ab144e5bd2df7'
  fn: totalSupply()(uint256)
  is: 33469913905668967071692463
  says: holders own about 33.47 million sUSDat shares
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1663374, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sUSDat vault proxy (verified implementation): the OpenZeppelin permit accepts only the holder''s
    ECDSA signature, with no ERC-1271 path; approve stays direct and not blocked by pause or restrictions; not paused
    at the block. Re-rated from LOW to INFORMATIONAL PQ-19. It holds USDat, which is unpriced, so value is 0. The
    depositWithPermit path uses USDat''s own permit, a row of another lane. Refuter agreed; no correction by the
    reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer==owner (ERC20PermitUpgradeable.sol:64-65), no 1271 selector; approve (ERC20Upgradeable.sol:143-145) stays direct, not overridden"
  claims: "504bf83b7d37fcfb1df7cf32ecfb1d5108e03fb0f0f9d2401fe3036e1f963142"
related: []
---

## What happens

The sUSDat vault share lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2b7074cf6681382b70e239063931ebe83c0f4e0a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2b7074cf6681382b70e239063931ebe83c0f4e0a#code) sets the caller's own allowance without a signature, and the vault is not paused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running StakedUSDat. Its permit is OpenZeppelin's ERC20PermitUpgradeable (lines 47-70): it builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 64) and reverts unless it equals the owner (line 65), then sets the allowance. StakedUSDat does not override permit, approve or _approve. approve (ERC20Upgradeable, lines 143-147) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Pause gates _update (transfers), not approve, and the vault is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function here: StakedUSDat.sol and its library recover no signature; depositWithPermit and mintWithPermit forward a permit to the asset (USDat), whose recovery is that contract's own issue, not this one.
- Ruled out: a failure with nobody migrating: the study's replay of tx 0xee04ed5d...c314 passes under EIP-8151 alone and with a delegated signer; it fails only with real code at the signer. It is not cited, because it is a multi-step settlement whose calls could not be read without traces.
- Ruled out: an unused address: totalSupply() is about 33.47 million sUSDat at the block, and the vault had 16,181 transactions in the 90 days to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
