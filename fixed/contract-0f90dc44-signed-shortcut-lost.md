---
id: contract-0f90dc44-signed-shortcut-lost
format: 2
title: FHE holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  code: decompiled
  code_url: code/0xd658002dca983b1bb8180fd8fa00df660523d2f8c2548a4da06141a9da3d9a63.sol
  copies: 3
  family: 162c308f80e523ac2a656a635adf3255
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  fn: symbol()(string)
  is: FHE
  says: the token's symbol is FHE
  for:
  - what
- id: supply
  call: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-sel
  selector: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  bytecode: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  has: 602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-foreign
  call: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000000d8d6276bfd5156d724e6f681f1f70919e475c18000000000000000000000000000000000000000000000000000000000000dead'
  says: permit recovers the signer and refuses a signature whose recovered address is not the holder (ERC2612InvalidSigner)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-0f90dc44, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FHE ERC-20 (unverified; name() returns FHE but the tool reads no name, so the id stays contract-0f90dc44):
    permit requires the ECDSA-recovered address to equal the holder (a foreign signature reverts ERC2612InvalidSigner)
    with no ERC-1271 path, beside a direct approve. Re-rated LOW to INFORMATIONAL, PQ-19: only a holder whose account
    takes real code loses permit; an EIP-7702 delegation keeps working. Candidate on bytecode. The row''s 2,525
    transactions disagree with the dossier''s use lead; the card makes no activity claim; whose left empty. Refuter
    agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit ECDSA-only with ERC2612InvalidSigner on a foreign signature, direct approve; checks re-run ok"
  claims: "bcd1e9f84ba28e96ea2c61a4611064dcffe6b307a3fb5ef4caaeb2428630fcdd"
related: []
---

## What happens

The FHE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; it was read from the bytecode. permit (selector 0xd505accf) builds an EIP-712 digest (domain name FHE, version 1, chain 1), recovers the signer by a staticcall to the ecrecover precompile that forwards all remaining gas (offset 0x1397-0x13cc), compares the result with the owner argument (offset 0x7bc-0x7ee) and reverts with ERC2612InvalidSigner(recovered, owner) when they differ; the error selectors of OpenZeppelin's ERC20Permit and ECDSA library are present. approve (0x095ea7b3) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers. The only admin is a CCIP admin (getCCIPAdmin), which has no part in permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the comparison follows the recovery directly.
- Ruled out: a fixed gas amount to the precompile: the staticcall passes GAS, so nothing breaks with nobody migrating.
- Ruled out: a pause or a closed path: the dispatcher has no pause, owner, mint or upgrade selector; the EIP-1967 implementation slot is empty.
- Ruled out: an unused address: totalSupply() here is 1,000,000,000 FHE (1e27 base units).
- Ruled out: copies: the row stands for 3 addresses of this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
