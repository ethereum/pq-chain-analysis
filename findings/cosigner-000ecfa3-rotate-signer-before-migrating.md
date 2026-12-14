---
id: cosigner-000ecfa3-rotate-signer-before-migrating
format: 2
title: Cosigner refuses its owner's signatures once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner key's account takes real code, and it can transfer ownership to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  name: Cosigner
  code: verified
  code_url: https://etherscan.io/address/0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000#code
  copies: 1
  upgradeable: 'no'
  admin: '0x61c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 348
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the current owner's account to real
  code.
evidence_level: executed
checks:
- id: recover
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: src/ops/Cosigner.sol
  line: 58
  has: return isApprovedNow(ECDSA.recover(hash, signature));
  says: the recovered address is compared with the approved set, never asked for a signature
  for:
  - evidence-1
  - justification
  - what
- id: owner-approved
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: src/ops/Cosigner.sol
  line: 37
  has: if (owner() != address(0) && signer == owner()) return true;
  says: the contract's owner is always an approved signer
  for:
  - evidence-1
  - what
- id: config-branch
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: src/ops/Cosigner.sol
  line: 39
  has: if (owner().code.length > 0) {
  says: a stored set is consulted only when the owner has code
  for:
  - what
- id: config-read
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: src/ops/Cosigner.sol
  line: 40
  has: try ICommitteeSync(owner()).config(KEY, signer) returns (bytes memory configData) {
  says: that set is an expiration kept in the owner contract
  for:
  - notes
- id: validation-body
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: src/ops/Cosigner.sol
  lines:
  - 57
  - 59
  has: function _rawSignatureValidation(bytes32 hash, bytes calldata signature) internal view override returns (bool)
    { return isApprovedNow(ECDSA.recover(hash, signature)); }
  says: the whole validation is one ECDSA recovery and the approved check, with no ERC-1271 call
  for:
  - notes
- id: isvalid
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: src/ops/Cosigner.sol
  lines:
  - 67
  - 70
  has: if (!_rawSignatureValidation(hash, signature)) revert InvalidCosignature();
  says: the contract answers ERC-1271 and reverts when the validation fails
  for:
  - what
- id: ecdsa-precompile
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile itself
  for:
  - justification
  - what
- id: ecdsa-zero
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 193
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: an empty recovery is an error, not a fallback
  for:
  - what
- id: ecdsa-throw
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 128
  has: (address recovered, RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error,
    errorArg);
  says: recover reverts on that error instead of returning
  for:
  - what
- id: oz-version
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: // OpenZeppelin Contracts (last updated v5.1.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 5.1.0
  for:
  - what
- id: owner
  call: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  fn: owner()(address)
  is: '0x61C4c6670FBA2Fa8Eb5eb2d930ae6d05fC78f05C'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - what
- id: owner-slot
  storage: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  slot: 0
  is: '0x00000000000000000000000061c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c'
  says: the owner key is the contract's first storage slot
  for:
  - notes
- id: owner-code
  code: '0x61c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c'
  is: empty
  says: the owner is a plain key, so the stored-set branch is off
  for:
  - action
  - what
- id: approved-owner
  call: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  fn: isApprovedNow(address)(bool)
  args:
  - '0x61c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c'
  is: true
  says: the owner passes the approval check
  for:
  - what
- id: approved-other
  call: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  fn: isApprovedNow(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: false
  says: another address does not pass it
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 84
  - 89
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership replaces the key and only the current owner can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-writes
  source: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 95
  - 99
  has: _owner = newOwner;
  says: it writes the stored owner
  for:
  - evidence-3
  - what
- id: digest
  call: '0x00002a9c4d9497df5bd31768ec5d30eef5405000'
  fn: hashTypedData(bytes32)(bytes32)
  args:
  - '0x8a1f7bbfc32d6744d82854ccfbb7b24e5338ee3422fa2b5863add2b736554534'
  is: '0x4736162386254d8ccd5811871403ebab6b04379373a82ca3611e9630ea9ab995'
  says: the protocol's own EIP-712 digest of the cosignature in the real order
  for:
  - evidence-2
- id: signed
  call: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x4736162386254d8ccd5811871403ebab6b04379373a82ca3611e9630ea9ab995'
  - '0xfe1b686f74950dd755462086f2b3816f568851ee59c843dc2ee028f2458c3d531cf0ba329ed9bbfa86ab38d554e6e06aec2b945725e0d39ce72f46fd5de3bdbc1c'
  is: '0x1626ba7e'
  says: that real cosignature still returns the ERC-1271 magic value at the block
  for:
  - evidence-2
- id: tx
  tx: '0x78922ee1a6bf9165eefeac9d849cb0297dfd171e812f5a3a51fb0e159d421e97'
  to: '0x000642A0966d9bd49870D9519f76b5cf823f3000'
  ok: true
  says: the order with that cosignature was filled on chain
  for:
  - evidence-2
- id: reactor-cosigner
  call: '0x000000b33fe4fb9d999dd684f79b110731c3d000'
  fn: cosigner()(address)
  is: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  says: the reactor that fills these orders names this contract as its cosigner
  for:
  - notes
- id: reactor-check
  source: '0x000000b33fe4fb9d999dd684f79b110731c3d000'
  file: src/lib/CosignatureLib.sol
  line: 62
  has: if (!SignatureChecker.isValidSignatureNow(cosigner, digest, signature)) revert InvalidCosignature();
  says: the reactor checks each cosignature through SignatureChecker
  for:
  - what
- id: sigcheck-branch
  source: '0x000000b33fe4fb9d999dd684f79b110731c3d000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 33
  has: if (signer.code.length == 0) {
  says: a signer with code is asked through ERC-1271, and that signer is this contract
  for:
  - notes
- id: sigcheck-version
  source: '0x000000b33fe4fb9d999dd684f79b110731c3d000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 2
  has: // OpenZeppelin Contracts (last updated v5.4.0) (utils/cryptography/SignatureChecker.sol)
  says: the reactor's SignatureChecker is OpenZeppelin 5.4.0
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: replay-today
  replay: '0x78922ee1a6bf9165eefeac9d849cb0297dfd171e812f5a3a51fb0e159d421e97'
  run: today
  ok: true
  says: the fill succeeds today
  for:
  - notes
- id: replay-code
  replay: '0x78922ee1a6bf9165eefeac9d849cb0297dfd171e812f5a3a51fb0e159d421e97'
  run: eip8151_signer_code
  ok: false
  says: with real code at the owner the fill reverts
  for:
  - what
- id: replay-delegated
  replay: '0x78922ee1a6bf9165eefeac9d849cb0297dfd171e812f5a3a51fb0e159d421e97'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the owner it still fills
  for:
  - what
- id: no-oz56-form
  bytecode: '0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000'
  has: 0b135d3f
  absent: true
  says: the OpenZeppelin 5.6 shifted form of the ERC-1271 selector is absent
  for:
  - notes
- id: owner-nonce
  nonce: '0x61c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - notes
- id: owner-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c'
  is: '0'
  says: the owner key holds no ETH to pay for transferOwnership
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000ecfa3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cosigner, verified, 2,479 bytes, not a proxy, holds nothing. Its ERC-1271 answer is isValidSignature
    -> _rawSignatureValidation -> isApprovedNow(ECDSA.recover(hash, signature)) (Cosigner.sol 57-59, 67-70), and
    the only approved signer at the block is the owner 0x61c4...f05c, an account with no code. The owner().code.length
    > 0 branch (line 39) is reached only after a successful recovery, so it does not rescue a code-bearing owner:
    OpenZeppelin 5.1.0 ECDSA.recover reverts when ecrecover returns nothing (ECDSA.sol 124-128, 190-193), and the
    reactor''s 5.4.0 SignatureChecker does not rescue that inner recovery (LESSONS 2026-12-09). transferOwnership
    (Ownable 84-99) is onlyOwner, so the key holder rotates before its account takes real code. PQ-17, INFORMATIONAL,
    liveness, evidence executed: a real fill (tx 0x78922ee1, block 26,373,009) carries a cosignature that still
    returns 0x1626ba7e at the block, and the dossier''s replays show today ok, eip8151_signer_code failing and eip8151_signer_delegated
    ok. project and whose left empty: no verified source or on-chain fact names the team, and the address holds
    nothing. Refuter re-decoded the transaction, the digest and the replays and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The ERC-1271 answer is isApprovedNow(ECDSA.recover(hash, signature)) against the owner (Cosigner.sol 57-59, 67-70), OpenZeppelin 5.1.0 recover reverts on an empty answer (ECDSA.sol 124-128), and transferOwnership is onlyOwner, so the key holder rotates first."
  claims: "2abe7b024ffd644471f9cce0f1984e9ac62a85b094cb9cbe3c06e11a7615deec"
related: []
---

## What happens

This cosigner answers ERC-1271 checks for cosignatures, counting a signature only when it recovers to the owner. Only that owner is approved at the block; transferOwnership replaces the key. If the key takes real code, recovery reverts and cosignatures stop; an EIP-7702 delegation still works.

## Evidence

- [The verified source](https://etherscan.io/address/0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000#code) recovers each signature with ECDSA and accepts it only from the owner, its one approved signer.
- The [cosignature of a filled order](https://etherscan.io/tx/0x78922ee1a6bf9165eefeac9d849cb0297dfd171e812f5a3a51fb0e159d421e97) still returns the ERC-1271 magic value at the block.
- [transferOwnership](https://etherscan.io/address/0x000ecfa392ecdefee6e2a5c095d39b7a32f1e000#code) lets the current owner install a new key before its account takes real code.

## Reviewer notes

### Mechanism

Cosigner.sol is an ERC-1271 validator. isValidSignature (lines 67-70) reverts unless _rawSignatureValidation returns true; that function (lines 57-59) is exactly isApprovedNow(ECDSA.recover(hash, signature)). ECDSA.sol is OpenZeppelin 5.1.0 (header line 2): recover (lines 124-128) throws on a recovery error; tryRecover calls the precompile directly (line 190) and treats the zero address as InvalidSignature (lines 191-193), so a signer with real code reverts instead of being asked through ERC-1271. isApprovedNow (lines 36-50) approves the owner (line 37) and, only when the owner has code, an expiration from ICommitteeSync(owner()).config(KEY, signer) (lines 39-48). At the block the owner is 0x61c4c6670fba2fa8eb5eb2d930ae6d05fc78f05c, with no code, so it is the one approved signer; transferOwnership (Ownable.sol lines 84-89, onlyOwner) writes a new owner (lines 95-99). The reactor 0x000000b33fe4fb9d999dd684f79b110731c3d000 checks each cosignature with SignatureChecker.isValidSignatureNow (CosignatureLib.sol line 62); SignatureChecker 5.4.0 asks a signer with code through ERC-1271 (lines 32-39), and that signer is this contract, not the owner key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the owner key: the whole validation is one ECDSA recovery and the approved check (Cosigner.sol lines 57-59), no SignatureChecker is imported, and a zero recovery throws (ECDSA.sol lines 190-193) instead of asking the account. The 0x1626ba7e selector is its own isValidSignature; the 5.6 shifted form 0x0b135d3f is absent.
- Ruled out: the stored-set branch: it is read only when owner().code.length > 0 (Cosigner.sol line 39), and the owner has no code, so only the owner passes.
- Ruled out: a direct path for the same act: none of the contract's five external functions records an attestation; only transferOwnership and renounceOwnership write state (Ownable.sol lines 76-99).
- Ruled out: the replay bundling another step that checks the same key: the order's own signature is the swapper's permit, and the swapper 0x1c07e8dee041b690d2067f23946e25afd992e845 has no code, so only the cosignature step recovers 0x61c4c667; the run under EIP-8151 alone succeeds.
- Ruled out: state of the signed path: live. The cosignature of a real order still returns the magic value at the block; the study's two-week window holds 74 calls and 66 recoveries of the owner, none failed; 348 transactions in the 90 days before the block.
- Ruled out: one address in use: no proxy, one copy, no dependents; the reactor names it as its cosigner.
- Ruled out: the owner key has never sent a transaction (nonce 0) and holds no ETH, so it must be funded before sending transferOwnership.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
