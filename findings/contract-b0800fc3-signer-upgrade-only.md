---
id: contract-b0800fc3-signer-upgrade-only
format: 2
title: A Biconomy-style smart account's owner must act before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; before that it can self-call updateImplement
  to replace the check.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0800fc3af73f583f297583f38d693b551eb9091'
  code: verified
  code_url: https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code
  proxy_of: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  copies: 75
  family: 7c3308e3411f9a033c6a5443566fa448
  upgradeable: 'yes'
value:
  usd: 418
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Before 0xc2be…1fc6 takes real code, self-call updateImplement to a controllable singleton, or move the wallet's
  funds out.
evidence_level: source
checks:
- id: slot0
  storage: '0xb0800fc3af73f583f297583f38d693b551eb9091'
  slot: '0x0'
  is: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  says: the proxy's masterCopy slot names the SmartAccountV2 implementation
  for:
  - evidence-3
  - justification
  - proxy_of
- id: owner
  call: '0xb0800fc3af73f583f297583f38d693b551eb9091'
  fn: getOwner()(address)
  is: '0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6'
  says: the stored owner
  for:
  - evidence-3
  - whose
- id: ownercode
  code: '0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
- id: recover
  source: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  file: contracts/wallet/base/SignatureManager.sol
  line: 186
  has: if (ECDSA.recover(userOpHash, userOp.signature[33:]) != owner) {
  says: the userOp signer is recovered with ECDSA and compared to the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  file: contracts/wallet/base/OwnerManager.sol
  lines:
  - 22
  - 24
  has: "function isOwner(address _owner) public view returns (bool) {\n        return owner == _owner;"
  says: isOwner only compares to the stored owner, no ERC-1271 path
  for:
  - evidence-1
  - what
- id: updateimpl
  source: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  file: contracts/wallet/common/Singleton.sol
  lines:
  - 11
  - 14
  has: "function updateImplement(address implement) external authorized {\n        singleton = implement;"
  says: updateImplement replaces the delegate code, gated authorized
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: authorized
  source: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  file: contracts/wallet/common/SelfAuthorized.sol
  lines:
  - 7
  - 13
  has: "function requireSelfCall() private view {\n        require(msg.sender == address(this), \"GS031\");"
  says: authorized requires the caller to be this account itself
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: selfcall
  source: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  file: contracts/wallet/base/Executor.sol
  lines:
  - 30
  - 33
  has: "(success, result) = payable(params.to).call{\n                gas: txGas,\n                value: params.value\n\
    \            }(params.data);"
  says: execute makes a low-level call to an owner-chosen `to`, which the owner can set to this account itself
  for:
  - action
  - evidence-2
  - justification
- id: validate-sel
  bytecode: '0xac78f1101883a68babcfbaccccaadc7d55e657ba'
  has: '3a871cdd'
  says: the implementation's runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0800fc3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Biconomy-style ERC-4337 account: operations need the single stored owner''s ECDSA
    signature; before migrating the owner can self-call updateImplement to replace the check. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0xac78f11, verified on Sourcify or Blockscout (#1114)"
  claims: "ba43aaf6ecbb37071e2a7d28bb6afca6a510aadba19c80e45c9ad04935318d37"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; only a prior self-call changes the check."
  claims: "ecd27193aaf11a09af1ad7b6daa86bd4030efd37fa17132cb6796aef121e3c24"
related: []
---

## What happens

This ERC-4337 smart account accepts an operation only when its single stored owner signed it, recovered with ECDSA. If the owner's account takes real code every signed op fails; only a prior self-call changes the check, and no vouch can be set in the bundler's validation.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) recovers the signer with ECDSA and fails validation unless it equals the stored owner.
- [updateImplement](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) replaces the whole singleton, but only the account itself can call it (a self-call the owner must sign).
- The proxy's own storage names [0xac78…57ba](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) as the code it runs; the [owner](https://etherscan.io/address/0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6) has no code.

## Reviewer notes

### Mechanism

0xb080…b091 is a minimal proxy whose fallback reads masterCopy from slot 0 and delegatecalls it (disassembled: SLOAD slot 0, mask to an address, DELEGATECALL, matching the deployed bytecode); slot 0 holds SmartAccountV2 0xac78…57ba. ERC-4337's EntryPoint (0x5FF1…789, the real v0.6 EntryPoint) calls validateUserOp, gated onlyEntryPoint and onlyWhiteListedBundler; SignatureManager._validateSignature recovers the userOp's signer with OpenZeppelin ECDSA.recover and returns SIG_VALIDATION_FAILED unless it equals the stored owner (OwnerManager.isOwner). OwnerManager exposes no setter for owner: it is written once, by initializeOwners in initialize. The only way to change what counts as a valid signer is Singleton.updateImplement(address), which replaces the delegate code wholesale, but it is gated `authorized` (SelfAuthorized: msg.sender == address(this)); the owner reaches it only through its own signed userOp, via execTransactionFromEntrypoint -> executeWithGuard -> Executor.execute, a low-level call to `to` with no guard set and no restriction against to == address(this). So while the owner's account still has no code, a signed userOp can call itself to install a new singleton; once the account has real code, _validateSignature always fails and no further userOp, including that self-call, can be signed.

### Checks

- Header facts: this address alone, at block 26,438,999; 75 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature (isOwner(ECDSA.recover(...))) has none; isValidSignature on this account is for others asking it to validate, not for its own userOp check.
- Ruled out: a setter for owner: OwnerManager.sol has isOwner, getOwner and initializeOwners (internal, initializer-gated) only.
- Ruled out: a fixed gas amount: ECDSA.recover and the precompile call forward available gas; validateUserOp is not bounded by a constant.
- Ruled out: an external admin that could update the singleton without the owner's signature: updateImplement is `authorized`, self-call only; no separate admin role exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-18: rewritten for the amended EIP-8151.
