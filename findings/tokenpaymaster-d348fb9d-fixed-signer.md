---
id: tokenpaymaster-d348fb9d-fixed-signer
format: 2
title: TokenPaymaster refuses its fixed signer once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; nothing can replace the signer, so only a new
  paymaster helps.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  name: TokenPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Deploy a new paymaster with another signer before this signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 149
  - 152
  has: .recover(userOp.paymasterAndData[104:]);
  says: validatePaymasterUserOp recovers the signature with ECDSA and compares it with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  file: contracts/paymaster/TokenPaymaster.sol
  line: 181
  has: return ("", SIG_VALIDATION_FAILED);
  says: a mismatch reports the signature as failed
  for:
  - what
- id: immutable
  source: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  file: contracts/paymaster/TokenPaymaster.sol
  line: 21
  has: address public immutable verifyingSigner;
  says: 'the signer is an immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  file: contracts/paymaster/TokenPaymaster.sol
  line: 46
  has: verifyingSigner = _verifyingSigner;
  says: the constructor sets the signer at deployment
  for:
  - action
  - evidence-1
  - what
- id: no1271
  selector: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the paymaster never asks a signer through ERC-1271
  for:
  - what
- id: signernonce
  nonce: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: 0
  says: the signer has sent no transaction at the block
  for:
  - notes
- id: signer
  call: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  fn: verifyingSigner()(address)
  is: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  says: the signer the paymaster trusts at the block
  for:
  - evidence-2
- id: signercode
  code: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: owner
  call: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the owner is the zero address: no owner function can be called'
  for:
  - evidence-2
  - what
- id: ep
  call: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  fn: supportedEntryPoint()(address)
  is: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  says: the entry point the paymaster serves
  for:
  - evidence-3
- id: epcalls
  bytecode: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  has: 63f465c77e
  says: the entry point's code pushes the selector of validatePaymasterUserOp
  for:
  - evidence-3
- id: deposit
  call: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  is: '0'
  says: the paymaster's deposit at its entry point is 0 at the block
  for:
  - evidence-3
  - what
- id: no-setter-signer
  selector: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: no-setter-update
  selector: '0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2'
  fn: updateVerifyingSigner(address)
  absent: true
  says: the code has no updateVerifyingSigner function
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-200, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TokenPaymaster sponsors a user operation only when its getHash digest (chain id, the paymaster, the
    operation''s nonce, sigTime) recovers to the immutable verifyingSigner. PQ-17 INFORMATIONAL liveness notice,
    unfixed no-vouch: the check runs inside EntryPoint validation, where nothing can run first, as on the other
    paymaster readings (#4268, #4243). The refuter was unsure: the entry point also calls validatePaymasterUserOpWithoutSig,
    which ignores the signature, and whether a real handleOps path uses it is unsettled; it stays the card''s open
    question, so the card remains a candidate. No direct path was shown, so no-vouch stands; no text changed.'
- who: "reader-200"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable verifyingSigner, ECDSA-only validation, zero owner and deposit as read; the WithoutSig path stays an open question."
  claims: "7aaf17f1e398de62acbc5b4f2557b17ef08085c3dd3bfc196fe6e01354038513"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: verifyingSigner is an immutable set in the constructor and setVerifyingSigner/updateVerifyingSigner are absent from the code (new checks ok); the owner is zero."
  claims: "0cf7b4fc07446003234057eea8c598d91e6f935254c5416b70b3227427f85059"
related: []
---

## What happens

This paymaster sponsors a user operation only with a signature of a signer fixed at deployment. If that account takes real code, its signatures fail here; an EIP-7702 delegation keeps working. Its owner is the zero address, and its entry point deposit is 0 at the block.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0xd348fb9d8a421f5b3cb077e819de38c9cd7fe6f2#code) recovers the signature with ECDSA and accepts only verifyingSigner, an immutable set at deployment.
- [The signer](https://etherscan.io/address/0x241a4e0b1b1c9248bfdae99d08a21b803b026b11) has no code at the block, and the paymaster's owner is the zero address.
- [Its entry point](https://etherscan.io/address/0xdc5319815cdaac2d113f7f275bc893ed7d9ca469) calls validatePaymasterUserOp and holds a deposit of 0 for this paymaster at the block.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (lines 140-183) reads the token, exchange rate and validity time from paymasterAndData, hashes the operation with them (getHash, lines 106-134), adds the signed-message prefix, recovers the signature in paymasterAndData[104:] with ECDSA and compares it with verifyingSigner (lines 149-152). On a mismatch it returns SIG_VALIDATION_FAILED (line 181). verifyingSigner is an immutable set in the constructor (lines 21, 46): no function writes it, and the code has no proxy path. The signer 0x241a4e0b... has no code and has sent no transaction at the block. The recovery runs inside the entry point's validation of the operation, called by whoever bundles it, before any code of the signer could run in that transaction, so the signer cannot vouch there; users who submit its signatures cannot make it vouch either. The owner is the zero address, so no owner function (withdrawals, price limits, oracle) can be called. The paymaster's deposit at its entry point 0xdc5319... is 0 at the block, so it sponsors nothing until someone funds it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the paymaster's code has no isValidSignature selector (0x1626ba7e).
- Ruled out: a way to replace the signer: verifyingSigner is immutable (line 21), written only in the constructor (line 46); the contract is not a proxy.
- Ruled out: the signer already being a contract: it has no code at the block.
- Ruled out: a rated issue beside the notice: the recovery is OpenZeppelin's ECDSA, which forwards all gas to the precompile; no fixed gas amount.

### Questions

- The entry point's code also holds the selector of validatePaymasterUserOpWithoutSig (0x682fb5a2), which returns the context whatever the signature. Its source is not in the dossier: does any path of handleOps use it for a real operation, so that sponsorship would not need the signer?

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the signer is an immutable set in the constructor and no function replaces it, so unfixed no-vouch stands.
