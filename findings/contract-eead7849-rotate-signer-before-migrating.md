---
id: contract-eead7849-rotate-signer-before-migrating
format: 2
title: Gacha presale signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed gacha purchases fail once the signer key's account takes real code; the owner can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeead7849149316ed67094e51096164ab24ad3e53'
  code: bytecode
  code_url: https://etherscan.io/address/0xeead7849149316ed67094e51096164ab24ad3e53#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSecretSigner before the account of the current signer key moves to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 6346f36bd41461044e57
  says: selector 0x46f36bd4 is dispatched to the gacha purchase entry
  for:
  - what
- id: presale-gate
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 60011515600c60069054906101000a900460ff16151514611dff57
  says: the gacha purchase requires the presale flag (slot 0xc, byte 6) to be set
  for:
  - what
- id: verify-call
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 5b6120288a8a8a8a8a61441c56
  says: after the payment check the gacha purchase calls the signature check routine with five arguments
  for:
  - what
- id: ecrecover
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 60018187878760405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156145bc57
  says: the routine calls precompile 0x01 (ecrecover) with hash, v, r, s and all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161461468857
  says: the recovered address is compared with the address in storage slot 2
  for:
  - evidence-1
  - justification
  - what
- id: error-text
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the code carries the revert text 'ECDSA signature is not valid.'
  for:
  - notes
- id: slot2
  storage: '0xeead7849149316ed67094e51096164ab24ad3e53'
  slot: '0x2'
  is: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  says: slot 2, the stored signer, holds 0x63faf9ad...
  for:
  - notes
- id: signer
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: secretSigner()(address)
  is: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  says: the stored secret signer is 0x63faf9ad...
  for:
  - action
  - what
- id: owner
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: owner()(address)
  is: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  says: the owner is the same address as the signer
  for:
  - action
  - what
- id: owner-eoa
  code: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - notes
- id: owner-live
  nonce: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  is: 6134
  says: the owner and signer account has sent 6,134 transactions
  for:
  - notes
- id: owner-check
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 5b6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461390f57
  says: setSecretSigner requires the caller to be the owner in slot 0
  for:
  - action
  - justification
- id: set-signer
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 5b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSecretSigner then writes its argument into slot 2
  for:
  - action
  - justification
- id: set-signer-sel
  selector: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: setSecretSigner(address)
  says: the code has setSecretSigner(address)
  for:
  - notes
- id: owner-can-set
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  is: []
  says: the owner can call setSecretSigner at the block
  for:
  - action
  - justification
- id: other-cannot-set
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: OnlyOwner methods called by non-owner
  says: any other caller is refused
  for:
  - notes
- id: presale-off
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: isPresale()(bool)
  is: false
  says: the presale is switched off at the block
  for:
  - what
- id: placebet-reverts
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  data: '0x46f36bd400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not in presale
  says: a gacha purchase at the block reverts with 'not in presale'
  for:
  - what
- id: set-presale
  bytecode: '0xeead7849149316ed67094e51096164ab24ad3e53'
  has: 5b80600c60066101000a81548160ff0219169083151502179055505056
  says: setPresale writes the presale flag (slot 0xc, byte 6)
  for:
  - what
- id: owner-can-presale
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: setPresale(bool)()
  args:
  - true
  from: '0x63faf9adbf8bff970517586d5737577b9afb8f5f'
  is: []
  says: the owner can switch the presale back on at the block
  for:
  - what
- id: other-cannot-presale
  call: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: setPresale(bool)()
  args:
  - true
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: OnlyOwner methods called by non-owner
  says: any other caller is refused
  for:
  - what
- id: set-presale-sel
  selector: '0xeead7849149316ed67094e51096164ab24ad3e53'
  fn: setPresale(bool)
  says: the code has setPresale(bool)
  for:
  - notes
- id: tx-purchase
  tx: '0x43dda39c01c44c00a22c8873bfb5e709c070343586e31d47c0bb5ed05854dc19'
  to: '0xeead7849149316ed67094e51096164ab24ad3e53'
  ok: true
  says: a gacha purchase (selector 0x46f36bd4) succeeded at block 9,238,425 (2020-01-08)
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eead7849, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified gacha sale: signed presale purchases check one stored ECDSA signer, which is also
    the owner; the owner can set a new one with setSecretSigner and switch the presale back on. INFORMATIONAL PQ-17
    notice, not LOW. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only ecrecover (0x45ab) is reached from 0x46f36bd4 via 0x441c and compared with slot 2; owner-only setSecretSigner and setPresale pass for the owner; tx 0x43dd... calls 0x46f36bd4 and succeeded"
  claims: "494dfb07e01f99548ee215e548c48c9221ae92e03f4b69a7ae36679a63e9db97"
related: []
---

## What happens

This presale contract sells gacha orders for ETH only with a commit signed by one stored key, checked by ECDSA. If that key's account takes real code, these purchases fail; an EIP-7702 delegation still works. The presale is off at this block; the owner, who holds that key, can switch it back on.

## Evidence

- The [contract's code](https://etherscan.io/address/0xeead7849149316ed67094e51096164ab24ad3e53#code) recovers the signer with ECDSA and reverts unless it equals the stored secret signer.
- A [signed gacha purchase](https://etherscan.io/tx/0x43dda39c01c44c00a22c8873bfb5e709c070343586e31d47c0bb5ed05854dc19) succeeded in January 2020.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x46f36bd4 (payable; uint32,uint256,uint256,uint8,uint256,uint256,bytes) jumps to 0x1d76: it requires the presale flag (slot 0xc, byte 6) to be set, the pause flag (slot 0xc, byte 4) clear, a price above zero and msg.value equal to it, then calls the routine at 0x441c with commitLastBlock, commit, v, r, s. That routine requires block.number <= commitLastBlock ('Commit has expired.'), hashes the commit with the 'Ethereum Signed Message:\n32' prefix, calls precompile 0x01 with all remaining gas, and requires the result to equal slot 2 (secretSigner()), else 'ECDSA signature is not valid.'. It then stores a gacha order for the caller. setSecretSigner(address) (0x386a) requires msg.sender == slot 0 (owner()) and writes slot 2. setPresale(bool) (0x336d) has the same owner check and writes slot 0xc byte 6. At the block owner() and secretSigner() are both 0x63faf9ad..., an account with no code and nonce 6134; the presale flag is off, so the signed purchase reverts with 'not in presale'. The owner check compares msg.sender, so the owner can still call these setters after its account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the code has one STATICCALL, to the recovery precompile, and the result is only compared with slot 2.
- Ruled out: a fixed gas amount: the call to the precompile passes GAS (all remaining gas), so the change's higher price breaks nothing by itself.
- Ruled out: a path closed for good: the presale is off, but the owner's account is live (no code, nonce 6134) and setPresale lets it switch the presale back on.
- Ruled out: a direct path for the same act: selector 0x372b4bc1 is a presale purchase without a signature, but it emits a different event and stores no gacha order; it is not the signed gacha purchase.
- Ruled out: a fault usable today: the signature check, expiry and payment check gate the signed purchase.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
