---
id: contract-12e6da43-rotate-signer-before-migrating
format: 2
title: QuimFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed buyer mints stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x12e6da438d7d73464151b954c2f92a0b8666d8e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4cc35f9d0e4c86b78e15e37c06646453a8ab3cd'
value:
  usd: 3717
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  has: 600f60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1603611e2557
  says: the recovered address is compared with the signer stored in slot 0x0f, else InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  has: 5afa
  says: the recovery is a STATICCALL given all remaining gas
  for:
  - what
- id: signer
  call: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  data: '0x5b7633d0'
  is: '0x000000000000000000000000d5f0a9a2f4dafb45c61a2536ab8febb25a501162'
  says: the stored signer (signerAddress) is 0xd5f0a9a2f4dafb45c61a2536ab8febb25a501162
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  fn: setSignerAddress(address)
  says: a setter replaces the signer
  for:
  - action
  - justification
- id: owner
  call: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  fn: owner()(address)
  is: '0xc4CC35F9d0E4c86B78e15e37C06646453A8Ab3CD'
  says: the owner, who may call the setter, is set
  for:
  - action
  - justification
- id: sale
  call: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  fn: saleActive()(bool)
  is: 'true'
  says: the sale is open
  for:
  - what
- id: price
  call: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  data: '0xa035b1fe'
  is: '0x00000000000000000000000000000000000000000000000000470de4df820000'
  says: the price is 0.02 ETH
  for:
  - what
- id: minttx
  tx: '0xd213ab04fd7e6cedbe104c25ed3a05a8885f1159fa6c09a886f5c888d76e347b'
  to: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  ok: true
  says: a signed mint succeeded
  for:
  - evidence-2
- id: signer-eoa
  code: '0xd5f0a9a2f4dafb45c61a2536ab8febb25a501162'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: no-1271
  bytecode: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: crossmint-sel
  selector: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  fn: crossmintMint(address,uint256)
  says: a mint for the Crossmint operator exists
  for:
  - what
- id: crossmint-addr
  call: '0x12e6da438d7d73464151b954c2f92a0b8666d8e6'
  fn: crossmintAddress()(address)
  is: '0xdAb1a1854214684acE522439684a145E62505233'
  says: the Crossmint operator is set
  for:
  - what
- id: crossmint-live
  nonce: '0xdab1a1854214684ace522439684a145e62505233'
  min: 1000
  says: the Crossmint operator is a live sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12e6da43, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: only signed public mints stop; crossmintMint (Crossmint operator, no
    signature) and adminMint keep minting, so the card should say the signed mint path is refused, not every mint
    (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QuimFT (unverified): a buyer''s mint needs a signature (EIP-191 digest, all gas, no ERC-1271)
    that recovers to the signer in slot 0x0f; the owner can replace it with setSignerAddress. The dossier''s 48
    different recovered addresses come from its scanner recovering over the raw hash, not the digest the contract
    uses. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter''s objection is taken: the card now says only signed
    buyer mints stop; the Crossmint operator''s mint needs no signature. Sale open; holds 2.06 ETH (whose open).
    Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored, owner-replaceable signer compared with the recovery (all gas, no ERC-1271), open sale and live owner all check out at the block; PQ-17 migration notice at INFORMATIONAL with liveness impact and a rotate action follows the rules."
  claims: "37ab112cf82f287fe6d0a5ab6ef69043105815ad317de53fdb286fbc8c69431b"
related: []
---

## What happens

QuimFT sells NFTs for 0.02 ETH each, and its sale is open. A buyer's mint needs a signature that recovers to one stored signer address. If that signer's account moves to real code, signed buyer mints are refused; the Crossmint operator's mint needs no signature. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x12e6da438d7d73464151b954c2f92a0b8666d8e6#code) compares the recovered address with the stored signer and reverts InvalidSignature otherwise.
- A [mint](https://etherscan.io/tx/0xd213ab04fd7e6cedbe104c25ed3a05a8885f1159fa6c09a886f5c888d76e347b) through the signed path succeeded in 2023.

## Reviewer notes

### Mechanism

mint(bytes32,bytes,uint64,uint256) (selector 0xa76393ab) requires saleActive, msg.value equal to price times quantity and supply under 10,000, then recovers the signature through the precompile with all remaining gas (GAS STATICCALL) and compares the result with the address in the low 20 bytes of slot 0x0f; a mismatch reverts with InvalidSignature (0x8baa579f). setSignerAddress(address) (0x046dc166), owner-only per the decompiled code, rewrites that slot. The owner 0xc4cc35f9 is an account without code with nonce 8. The signer 0xd5f0a9a2 has no code and has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path: the recovered address is compared directly with the stored signer.
- Ruled out: a closed sale: saleActive() returns true and 153 of 10,000 are minted.
- Ruled out: other paths: crossmintMint (only the stored Crossmint address) and adminMint (owner) mint without the signature; they do not replace the public signed mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
