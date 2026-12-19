---
id: contract-8198e21b-rotate-signer-before-migrating
format: 2
title: NFT allow-list signer must be replaced before its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  code: bytecode
  code_url: https://etherscan.io/address/0x8198e21b16cd99038c2869dfc0cb735383d04ce3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc797cc16dcc3fb7e88d89bc5826c72c7435e1672'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  slot: 12
  is: '0xb6d56a1313bbb18923826e2cdb171de784317e4d'
  says: slot 12 holds the signer, the address the real signed mints recovered
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xb6d56a1313bbb18923826e2cdb171de784317e4d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signed-ok
  call: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xe7474dce000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000412cf13a1f1cd9bc2278708faa04cc61265a3471436d42923a084f92e04c391b9d5099b72704ddb63912bb4e019bb34d3ef85458d3eba0ba0530d60b9a7db4ab951c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x8198e21b16cd99038c2869dfc0cb735383d04ce3':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: with slot 12 set to a test key, that key's ECDSA signature over keccak256(abi.encode(to)) mints at the block,
    sent by anyone
  for:
  - justification
  - what
- id: signed-bad
  call: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xe7474dce000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000412cf13a1f1cd9bc2278708faa04cc61265a3471436d42923a084f92e04c391b9d5099b72704ddb63912bb4e019bb34d3ef85458d3eba0ba0530d60b9a7db4ab951c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNATURE
  says: the same signature is refused while slot 12 holds the real signer
  for:
  - justification
  - what
- id: mint-tx
  tx: '0xcf89774672b900af94e33dd4134e3759ee79a2450e04894737ab029774df8ef4'
  to: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  ok: true
  says: a real signed mint (0xe7474dce) that succeeded
  for:
  - evidence-1
  - what
- id: public-closed
  call: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  from: '0x000000000000000000000000000000000000beef'
  fn: mint(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  reverts_with: Mint is not public!
  says: the public mint is closed at the block
  for:
  - what
- id: setter-owner
  call: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  from: '0xc797cc16dcc3fb7e88d89bc5826c72c7435e1672'
  data: '0x046dc166000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: the owner can call setSignerAddress at the block
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x046dc166000000000000000000000000000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSignerAddress is owner-only
  for:
  - evidence-2
  - justification
- id: setter-slot
  bytecode: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  has: 61094d6119b7565b80600c60006101000a815481
  says: setSignerAddress's body runs the owner check (0x19b7) and then writes its argument into slot 12
  for:
  - action
  - evidence-2
  - justification
- id: owner-slot
  storage: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  slot: 8
  is: '0xc797cc16dcc3fb7e88d89bc5826c72c7435e1672'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0xc797cc16dcc3fb7e88d89bc5826c72c7435e1672'
  min: 588
  says: the owner is an account that has sent transactions
  for:
  - action
- id: no-1271
  selector: '0x8198e21b16cd99038c2869dfc0cb735383d04ce3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8198e21b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT: the signed mint requires an ECDSA signature (all gas) from the signer in slot
    12, no ERC-1271; setSignerAddress lets the owner (account without code, 588 transactions) replace it. Signed
    mint live (3,763 of 8,888). Migration notice, PQ-17, INFORMATIONAL (from LOW); candidate (bytecode). Refuter
    agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-ok and signed-bad show the mint accepts only the slot 12 signer; setter-owner and setter-slot show the owner replaces it; the signed mint is callable at the block"
  claims: "b1ad6149f7648ed522329664f169ef82727746c2f558cfb5f1fcf7b0e734fee7"
related: []
---

## What happens

This NFT contract mints to an address that brings an ECDSA signature from the stored signer key; the public mint is closed. If the signer's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [A signed mint](https://etherscan.io/tx/0xcf89774672b900af94e33dd4134e3759ee79a2450e04894737ab029774df8ef4) mints one NFT to the address the stored signer signed for.
- [The contract](https://etherscan.io/address/0x8198e21b16cd99038c2869dfc0cb735383d04ce3#code) lets its owner replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

Unverified code. Function 0xe7474dce(address to, bytes sig) recovers sig over keccak256(abi.encode(to)) with ecrecover (no message prefix) and compares the result with the address in storage slot 12 (0xb6d5...7e4d at the block); a mismatch reverts with INVALID_SIGNATURE. A call with slot 12 overridden to a test key and a signature by that key succeeds from any sender, so the comparison is with slot 12 and the path is open at the block. Each address receives one NFT ('You already received an NFT!'). setSignerAddress (0x046dc166) runs the owner check and writes slot 12; the owner (slot 8) is an EOA with nonce 588. The public mint reverts with 'Mint is not public!'; the owner can toggle it. The xoid redemption path needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the code.
- Ruled out: a gas amount fixed for the recovery: each of the three STATICCALLs in the code is preceded directly by GAS, so the recovery gets all remaining gas; the dossier lists no replay.
- Ruled out: a signature already acted on by another party: the signed mint is a free allow-list mint, nothing is paid against it.
- Ruled out: the signed path closed for good: an override call with a matching signature succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
