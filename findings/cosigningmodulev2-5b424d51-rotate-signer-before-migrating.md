---
id: cosigningmodulev2-5b424d51-rotate-signer-before-migrating
format: 2
title: Cosigner key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the cosigner's account takes real code; setCosigner is restricted to the stored owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  name: CosigningModuleV2
  code: verified
  code_url: https://etherscan.io/address/0x5b424d5133fae2ce64ce739cec0796343e957131#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14ae3b4df0d4e69e8602d8f0ac42b54a1c0f2391'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call setCosigner with a new key before the cosigner's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  line: 50
  has: contract CosigningModuleV2 is SignerBase {
  says: the contract is named CosigningModuleV2
  for:
  - name
- id: fn-check
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  lines:
  - 248
  - 260
  has: function checkSignature(
  says: the whole checkSignature function, which has no pause flag or time window and calls _checkCoSignature for
    a 130-byte signature
  for:
  - evidence-1
  - what
- id: fn-cosig
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  lines:
  - 467
  - 494
  has: function _checkCoSignature(
  says: the whole _checkCoSignature function, which checks the cosigner against the stored cosigner address
  for:
  - evidence-1
- id: call-cosig
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  line: 255
  has: if (_checkCoSignature(id, msg.sender, sig, hash) == SIG_VALIDATION_SUCCESS_UINT) {
  says: checkSignature calls _checkCoSignature
  for:
  - evidence-1
  - what
- id: cosig
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  line: 483
  has: if (_checkSignature(cosigner, ethSignedHash, hash, cosignerSig) == SIG_VALIDATION_SUCCESS_UINT) {
  says: the cosigner signature is checked against the stored cosigner
  for:
  - evidence-1
  - what
- id: fn-sig
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  lines:
  - 507
  - 530
  has: function _checkSignature(
  says: the whole _checkSignature function recovers with ECDSA
  for:
  - what
- id: ecdsa
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  line: 520
  has: if (signer == ECDSA.tryRecoverCalldata(ethSignedHash, sig)) {
  says: the signer is matched by ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  line: 300
  has: function setCosigner(address newCosigner) external onlyOwner {
  says: setCosigner is restricted to onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  file: contracts/bleap-v2/CosigningModuleV2.sol
  line: 191
  has: if (msg.sender != owner) revert NotOwner();
  says: onlyOwner compares the caller with the stored owner
  for:
  - action
  - evidence-2
  - justification
- id: own
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  data: '0x392dffaf123456780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a11e7abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000822d0e47a4f766d8dd5f8cb9fc87aa4506fd5f2c09df98e978e970a0c7e46141cc0164249d1b8e2cce78ccf0ab4468a73ed00cf371dffe7c23cb2adb66df2ffe251cbb4dbe7003a7b8ea9b3f8d5f61f72ed03a9e2cf6731bf4790daa54b440d7e2dd497a3588dc05df78f48e3917713ff19f1484fd35a338e2efbf75e73c12d8d63a1b000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11e7'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x5b424d5133fae2ce64ce739cec0796343e957131':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000163094f5009832e6a31a1d61bd64f853806a0981'
        '0xee2db268638df1d1c0f893e3ddb54bcfd0467d05701448646a9bb60edd7992e2': '0x0000000000000000000000003dc1ffd6e5087e30c13e2660846cb9c88684b8f5'
  says: with a throwaway owner and cosigner key set, their two signatures give the ERC-1271 magic value
  for:
  - what
- id: other-cos
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  data: '0x392dffaf123456780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a11e7abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000822d0e47a4f766d8dd5f8cb9fc87aa4506fd5f2c09df98e978e970a0c7e46141cc0164249d1b8e2cce78ccf0ab4468a73ed00cf371dffe7c23cb2adb66df2ffe251c2dbe91b4477fd6cbca6d9206db6bf991b213a6c845200ccacf7055605cb1c3ba26edbd3d046eaef902a2ad3d562977a0eb8a8a783be1d07e7c6f57e86df480131c000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11e7'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x5b424d5133fae2ce64ce739cec0796343e957131':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000163094f5009832e6a31a1d61bd64f853806a0981'
        '0xee2db268638df1d1c0f893e3ddb54bcfd0467d05701448646a9bb60edd7992e2': '0x0000000000000000000000003dc1ffd6e5087e30c13e2660846cb9c88684b8f5'
  says: the same call with another key's signature in place of the cosigner's is invalid
  for:
  - what
- id: other-own
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  data: '0x392dffaf123456780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a11e7abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000822dbe91b4477fd6cbca6d9206db6bf991b213a6c845200ccacf7055605cb1c3ba26edbd3d046eaef902a2ad3d562977a0eb8a8a783be1d07e7c6f57e86df480131cbb4dbe7003a7b8ea9b3f8d5f61f72ed03a9e2cf6731bf4790daa54b440d7e2dd497a3588dc05df78f48e3917713ff19f1484fd35a338e2efbf75e73c12d8d63a1b000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11e7'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x5b424d5133fae2ce64ce739cec0796343e957131':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000163094f5009832e6a31a1d61bd64f853806a0981'
        '0xee2db268638df1d1c0f893e3ddb54bcfd0467d05701448646a9bb60edd7992e2': '0x0000000000000000000000003dc1ffd6e5087e30c13e2660846cb9c88684b8f5'
  says: the same call with another key's signature in place of the owner's is invalid
  for:
  - what
- id: cosigner
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  fn: cosigner()(address)
  is: '0x9162521efc719578B3e238b153df04aD248c0569'
  says: the stored cosigner is nonzero
  for:
  - what
- id: cosigner-code
  code: '0x9162521efc719578b3e238b153df04ad248c0569'
  is: empty
  says: the cosigner account has no code
  for:
  - what
- id: cosigner-nonce
  nonce: '0x9162521efc719578b3e238b153df04ad248c0569'
  is: 0
  says: the cosigner account has sent no transaction
  for:
  - what
- id: owner
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  fn: owner()(address)
  is: '0x14aE3b4Df0D4e69E8602d8F0Ac42b54a1c0F2391'
  says: the stored owner is nonzero
  for:
  - justification
- id: owner-code
  code: '0x14ae3b4df0d4e69e8602d8f0ac42b54a1c0f2391'
  is: contract
  says: the stored owner holds code
  for:
  - notes
- id: prev
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  fn: prevCosigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no previous cosigner is registered
  for:
  - action
- id: set-owner
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  data: '0x02045138000000000000000000000000e1e3788613ec8e8f98f0dc220079d5fc7e4b8ff8'
  from: '0x14ae3b4df0d4e69e8602d8f0ac42b54a1c0f2391'
  is: 0x
  says: setCosigner called from the stored owner does not revert
  for:
  - action
- id: set-stranger
  call: '0x5b424d5133fae2ce64ce739cec0796343e957131'
  data: '0x02045138000000000000000000000000e1e3788613ec8e8f98f0dc220079d5fc7e4b8ff8'
  from: '0x00000000000000000000000000000000000a11e7'
  reverts_with: '0x30cd7471'
  says: setCosigner called from another address reverts with NotOwner
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5b424d51, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the cosigner''s account takes real code; setCosigner is restricted
    to the stored owner. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 248-260/467-494/483/520/300/191, paired override calls (own gives 0x1626ba7e with 130-byte sig; other-cos and other-own give 0xffffffff), cosigner() nonzero with empty code and nonce 0, prevCosigner zero, setCosigner ok from owner and NotOwner from a stranger."
  claims: "09bb94cf2ce86bfd390233e245b15d846998f5926ffdd6cc429336e63a0ff9c2"
related: []
---

## What happens

The module's checkSignature returns the ERC-1271 magic value for a registered owner's signature plus the stored cosigner's; another key's signature is invalid. The cosigner is recovered by ECDSA; it has no code and has sent no transaction.

## Evidence

- [checkSignature](https://etherscan.io/address/0x5b424d5133fae2ce64ce739cec0796343e957131#code) passes a 130-byte signature to _checkCoSignature, which checks the cosigner by ECDSA recovery.
- [setCosigner](https://etherscan.io/address/0x5b424d5133fae2ce64ce739cec0796343e957131#code) is restricted to onlyOwner, which compares the caller with the stored owner.

## Reviewer notes

### Mechanism

fn-check, call-cosig, fn-cosig, cosig, fn-sig, ecdsa: the path from checkSignature to the ECDSA match against the stored cosigner; own, other-cos, other-own: a throwaway owner and cosigner give the magic value, another key does not; setter, guard, set-owner, set-stranger: setCosigner is guarded by the stored owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fn-check: no pause flag or window in checkSignature's body.
- Ruled out: prev: no previous cosigner is registered.
- Ruled out: Only the ERC-1271 entry is described; the slow-withdrawal path and the UserOp entry are not.

### Questions

- How the stored owner, an account with code, reaches setCosigner is not read; the action rests on the guard only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
