---
id: ethpriverc20vault-63c3c33b-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders with real code; the direct approve call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63c3c33b2ef500e0511246d4ceca5e835685f139'
  name: EthPrivErc20Vault
  code: verified
  code_url: https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code
  proxy_of: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of permit once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x63c3c33b2ef500e0511246d4ceca5e835685f139'
  fn: totalSupply()(uint256)
  is: '1000001000000000'
  says: the share token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-63c3c33b-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (ERC20Upgradeable.sol, lines 81-112) hashes the EIP-2612 message, recovers the signer
    with ecrecover and reverts unless it equals owner, then sets the allowance. There is no ERC-1271 path. approve
    (lines 54-61) sets allowance[msg.sender][spender] directly. The proxy forwards to implementation 0x52f109e4;
    the share token has a non-zero supply at the block. INFORMATIONAL PQ-19 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run source checks show permit requires ecrecover to equal the owner (lines 91 and 104), with direct approve beside it (lines 54-56), which is a PQ-19 migration notice rated INFORMATIONAL with liveness impact. Header facts and supply match the node."
  claims: "3e2b4241e7882dfb8b5c4853c4cf7f0aafac155a932d983ce35bd4978a3a5382"
related: []
---

## What happens

This StakeWise vault's share token lets a holder approve a spender by signing a permit, checked with ecrecover against the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call does the same.

## Evidence

- [permit](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Upgradeable.sol, lines 81-112) hashes the EIP-2612 message, recovers the signer with ecrecover and reverts unless it equals owner, then sets the allowance. There is no ERC-1271 path. approve (lines 54-61) sets allowance[msg.sender][spender] directly. The proxy forwards to implementation 0x52f109e4; the share token has a non-zero supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The validators manager signature uses SignatureChecker, which asks ERC-1271 for a signer with code (ValidatorUtils.sol line 61), so it is not affected.
- Ruled out: ecrecover is called through Solidity with all gas, so no fixed gas amount applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
