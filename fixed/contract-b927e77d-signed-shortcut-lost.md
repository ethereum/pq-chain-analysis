---
id: contract-b927e77d-signed-shortcut-lost
format: 2
title: Vault share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed permit; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  code: bytecode
  code_url: https://etherscan.io/address/0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4#code
  copies: 2
  family: d43c890fd0359fe84d155a86e8c1fb50
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: ecrecover-call
  bytecode: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  has: 60006001610fb5610749
  says: permit pushes the precompile address 1 as the target of its recovery call
  for:
  - evidence-1
- id: permit-check
  bytecode: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  has: 5afa1580156110c1573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906110f75750876001600160a01b0316816001600160a01b0316145b6111345760405162461bcd60e51b815260206004820152600e60248201526d24a72b20a624a22fa9a4a3a722a9
  says: permit recovers with all gas and requires the recovered address to be non-zero and the owner, else INVALID_SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
  - what
- id: approve
  bytecode: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  has: 5b3360008181526004602090815260408083206001600160a01b038716808552925280832085905551
  says: approve writes allowance[caller][spender] in the same allowance mapping (slot 4) with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - notes
- id: asset
  call: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  fn: asset()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the vault's asset is USDT
  for:
  - notes
- id: supply
  call: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  fn: totalSupply()(uint256)
  is: '99999999997784550'
  says: vault shares are outstanding at the block
  for:
  - what
  - whose
- id: deposit-token-slot8
  storage: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  slot: 8
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the token deposit and mint pull (slot 8) is WETH
  for:
  - what
- id: deposit-pulls-slot8
  bytecode: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  has: 5b6008546000906107c5906001600160a01b031633308661127d56
  says: deposit loads slot 8 and calls safeTransferFrom(token, caller, this, assets)
  for:
  - what
  - whose
- id: mint-pulls-slot8
  bytecode: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  has: 5b600854600090610832906001600160a01b031633308661127d56
  says: mint also pulls the slot-8 token
  for:
  - notes
- id: asset-constant
  bytecode: '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  has: 7f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7
  says: USDT appears only as a pushed constant returned by asset()
  for:
  - notes
- id: weth-backing
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4'
  is: '99999999997784550'
  says: the vault holds WETH equal to its share totalSupply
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
- who: r-b927e77d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the vault takes WETH deposits (token in slot 8, pulled by deposit and mint) and holds
    WETH equal to its share supply; USDT is only an unused asset() constant. It should say WETH deposits. (the card
    was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault share token read from bytecode: permit recovers the signer with ecrecover (all
    gas) and requires the owner, with no ERC-1271 path; approve sets the same allowance with no signature. A holder
    whose account takes real code loses only permit: PQ-19, INFORMATIONAL (was LOW). Refuter objection resolved
    by me with its checks: the card said USDT deposits, but deposit and mint pull the token in slot 8, which is
    WETH (asset() returns an unused USDT constant), and the vault holds WETH equal to its share supply; corrected
    what-1 and the mechanism, and set whose to users from that 1:1 backing. Project left empty (only an on-chain
    name). Candidate on bytecode evidence. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-check requires the recovered signer to be the owner with no ERC-1271 (no-1271), and approve writes the same allowance slot 4 with no signature"
  claims: "c0403491cbacadd7196056bd33fa121b85608b9948ffc3324dee99fcff579323"
related: []
---

## What happens

This vault issues shares for WETH deposits and lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4#code) recovers the signer with ecrecover and reverts with INVALID_SIGNER unless it is the owner.
- [approve](https://etherscan.io/address/0xb927e77da5b6b0a5de5a416425c412a8abb4a1c4#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), increments the owner's nonce (mapping slot 5), hashes the EIP-2612 Permit struct with the domain separator, and calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts INVALID_SIGNER, and writes allowance[owner][spender] (mapping slot 4). approve (0x095ea7b3) writes allowance[msg.sender][spender] in the same mapping with no signature. deposit and mint pull the token stored in slot 8, which is WETH; asset() returns a USDT constant that no deposit uses. The vault holds WETH equal to its share supply at the block. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve from that account still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (all remaining gas), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path for owners with code: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: the address not being in use: totalSupply is non-zero at the block, and the study saw calls to it in the 90 days before the block; one more address runs the same code and is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
