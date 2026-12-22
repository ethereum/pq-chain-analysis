---
id: contract-b8dad71e-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8dad71eb8ff25ef4b87c23f1933173609c2e664#code
  copies: 7
  family: 33408e1e72395bd80b03a254dc005b11
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the holding account once that account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: name()(string)
  is: MyToken
  says: the token's name is MyToken
  for:
  - what
- id: symbol
  call: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: symbol()(string)
  is: MTK
  says: the token's symbol is MTK
  for:
  - what
- id: permit-sel
  selector: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  has: 5b6000336102b18185856104b056
  says: approve passes CALLER as the owner to the internal _approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-eq
  bytecode: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  has: 1b031614610499576040516325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner in the
    call
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: totalSupply()(uint256)
  is: '5555555555000000000000000000'
  says: the total supply
  for:
  - what
  - whose
- id: holder-balance
  call: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7109563b6992aac2be4797eca0f037d994a8a1ff'
  is: '5555555555000000000000000000'
  says: one account, the recipient of the mint, holds the whole supply
  for:
  - what
  - whose
- id: holder-nonce
  call: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: nonces(address)(uint256)
  args:
  - '0x7109563b6992aac2be4797eca0f037d994a8a1ff'
  is: '0'
  says: that holder has never used permit
  for:
  - what
- id: mint
  logs: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000007109563b6992aac2be4797eca0f037d994a8a1ff'
  from: 21130699
  to: 21130699
  count: 1
  says: the whole supply was minted to that account in the block the token was created
  for:
  - notes
- id: no-owner
  call: '0xb8dad71eb8ff25ef4b87c23f1933173609c2e664'
  fn: owner()(address)
  reverts: true
  says: the token has no owner function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8dad71e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ERC20Permit-style token (bytecode): permit compares the recovered signer with the owner,
    no ERC-1271; open (deadline and nonce only, no owner, pause or setter); approve needs no signature. One holder
    (no code) has the whole supply. Candidate (bytecode). PQ-19, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC20Permit-style token (bytecode): permit compares the recovered signer with the owner, no ERC-1271; open (deadline and nonce only, no owner, pause or setter); approve needs no signatur..."
  claims: "dd2c8a20fcd6bcd63977baf24fee2de9c4a648bfbad12dc01d254077cbca73c4"
related: []
---

## What happens

MyToken (MTK) lets a holder approve a spender by signed permit or by a direct approve call. Permit accepts only the named holder's ECDSA signature, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps it. One account holds the whole supply and has never used permit.

## Evidence

- [permit](https://etherscan.io/address/0xb8dad71eb8ff25ef4b87c23f1933173609c2e664#code) reverts unless the address recovered from the signature equals the owner in the call; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xb8dad71eb8ff25ef4b87c23f1933173609c2e664#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode that matches OpenZeppelin 5 ERC20Permit. permit (0xd505accf) reverts with ERC2612ExpiredSignature past the deadline, hashes the Permit typehash with the owner's nonce (slot 7) under the EIP-712 domain, recovers the signer through the ecrecover precompile (staticcall to address 1 with all remaining gas) and reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument; then it calls _approve. approve (0x095ea7b3) calls _approve(msg.sender, spender, value) with no signature. There is no owner, pause or other guard on permit, and no setter: the path is open at the block. Under EIP-8151 a holder whose account has real code gets no address back from the precompile, so permit reverts for it; approve from that account keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: an owner or upgrade path: owner() reverts, the tool reads no proxy and upgradeable is no, so nothing can close or change permit.
- Ruled out: other copies: the dossier lists no address with this code hash; the study's family groups other code hashes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
