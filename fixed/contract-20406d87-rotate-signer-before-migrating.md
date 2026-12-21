---
id: contract-20406d87-rotate-signer-before-migrating
format: 2
title: CDS claim signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  code: bytecode
  code_url: https://etherscan.io/address/0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20f6ed3e524e132e7d8663373bef3f325a6d14a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer key with updateSigner, which the owner calls, before the signer's account moves to real
  code.
evidence_level: executed
checks:
- id: compare
  bytecode: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  has: 6003549091506001600160a01b03166108af8285610b66565b6001600160a01b0316146108d5
  says: the claim path loads the address in slot 3 and requires the recovered address to equal it
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  has: 60019060a0016020604051602081039080840390855afa15
  says: a STATICCALL to precompile 1 (ecrecover) with all gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: no1271legacy
  selector: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - notes
- id: signer-is
  call: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  fn: signer()(address)
  is: '0xABC06e5121ca390827cB702e4aDF2b6A460B5DcD'
  says: one signer key is stored
  for:
  - what
- id: token-is
  call: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  fn: token()(address)
  is: '0x3c48Ca59bf2699E51d4974d4B6D284AE52076e5e'
  says: the contract pays out this token
  for:
  - what
- id: token-name
  call: '0x3c48ca59bf2699e51d4974d4b6d284ae52076e5e'
  fn: name()(string)
  is: Capital DAO Starter Token
  says: the token is Capital DAO Starter Token
  for:
  - what
- id: balance
  call: '0x3c48ca59bf2699e51d4974d4b6d284ae52076e5e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  is: '348847525000000000000000000'
  says: the contract holds 348.8 million CDS
  for:
  - what
- id: setter
  bytecode: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  has: 5b6000546001600160a01b031633146109b15760405162461bcd60e51b8152600401610245906111dc565b6001600160a01b0381166109d75760405162461bcd60e51b815260040161024590611248565b600380546001600160a01b0319166001600160a01b038316908117909155
  says: updateSigner requires caller == owner (slot 0), a non-zero address, and writes slot 3
  for:
  - action
  - evidence-3
  - justification
- id: owner-is
  call: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  fn: owner()(address)
  is: '0x20F6eD3e524E132e7D8663373beF3F325A6D14a1'
  says: the owner is this address
  for:
  - action
  - evidence-3
  - justification
- id: owner-eoa
  code: '0x20f6ed3e524e132e7d8663373bef3f325a6d14a1'
  is: empty
  says: the owner has no code, so it is an ordinary key account
  for:
  - action
  - evidence-3
- id: tx-ok
  tx: '0xcffc57fd2a1bf1c293af9bff46bd222585b6d66e3ac6f488e1f0af5cc6b13b17'
  to: '0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd'
  ok: true
  says: a claim transaction to this contract succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0xcffc57fd2a1bf1c293af9bff46bd222585b6d66e3ac6f488e1f0af5cc6b13b17'
  run: today
  ok: true
  says: the replay on today's rules succeeds, as the receipt did
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xcffc57fd2a1bf1c293af9bff46bd222585b6d66e3ac6f488e1f0af5cc6b13b17'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the claim reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0xcffc57fd2a1bf1c293af9bff46bd222585b6d66e3ac6f488e1f0af5cc6b13b17'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the claim succeeds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-20406d87, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CDS claim signer key must be rotated before its account takes real code. This contract pays out Capital
    DAO Starter Token (CDS) claims backed by an ECDSA signature from one stored signer key. A signer whose account
    moves to real code stops counting, so claims revert; an EIP-7702 delegation keeps working. It holds 348.8 million
    CDS. Replace the signer key with updateSigner, which the owner calls, before the signer''s account moves to
    real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This contract pays out Capital DAO Starter Token (CDS) claims backed by an ECDSA signature from one stored signer key. A signer whose account moves to real code stops counting, so claims revert; an EIP-7702 delegation keeps working. It holds 348.8 million CDS.

## Evidence

- [Contract code](https://etherscan.io/address/0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd#code) compares the recovered address with the stored signer and has no ERC-1271 path.
- [A claim transaction](https://etherscan.io/tx/0xcffc57fd2a1bf1c293af9bff46bd222585b6d66e3ac6f488e1f0af5cc6b13b17) succeeded in November 2026; replayed with real code at the signer it reverts.
- [updateSigner](https://etherscan.io/address/0x20406d87be3dcbb773cf031d2ab86fd6a9fee7bd#code) replaces the signer; only the owner can call it, and the owner is an account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. The claim path (claim, claimMany) recovers each signature with the ecrecover precompile (one STATICCALL, forwarding all gas) and compares the result with the address in storage slot 3, then pays out. updateSigner(address) requires caller == owner (slot 0) and a non-zero address, then writes slot 3. Under EIP-8151 a signer account with real code recovers nothing, so the comparison fails. The replay of a real claimMany transaction (one call to this address, three claims by one signer) reverts with real code at the signer and succeeds with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector (final or legacy) in the bytecode, and the only STATICCALL is the precompile call.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so no fixed-gas-recovery issue.
- Ruled out: a rechecked signature: the claimant presents the signature in the same call that pays out, so no earlier party relies on it.
- Ruled out: an unreachable setter: the owner is an account with no code that has sent a transaction; ownership can also be renounced or transferred by the owner, which the card does not rely on.
- Ruled out: who holds the signer key is not shown by any check; the signer account has code none and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
