---
id: fee-25999929-signed-shortcut-lost
format: 2
title: FEE token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder with real code can still approve by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25999929575e8016b7716840cb7f98180be54022'
  name: FEE
  code: bytecode
  code_url: https://etherscan.io/address/0x25999929575e8016b7716840cb7f98180be54022#code
  copies: 3
  family: 7dab1bbefa5c1e90ddee8a5e8a3c7e5c
  upgradeable: 'no'
  admin: '0x634dfe5605fc76e88c4ea0739cc6eeb47ea7c1ba'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of permit once the holding account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: name()(string)
  is: FEE
  says: the token's name read from the chain
  for:
  - name
- id: permit-sel
  selector: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x25999929575e8016b7716840cb7f98180be54022'
  has: 60019060a0016020604051602081039080840390855afa158015612e08
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  bytecode: '0x25999929575e8016b7716840cb7f98180be54022'
  has: 896001600160a01b0316816001600160a01b03161461187b5760405162461bcd60e51b815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e61747572650000
  says: permit reverts with 'invalid signature' unless the recovered address equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: approve-sel
  selector: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - justification
- id: approve-code
  bytecode: '0x25999929575e8016b7716840cb7f98180be54022'
  has: 5b5f33610b2b818585611a9d565b50
  says: approve passes the caller's own address to the same internal approval permit uses, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: owner()(address)
  is: '0x634dFE5605fC76e88c4Ea0739CC6EEb47eA7c1bA'
  says: the token's owner
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: totalSupply()(uint256)
  is: '1941866873156250000'
  says: the total supply is 1,941,866,873,156,250,000 base units
  for:
  - evidence-2
  - what
  - whose
- id: owner-balance
  call: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: balanceOf(address)(uint256)
  args:
  - '0x634dfe5605fc76e88c4ea0739cc6eeb47ea7c1ba'
  is: '1941866873156250000'
  says: the owner holds 1,941,866,873,156,250,000 base units
  for:
  - evidence-2
  - what
  - whose
- id: owner-nonce
  call: '0x25999929575e8016b7716840cb7f98180be54022'
  fn: nonces(address)(uint256)
  args:
  - '0x634dfe5605fc76e88c4ea0739cc6eeb47ea7c1ba'
  is: '0'
  says: the owner's permit nonce is 0
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25999929, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c51ba776d7189bacb8243b121bf827e17966624ad36fea0e7f71da07fdbda1a7"
related: []
---

## What happens

The FEE token's permit sets an allowance from an ECDSA signature that must recover to the holder, with no ERC-1271 path and no pause, so it is live; its only holder has never used it. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [Runtime code](https://etherscan.io/address/0x25999929575e8016b7716840cb7f98180be54022#code): permit recovers the signer with ECDSA and reverts unless it is the holder; approve keys the allowance on the caller.
- [The owner](https://etherscan.io/address/0x634dfe5605fc76e88c4ea0739cc6eeb47ea7c1ba) holds the whole supply and its permit nonce is 0.

## Reviewer notes

### Mechanism

Unverified code (hash 0x6a82482a..., matching the dossier), an OpenZeppelin 4.x ERC20Permit with LayerZero OFT and AccessControl functions. Selector 0xd505accf jumps to 0x1731: reverts with 'ERC20Permit: expired deadline' if the deadline passed, hashes the struct with the EIP-2612 typehash 0x6e71edae..., builds the 0x1901 digest, and recovers through ECDSA.tryRecover, which STATICCALLs precompile 1 with all gas (GAS before STATICCALL at 0x2df9). At 0x181b the recovered address must equal owner, else it reverts with 'ERC20Permit: invalid signature'; then it calls _approve (0x1a9d). approve (0x095ea7b3 to 0x0b1e) calls the same _approve with CALLER as owner, with no guard. No pause or role check sits on either path. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A proxy or delegated code: the code holds no DELEGATECALL and no embedded address.
- Ruled out: The only transaction in the 90 days before the block (0x27313a7a..., block 26,392,732) is a batch from another contract that called approve directly for 0x023fa838..., not permit; it is not a permit use.
- Ruled out: Copies: the dossier lists none by address; the family has 3 addresses, each its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
