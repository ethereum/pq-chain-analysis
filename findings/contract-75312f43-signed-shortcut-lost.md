---
id: contract-75312f43-signed-shortcut-lost
format: 2
title: VIOLET token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost if a holder moves to real code; approve() by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  code: bytecode
  code_url: https://etherscan.io/address/0x75312f432427595be0b726f9f66bd8d7f8fe0647#code
  copies: 4
  family: f6a7fab763f0444f07636225b4309088
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve() directly, or give allowances by permit before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - action
  - what
- id: permit-ecdsa
  bytecode: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  has: 60809060015afa1561048d57875116858115159182610483
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and masks the returned address
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  bytecode: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  has: 5b14905085896103fa56
  says: a nonzero recovered address is compared for equality with the owner before the allowance is written
  for:
  - justification
  - what
- id: signer-revert
  bytecode: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  has: 4a5553443a207369676e6572
  says: 'a failed comparison reverts with ''JUSD: signer'''
  for:
  - what
- id: no-1271
  selector: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  has: '60243591829133815260018752'
  says: approve() writes the allowance keyed by the caller (CALLER) with no signature
  for:
  - action
  - justification
  - what
- id: deployer
  tx: '0x0c6d63716f984265b4befb87cc73111f228873f9d4d0613c7293a223bd903af1'
  ok: true
  says: the transaction from 0x64e37ab1b43e7b1fa6a91a1eecbea68bd9d78377 that created the token and minted its supply
    to that sender
  for:
  - evidence-2
  - what
  - whose
- id: deployer-balance
  call: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  fn: balanceOf(address)(uint256)
  args:
  - '0x64e37ab1b43e7b1fa6a91a1eecbea68bd9d78377'
  is: '60000000000000000000000'
  says: the deployer holds 60,000 tokens
  for:
  - evidence-2
  - what
  - whose
- id: supply
  call: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  fn: totalSupply()(uint256)
  is: '60000000000000000000000'
  says: the total supply is 60,000 tokens, all of it at the deployer
  for:
  - evidence-2
  - what
  - whose
- id: deployer-nonce
  call: '0x75312f432427595be0b726f9f66bd8d7f8fe0647'
  fn: nonces(address)(uint256)
  args:
  - '0x64e37ab1b43e7b1fa6a91a1eecbea68bd9d78377'
  is: '0'
  says: the deployer has never used permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75312f43, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: VIOLET permit is ECDSA-only, direct approve open; the refuter agrees
    with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the ECDSA-only permit and the direct approve hold. A migration notice at INFORMATIONAL, a candidate with its questions."
  claims: "5c54d833a863956bb5aa3ae94fc7407446dce4cc4f0a30e9ff1eb2597a82177d"
related: []
---

## What happens

This VIOLET token's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit but keeps approve(); an EIP-7702 delegation keeps working. Permit is live but unused: the deployer holds the whole supply and has signed no permit.

## Evidence

- The [contract code](https://etherscan.io/address/0x75312f432427595be0b726f9f66bd8d7f8fe0647#code) recovers the permit signature with ecrecover and asks no signer contract (no ERC-1271).
- The [creation transaction](https://etherscan.io/tx/0x0c6d63716f984265b4befb87cc73111f228873f9d4d0613c7293a223bd903af1) minted the 60,000 token supply to the deployer, who still holds all of it.

## Reviewer notes

### Mechanism

Unverified bytecode (code hash 0x5f2017..., matching the dossier), read as disassembly; the decompiler output was a lead only. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with prefix 0x1901 and the constant domain separator, calls the precompile at address 1 with all gas (GAS STATICCALL), then requires the result to be nonzero and equal to the owner argument, else reverts 'JUSD: signer'; on success it writes the allowance and emits Approval. There is no pause or other guard on permit. approve (0x095ea7b3) writes the allowance of CALLER with no signature and no external call. Transfers ask a hold registry stored at slot 11 (0x5e14a327...), which does not touch permit or approve. The deployer 0x64e37ab1... created the contract in block 26,118,408 and holds all 6e22 units of the supply at the pinned block; its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: a signature checked later that another party relies on: permit acts at once, and the holder can replace or revoke any allowance by a direct approve().
- Ruled out: use by other holders: the deployer holds the whole supply, so no other address has a balance a permit could approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
