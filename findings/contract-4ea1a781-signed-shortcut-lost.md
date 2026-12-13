---
id: contract-4ea1a781-signed-shortcut-lost
format: 2
title: Smart account's signer loses signed operations once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code without ERC-1271; as owner it can still call the account
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ea1a78128b3888b6571ddadda732797ea2ccd7d'
  name: "EnsoReceiver"
  code: verified
  code_url: https://etherscan.io/address/0x4ea1a78128b3888b6571ddadda732797ea2ccd7d#code
  copies: 2
  family: b2b2d7ec4bfdbe3ec99afac8796e8af8
  admin: '0x93621dca56fe26cdee86e4f6b18e116e9758ff11'
value:
  usd: 30
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer's account takes real code, make that code answer ERC-1271, or call the account directly
  from the owner.
evidence_level: source
checks:
- id: clone
  bytecode: '0x4ea1a78128b3888b6571ddadda732797ea2ccd7d'
  has: 363d3d37363d73dde9d7e5665954c77faa50a1476b65c8e6fdeccd5af4
  says: the address is a minimal proxy that delegates every call to EnsoReceiver at 0xdde9d7e5
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdde9d7e5665954c77faa50a1476b65c8e6fdeccd'
  file: src/delegate/EnsoReceiver.sol
  lines:
  - 109
  - 110
  has: if (errors == ECDSA.RecoverError.NoError && recovered == signer) {
  says: an operation is accepted first when ECDSA recovers the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0xdde9d7e5665954c77faa50a1476b65c8e6fdeccd'
  file: src/delegate/EnsoReceiver.sol
  line: 113
  has: SignatureChecker.isValidERC1271SignatureNow(signer, userOpHash, userOp.signature)
  says: only when ECDSA fails is the signer asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xdde9d7e5665954c77faa50a1476b65c8e6fdeccd'
  file: src/delegate/EnsoReceiver.sol
  line: 47
  has: if (msg.sender != entryPoint && msg.sender != owner()) revert InvalidSender(msg.sender);
  says: functions guarded by onlyOwnerOrEntryPoint accept the entry point or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-execute
  source: '0xdde9d7e5665954c77faa50a1476b65c8e6fdeccd'
  file: src/delegate/EnsoReceiver.sol
  lines:
  - 62
  - 63
  has: function safeExecute(IERC20 token, uint256 amount, bytes calldata data) external onlyOwnerOrEntryPoint {
  says: safeExecute, which runs any call on the account itself, is open to the owner directly
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x4ea1a78128b3888b6571ddadda732797ea2ccd7d'
  fn: signer()(address)
  is: '0x93621dca56fe26cdee86e4f6b18e116e9758ff11'
  says: the account's stored signer
  for:
  - justification
  - what
- id: owner
  call: '0x4ea1a78128b3888b6571ddadda732797ea2ccd7d'
  fn: owner()(address)
  is: '0x93621dca56fe26cdee86e4f6b18e116e9758ff11'
  says: the account's owner is the same address as its signer
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x93621dca56fe26cdee86e4f6b18e116e9758ff11'
  is: empty
  says: the signer and owner has no code at the block, so its signatures count today
  for:
  - justification
- id: initialized
  storage: '0x4ea1a78128b3888b6571ddadda732797ea2ccd7d'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x1'
  says: the clone has been initialized
  for:
  - notes
- id: used
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x4ea1a78128b3888b6571ddadda732797ea2ccd7d'
  - 0
  is: '5'
  says: five operations of this account have gone through the entry point
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ea1a781, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An initialized EIP-1167 clone of the verified EnsoReceiver 1.0.0: signed operations through the
    entry point check ECDSA first and ask the signer through ERC-1271 only on a mismatch (OpenZeppelin 5.2.0 isValidERC1271SignatureNow
    called directly, lines 109-113); the signer is also the owner (no code) and can call safeExecute, executeShortcut
    and the withdraw functions directly. Moved from rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL
    (PQ-19). Used 5 times through the entry point. The refuter agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the clone pointing at EnsoReceiver, its ECDSA-first check with ERC-1271 only on a mismatch, the owner direct safeExecute path, and the signer and owner being the same address without code. PQ-19 INFORMATIONAL fits."
  claims: "3f1ec263f193de10fba523865725e33e3f9ce86916c0e50a519aa6201696f77c"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the ECDSA-first-then-ERC-1271 validation order, the owner's direct-call alternative and the code-less signer/owner are read in verified source at the block"
  claims: "f659fb0984c32e2bda396a6084b7f67ce391cdd6e70bf624bebef6c589171c18"
related: []
---

## What happens

This account runs operations sent through the ERC-4337 entry point when its stored signer, which is also its owner, signs them with ECDSA. If that account takes real code, they count only if its code answers ERC-1271; an EIP-7702 delegation keeps working. The owner can still call it directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xdde9d7e5665954c77faa50a1476b65c8e6fdeccd#code) tries ECDSA against the stored signer first and asks the signer through ERC-1271 only if that fails.
- [safeExecute](https://etherscan.io/address/0xdde9d7e5665954c77faa50a1476b65c8e6fdeccd#code) also accepts a direct call from the owner, without a signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal proxy (EIP-1167) that delegates every call to EnsoReceiver 1.0.0 at 0xdde9d7e5. validateUserOp (EnsoReceiver.sol, lines 83-95) is callable only by the entry point and calls _validateSignature (lines 97-115): it recovers the eth-signed userOpHash with ECDSA.tryRecover and accepts when it equals the stored signer; otherwise it calls SignatureChecker.isValidERC1271SignatureNow (OpenZeppelin 5.2.0 package) on the signer with the full signature. The contract calls the ERC-1271 function directly after its own ECDSA attempt, so the order is ECDSA first, not the library's code-first isValidSignatureNow. Under EIP-8151 the recovery of a signer with real code fails, so its operations pass only if its new code answers ERC-1271 for userOpHash. setSigner (lines 73-76) lets the owner replace the signer; the owner has no setter. safeExecute (line 62) and executeShortcut/executeMultiSend (_checkMsgSender, line 154) and the withdraw functions accept a direct call from the owner. At the block signer and owner are both 0x93621dca, an account with no code and nonce 1,165; the entry point v0.7 nonce of this account is 5; it holds about 30 USDC and a little ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: not affected through ERC-1271: the fallback asks a signer with code only after ECDSA fails, so a signer whose new code does not answer ERC-1271 for userOpHash loses the signed path (EnsoReceiver.sol, lines 109-114).
- Ruled out: a separate key to rotate: the signer is the owner at the block, and the owner keeps the same acts by direct calls, so this is a lost signed shortcut rather than a lost key (row's old root issue).
- Ruled out: a rated loss with nobody migrating: the recovery goes through OpenZeppelin ECDSA with no fixed gas amount, and the dossier lists no replays.
- Ruled out: an unused address: this clone is initialized (OpenZeppelin Initializable slot is 1) with its own owner, and five operations went through the entry point.
- Ruled out: the other address with the same code is not described here; its state is its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
