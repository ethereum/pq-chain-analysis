---
id: contract-c9e3df3d-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9e3df3d230980b45adc623c81c3df4a73a5350f'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9e3df3d230980b45adc623c81c3df4a73a5350f#code
  proxy_of: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  copies: 4
  family: 962a03d49e40b9a105b931ba0b777dc5
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 146
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xc9e3df3d230980b45adc623c81c3df4a73a5350f'
  fn: symbol()(string)
  is: USD+
  says: the token's symbol is USD+
  for:
  - what
- id: supply
  call: '0xc9e3df3d230980b45adc623c81c3df4a73a5350f'
  fn: totalSupply()(uint256)
  is: '23261172065'
  says: the token has holders at this address
  for:
  - what
- id: permit-fn
  selector: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: typehash
  bytecode: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds an EIP-2612 Permit digest
  for:
  - what
- id: recover
  bytecode: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  has: 60208060805f60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  has: 5afa93853d51036106a957
  says: the recovered address is compared with the owner right after the recovery, jumping to a revert on mismatch
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xc9e3df3d230980b45adc623c81c3df4a73a5350f'
  from: '0x0000000000000000000000000000000000001234'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any account can call approve directly, with no signature, and it returns true
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9e3df3d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USD+ proxy over unverified Solady-style ERC20: permit recovers only the holder, approve stays open;
    INFORMATIONAL PQ-19, candidate on bytecode. Refuter agreed. Reader added a call check showing approve succeeds
    with no signature (the selector alone did not show it). Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode builds the Permit digest, calls ecrecover with all gas and reverts unless signer == owner, no ERC-1271 selector; approve returns true from any caller with no signature (approve-call)"
  claims: "afd64ac1e3663448a6c80d6bb7a19fc0234aba4ff2ec172b7e6ff4983cf0e7e5"
related: []
---

## What happens

The USD+ token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd5b7ca2a0b6c1f63b658b676e914f57f205cb520#code) is in the same code and sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation (unverified, 9,664 bytes) matches Solady's ERC20.permit in bytecode: permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the Permit typehash and the holder's nonce, then calls the ecrecover precompile with all remaining gas (bytes 60208060805f60015afa) and compares the returned address with the owner argument; a mismatch reverts with InvalidPermit (0xddafbaef). On a match it bumps the nonce, stores the allowance and emits Approval. approve (0x095ea7b3) sets the caller's allowance directly. This is the only call to precompile 1 in the code. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation code.
- Ruled out: another signed function: the only STATICCALL to precompile 1 is the one in permit; the other STATICCALLs go to masked stored addresses; no transferWithAuthorization or delegateBySig selector is in the dispatch table.
- Ruled out: a fixed gas amount: the recovery forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: an unused address: totalSupply at this address is 23,261,172,065 base units (6 decimals) and the dossier counts 146 calling transactions in the 90 days to the block.
- Ruled out: the project: the on-chain name is USD+, but no verified source or team page names the team, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
