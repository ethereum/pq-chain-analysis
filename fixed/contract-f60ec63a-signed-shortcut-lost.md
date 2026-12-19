---
id: contract-f60ec63a-signed-shortcut-lost
format: 2
title: 'p-ETH-USDT token: permit stops for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed approval; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf60ec63afe507bb99eef720622584dab80668af1'
  code: bytecode
  code_url: https://etherscan.io/address/0xf60ec63afe507bb99eef720622584dab80668af1#code
  copies: 3
  family: 30629684ed6b562a8b4ba504e4a6936d
  upgradeable: 'no'
value:
  usd: 110
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call once their account takes real code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xf60ec63afe507bb99eef720622584dab80668af1'
  fn: symbol()(string)
  is: p-ETH-USDT
  says: the token's symbol is p-ETH-USDT
  for:
  - what
- id: permit-fn
  selector: '0xf60ec63afe507bb99eef720622584dab80668af1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf60ec63afe507bb99eef720622584dab80668af1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-direct
  call: '0xf60ec63afe507bb99eef720622584dab80668af1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-signer
  call: '0xf60ec63afe507bb99eef720622584dab80668af1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'permit: unauthorized'
  says: permit recovers an address from the signature and rejects it when it is not the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-zero
  call: '0xf60ec63afe507bb99eef720622584dab80668af1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'permit: signature'
  says: permit rejects a signature from which the precompile recovers nothing, as it will for a signer with real
    code
  for:
  - evidence-1
- id: ecrecover-shape
  bytecode: '0xf60ec63afe507bb99eef720622584dab80668af1'
  has: 601f1981019281900390910190855afa
  says: the recovery is a STATICCALL that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xf60ec63afe507bb99eef720622584dab80668af1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf60ec63afe507bb99eef720622584dab80668af1'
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
- who: r-f60ec63a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The unverified p-ETH-USDT share token whose permit accepts only an ECDSA signature from the holder,
    beside a direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Refuter agreed; no reader
    corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA and rejects zero/mismatched signer (both reverts re-run), no 1271 selector, direct approve returns true; notes' decimals, supply, USDT reserve and 110 USDT re-read"
  claims: "16c7e9cf8ed9466d4583489c6844a7f4dad148e86084376ace04255aa84d18da"
related: []
---

## What happens

The p-ETH-USDT token lets a holder approve a spender by an ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0xf60ec63afe507bb99eef720622584dab80668af1#code) recovers a signer by ECDSA and rejects it unless it equals the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0xf60ec63afe507bb99eef720622584dab80668af1#code) sets the same allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

Unverified code (7,776 bytes, no proxy, no owner function), read from bytecode and by calls at block 26,438,999. The token is p-ETH-USDT (6 decimals, supply 100 tokens) whose RESERVE() is USDT; it holds 110 USDT. permit builds an EIP-712 digest from a constant domain separator and the permit typehash, increments the owner's nonce (mapping slot 4), and makes the one STATICCALL to the ecrecover precompile with all gas (GAS then STATICCALL). It reverts 'permit: signature' when the recovered address is zero, 'permit: unauthorized' when it differs from the owner argument, and 'permit: expired' after the deadline; it then writes allowance[owner][spender] (mapping slot 5) and emits Approval. approve writes the same allowance mapping for CALLER, so a holder with real code can approve by calling it directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile is preceded by GAS and forwards all gas.
- Ruled out: an unused copy or implementation: the address is the token itself (symbol p-ETH-USDT, supply 100 tokens, 110 USDT held) and is not a proxy; the 2 other addresses of the family are not judged here.
- Ruled out: a missing direct path: approve called from an arbitrary address returns true at the block.
- Ruled out: a closed path: permit has no pause or owner guard in the code read; the probe reaches the signer comparison. The dossier shows no calls to this address in 90 days (a lead, not stated on the card).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
