---
id: contract-932705a4-signed-shortcut-lost
format: 2
title: MortgageFi vault share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  project: mortgagefi
  code: bytecode
  code_url: https://etherscan.io/address/0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d#code
  copies: 1
value:
  usd: 26
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNER
  says: 'a permit with a far deadline and a wrong signature reaches the signer check and is refused: the path is
    live'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
- id: asset
  call: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - what
- id: supply
  call: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  fn: totalSupply()(uint256)
  is: 160000
  says: 'the share token has a supply at this address: it is in use here'
  for:
  - what
- id: name
  call: '0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d'
  fn: name()(string)
  is: mortgagefi-conversion-wbtc-usdc
  says: the token's on-chain name names MortgageFi
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-932705a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MortgageFi USDC vault share token, unverified: solmate-style permit recovers with ecrecover,
    no ERC-1271; approve stays direct. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate (bytecode);
    project from the on-chain name. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNER for a non-holder signer with no ERC-1271 (bad-sig, no-1271); approve is a direct call (approve-call)"
  claims: "e1def73b33568e22b361f79aae172b8059603110b3a33511d4f588f6c96aca7f"
related: []
---

## What happens

This USDC vault share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d#code) recovers the signer with ECDSA and reverts with INVALID_SIGNER unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x932705a4c7f0a0aafef48dd00a77c9d2cebfd29d#code) is a direct call of the holder that needs no signature.

## Reviewer notes

### Mechanism

Unverified code. permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile (address 1) with all remaining gas, and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with INVALID_SIGNER; the revert strings and layout match Solmate's ERC20 permit, which is ECDSA only (no ERC-1271 branch, no library checker). A call of permit at the block with a far deadline and a wrong signature reaches that check and reverts with INVALID_SIGNER, so the signed path is live: no pause or other guard stops it. approve (0x095ea7b3) sets the caller's allowance and returns true without a signature. Under EIP-8151 the recovery returns nothing for a holder with real code, so its permits are refused; a delegated account still recovers. The vault holds USDC (asset()) and has a share supply at this address, so it is in use here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the code, and no signature checker library is used (the recovery is inline ECDSA, Solmate style).
- Ruled out: A fixed gas amount for the recovery: the call to the precompile passes GAS (all remaining gas), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: A dormant or closed path: permit at block 26,438,999 with a wrong signature reaches the signer check (INVALID_SIGNER), not a pause or deadline guard.
- Ruled out: Another signed function: the only recovery in the code is in permit (one precompile call; the other static calls are USDC balanceOf reads, and the one delegate call is multicall's).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
