---
id: bridgepool-8e01cc26-rotate-signer-before-migrating
format: 2
title: BridgePool signed withdrawals stop if a signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a bridge signer takes real code; the owner can add a new signer and remove the old
  one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  name: BridgePool
  code: verified
  code_url: https://etherscan.io/address/0x8e01cc26d6dd73581347c4370573ce9e59e74802#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fad56d0051483e56e13ecb08c299e6927b0d0ac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer account takes real code, have the owner add a new signer with addSigner and remove the old
  one.
evidence_level: source
checks:
- id: withdraw
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/bridge/BridgePool.sol
  line: 103
  has: function withdrawSigned(
  says: withdrawSigned pays a signed withdrawal
  for:
  - evidence-1
  - what
- id: unique
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/bridge/BridgePool.sol
  line: 111
  has: address _signer = signerUnique(message, signature);
  says: withdrawSigned recovers the signer
  for:
  - evidence-1
- id: check
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/bridge/BridgePool.sol
  line: 112
  has: 'require(signers[_signer], "BridgePool: Invalid signer");'
  says: the recovered signer must be in the signers set
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/common/signature/SigCheckable.sol
  line: 38
  has: _signer = ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA
  for:
  - what
- id: add
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/bridge/BridgePool.sol
  line: 44
  has: function addSigner(address _signer) external onlyOwner() {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-write
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/bridge/BridgePool.sol
  line: 46
  has: signers[_signer] = true;
  says: addSigner writes the signers set
  for:
  - evidence-2
  - what
- id: remove
  source: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  file: contracts/bridge/BridgePool.sol
  line: 49
  has: function removeSigner(address _signer) external onlyOwner() {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-set
  call: '0x8e01cc26d6dd73581347c4370573ce9e59e74802'
  fn: signers(address)(bool)
  args:
  - '0x0CFa0B5a1A7074f6A79B127963Cc4d525caB4931'
  is: 'true'
  says: the signer is in the signers set
  for:
  - evidence-3
- id: signer-code
  code: '0x0cfa0b5a1a7074f6a79b127963cc4d525cab4931'
  is: empty
  says: the signer has no code
  for:
  - evidence-3
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovered signer stops counting once its account has real code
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
- who: r-8e01cc26, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: BridgePool, verified: withdrawSigned (BridgePool.sol 103) recovers the signer with
    signerUnique (111), which uses ECDSA.recover (SigCheckable.sol 38) and marks the digest used, and requires signers[_signer]
    (112) before paying the payee. addSigner (44) and removeSigner (49) are onlyOwner and change the set (46, 51).
    The signer 0x0CFa0B5a is in the set and has no code at block 26438999; not a proxy. INFORMATIONAL PQ-17 migration
    notice, not LOW. Draft written by the reader from the verified source; the refuter agreed with no objection,
    and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawSigned (BridgePool.sol 103) recovers the signer with signerUnique (111) and requires signers[_signer] (112); addSigner (44) and removeSigner (49) are onlyOwner, so the owner can rotate a signer before it takes real code"
  claims: "2405ea388533722c634960edd78a8365ec75790720489b09bfa28f40bc969153"
related: []
---

## What happens

BridgePool pays a withdrawal in withdrawSigned only when the signature recovers to an address in its signers set. If a signer's account takes real code, its signatures stop counting until the owner replaces it; addSigner and removeSigner let the owner change the set.

## Evidence

- [withdrawSigned](https://etherscan.io/address/0x8e01cc26d6dd73581347c4370573ce9e59e74802#code) recovers the signer with signerUnique and requires signers[_signer].
- [addSigner](https://etherscan.io/address/0x8e01cc26d6dd73581347c4370573ce9e59e74802#code) and removeSigner are onlyOwner and write the signers set.
- The signer [0x0CFa...4931](https://etherscan.io/address/0x0cfa0b5a1a7074f6a79b127963cc4d525cab4931) is in the signers set and has no code at block 26438999.

## Reviewer notes

### Mechanism

withdrawSigned (BridgePool.sol 103) builds the withdrawal message and recovers the signer with signerUnique (111), which calls ECDSA.recover (SigCheckable.sol 38) and marks the digest used. It requires signers[_signer] (112) and transfers the token to the payee (122). addSigner (44) and removeSigner (49) are onlyOwner and write signers (46, 51). The signer 0x0CFa0B5a1A7074f6A79B127963Cc4d525caB4931 signed the TransferBySignature withdrawals and is in the signers set at block 26438999 (storage slot of signers[signer] is 1); it has no code. The owner is 0x7fad56d0 and has no code. Not a proxy. A migration notice: PQ-17, INFORMATIONAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct withdrawal of the bridged funds by the payee: withdrawals out are withdrawSigned, and removeLiquidityIfPossible pays liquidity providers their own liquidity.
- Ruled out: the signer already having code: it has no code at block 26438999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
