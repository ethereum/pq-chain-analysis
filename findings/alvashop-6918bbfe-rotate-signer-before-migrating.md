---
id: alvashop-6918bbfe-rotate-signer-before-migrating
format: 2
title: Stored signer must be rotated before that account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signature check compares an ECDSA recovery with a stored address that setSigner replaces.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  name: AlvaShop
  code: verified
  code_url: https://etherscan.io/address/0x6918bbfe2c45b98b235d542174eecadf07e116c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbfe09ed02bd4a750c9b7892bb306e54a841b11c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: contract AlvaShop is EIP712, Ownable {
  says: the contract declaration
  line: 10
  for:
  - name
- id: sub-hdr
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: function subscribe(
  says: the subscribe header
  line: 81
  for:
  - what
- id: ext-hdr
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: function extend(
  says: the extend header
  line: 110
  for:
  - what
- id: upg-hdr
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: function upgrade(
  says: the upgrade header
  line: 139
  for:
  - what
- id: sub-call
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: _checkAndTransferToken(
  says: subscribe calls the shared check
  line: 93
  for:
  - what
- id: ext-call
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: _checkAndTransferToken(
  says: extend calls the shared check
  line: 122
  for:
  - what
- id: upg-call
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: _checkAndTransferToken(
  says: upgrade calls the shared check
  line: 152
  for:
  - what
- id: verify-call
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: revert InvalidSignature();
  says: the shared check reverts when the signature verification fails
  lines:
  - 198
  - 205
  for:
  - what
- id: verify-fn
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: return ECDSA.recover(digest, signature) == signer;
  says: the whole verification function compares the ECDSA recovery with signer
  lines:
  - 226
  - 228
  for:
  - evidence-1
  - justification
  - what
- id: time-guard
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: block.timestamp >= signAt
  says: a call reverts when the block time is at or above its signing time
  lines:
  - 206
  - 208
  for:
  - what
- id: set-hdr
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner header carries onlyOwner
  line: 74
  for:
  - evidence-2
  - justification
- id: set-body
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  has: signer = _signer;
  says: setSigner assigns the stored signer
  lines:
  - 74
  - 79
  for:
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  slot: '0x4'
  is: '0x000000000000000000000000fbfe09ed02bd4a750c9b7892bb306e54a841b11c'
  says: storage slot 4 reads the signer address
  for:
  - what
- id: owner
  call: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  fn: owner()(address)
  is: '0xfbfe09ed02bd4a750c9b7892bb306e54a841b11c'
  says: the owner reads the same address
  for:
  - what
- id: signer-code
  code: '0xfbfe09ed02bd4a750c9b7892bb306e54a841b11c'
  is: empty
  says: that address has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xfbfe09ed02bd4a750c9b7892bb306e54a841b11c'
  min: 1
  says: that address has sent transactions
  for:
  - what
- id: slot-diff-bad
  call: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  data: '0x06f0b08700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041bff08329b3c8572b47b66ebf4ab3f5d656aadf82e15e4f661bca53382739ad1e21d397714f357c5b159c163b5a143a037340f7b6587015e24f6e9bac6f6eab811b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a signed subscribe by a throwaway key reverts with the InvalidSignature selector against the stored signer
  for:
  - what
- id: slot-diff-ok
  call: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  data: '0x06f0b08700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041bff08329b3c8572b47b66ebf4ab3f5d656aadf82e15e4f661bca53382739ad1e21d397714f357c5b159c163b5a143a037340f7b6587015e24f6e9bac6f6eab811b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xdf4cc36d'
  override:
    '0x6918bbfe2c45b98b235d542174eecadf07e116c9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000067e45dccbedd51e26c25a2d0c0a6369e9343551d'
  says: with slot 4 set to the throwaway key address the same call gets past the signature check and reverts with
    the ExpiredSignature selector
  for:
  - what
- id: guards-body
  source: '0x6918bbfe2c45b98b235d542174eecadf07e116c9'
  file: contracts/AlvaShop.sol
  lines:
  - 169
  - 210
  has: if (block.timestamp >= signAt) {
  says: 'the whole shared check: argument tests, signature, block time against signAt, transfer'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x6918bbfe, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature check compares an ECDSA recovery with a stored address that
    setSigner replaces. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: shared check lines 169-210 read whole (no pause flag), ECDSA.recover == signer (226-228), setSigner onlyOwner, slot 4/owner/code/nonce reads, slot differential; path state stated from guards read, remaining unknowns listed as open questions of a candidate."
  claims: "1bea0fe96e7e10b9deadb10381d8f314230034af161e2f4ff5dd4412ef976e11"
related: []
---

## What happens

subscribe, extend and upgrade need a signature that recovers with ECDSA to the stored signer. The signer has no code, has sent transactions, and is also the owner. The shared check (lines 169-210) tests call arguments, the signature and block time against signAt; it reads no pause flag.

## Evidence

- [The check](https://etherscan.io/address/0x6918bbfe2c45b98b235d542174eecadf07e116c9#code) compares the ECDSA-recovered address with the stored signer.
- [setSigner](https://etherscan.io/address/0x6918bbfe2c45b98b235d542174eecadf07e116c9#code) is onlyOwner and replaces the stored signer.

## Reviewer notes

### Mechanism

subscribe, extend and upgrade (sub-call, ext-call, upg-call) reach the shared check (verify-call), which compares ECDSA.recover with the stored signer (verify-fn). The differential (slot-diff-bad, slot-diff-ok) shows storage slot 4 is that signer. Time guard: time-guard. setSigner replaces it (set-hdr, set-body); the owner read is the same address as the signer (owner, signer-slot). Guards: guards-body is the whole shared check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch in the check: verify-fn is the whole function body (lines 226-228).
- Ruled out: Not read: whether anyone calls the signed path; the card states only the read values.

### Questions

- Not read: signAt, startAt and expireAt are caller inputs, so whether any signed request is still inside its window is not known here.
- Not read: the payer allowance or ETH sent that _transferToken needs, which depends on callers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
