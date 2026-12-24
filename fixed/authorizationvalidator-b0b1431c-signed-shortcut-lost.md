---
id: authorizationvalidator-b0b1431c-signed-shortcut-lost
format: 2
title: Kernel owners lose delegated command signing once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send the operation itself after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0b1431c33f17d85f1847b4b416d9d13364164c1'
  name: AuthorizationValidator
  code: verified
  code_url: https://etherscan.io/address/0xb0b1431c33f17d85f1847b4b416d9d13364164c1#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallet owners to call their wallet directly, not through signed authorizations, once their accounts
  take real code.
evidence_level: source
checks:
- id: str
  bytecode: '0xb0b1431c33f17d85f1847b4b416d9d13364164c1'
  has: '0x417574686f72697a6174696f6e2076616c696461746f723a20696e76616c6964'
  says: the deployed code holds this validator's revert string, so the verified source is the code that runs
  for:
  - evidence-1
- id: recover-owner
  source: '0xb0b1431c33f17d85f1847b4b416d9d13364164c1'
  file: src/authorization/AuthorizationValidator.sol
  lines:
  - 37
  - 43
  has: recoverEthHashSigner(authorizationHash, userOp.signature[99:]) != getKernelECDSAValidatorOwner(kernel)
  says: the operation fails unless the authorization signature recovers the wallet's ECDSA owner
  for:
  - evidence-1
  - justification
  - what
- id: owner-read
  source: '0xb0b1431c33f17d85f1847b4b416d9d13364164c1'
  file: src/authorization/AuthorizationValidator.sol
  lines:
  - 59
  - 62
  has: return validator.ecdsaValidatorStorage(address(kernel));
  says: the owner compared is the one the wallet's default validator stores for the wallet
  for:
  - evidence-1
  - what
- id: recover-fn
  source: '0xb0b1431c33f17d85f1847b4b416d9d13364164c1'
  file: src/authorization/AuthorizationValidator.sol
  line: 65
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature);
  says: each signature is recovered with ECDSA over the eth-signed hash
  for:
  - evidence-1
  - what
- id: exec
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  data: '0x51166ba07dfea38300000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000044fa238a4b709836379115543cb16ea1b8763a7a000000000000000000000000b0b1431c33f17d85f1847b4b416d9d13364164c1'
  says: getExecution(0x7dfea383) on the Kernel wallet returns executor 0x44fa...3a7a with this validator and no
    expiry
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb0b1431c33f17d85f1847b4b416d9d13364164c1'
  fn: getKernelECDSAValidatorOwner(address)(address)
  args:
  - '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  is: '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  says: the owner this validator expects for that wallet
  for:
  - what
- id: owner-code
  code: '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: tx
  tx: '0xb4e95832cf3e50b271cbe46924e166deaa311ff79479635fbeec8e5f41eac11a'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a handleOps transaction to EntryPoint v0.6 that carried the wallet's operation using this validator succeeded
  for:
  - evidence-2
  - what
- id: bundler
  code: '0x4337004ec9c1417f1c7a26ebd4b4fbed6acf9e5d'
  is: empty
  says: the account that sent that transaction has no code; it is not the owner
  for:
  - evidence-2
  - what
- id: ep-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: EntryPoint v0.6 handleOps accepts a call from an arbitrary sender
  for:
  - what
- id: direct-owner
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  is: 0x
  says: the owner's direct call to execute (a plain call, no value) succeeds
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x7046c88d'
  says: the same call from another sender reverts with NotAuthorizedCaller()
  for:
  - action
  - justification
  - what
- id: validcaller
  call: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  fn: validCaller(address,bytes)(bool)
  args:
  - '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  - 0x
  from: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  is: true
  says: the wallet's default validator admits the owner as a direct caller
  for:
  - action
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched earlier in
    the same transaction
  for:
  - what
- id: entrypoint-used
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "account 0x19445902..., whose operations this module validates, trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0b1431c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Kernel authorization validator; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed: no-vouch. The
    owner is read from the wallet''s default validator, so it is not fixed; its signed authorization is recovered
    in ERC-4337 validation, and it still calls the wallet directly. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp requires the wallet's stored owner to be recovered from the authorization (37-43) in validation; the owner's direct execute on the wallet returns, others revert."
  claims: "5786eec74a2cb99087498e065a2c64e1b2997d9caa0976935df060513cf05510"
- who: "skylenet:T-01a2a6e3-ace6-7157-9780-875fe94fa348, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner can authorize itself and send its own operation to EntryPoint v0.6, which takes a caller with code, and can call the Kernel directly."
  claims: "8a029b31331f728e4859f74159ecbc93c1b54125f026e5458de78b779aa37047"
related: []
---

## What happens

A Kernel wallet runs a delegated command when ECDSA recovers the wallet's owner from an authorization checked here. If the owner's account takes real code, it can authorize itself and send the operation to EntryPoint v0.6, so its wallet vouches first; it can also call the wallet directly.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xb0b1431c33f17d85f1847b4b416d9d13364164c1#code) requires ECDSA to recover the wallet's stored owner from the authorization signature.
- [A Kernel wallet](https://etherscan.io/address/0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4) routes one command here; a bundler sent [its last such operation](https://etherscan.io/tx/0xb4e95832cf3e50b271cbe46924e166deaa311ff79479635fbeec8e5f41eac11a).

## Reviewer notes

### Mechanism

validateUserOp (AuthorizationValidator.sol lines 15-46) is called by a Kernel v2 wallet as the validator of one command selector. It recovers the executor's signature over the operation hash (line 25) and the owner's signature over an authorization hash (line 38) with solady ECDSA, which reverts when the precompile returns nothing, and compares the second with the owner that the wallet's default ECDSA validator stores for the wallet (lines 59-62). There is no ERC-1271 branch. Kernel 0x1944...adb4 routes selector 0x7dfea383 to executor 0x44fa...3a7a with this validator, no expiry; its default validator 0x448c...e594 stores owner 0x8528...a597, an account with no code and nonce 0. Its last such operation (block 21,314,698) was sent to EntryPoint v0.6 by 0x4337...9e5d, an account with no code; handleOps is open to any sender. The owner can authorize itself, or any sender (isValidSender, line 69), and send the bundle itself, so its wallet runs first and vouches. The owner keeps a direct path: the Kernel's execute and fallback admit a caller that the default validator's validCaller accepts, which compares the stored owner with the caller and recovers nothing; the owner's direct execute succeeds at the block, another sender gets NotAuthorizedCaller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: validateUserOp compares ECDSA recoveries only (lines 37-43); validateSignature returns failure and validCaller returns false here (lines 91-97).
- Ruled out: unused code: a Kernel wallet still routes selector 0x7dfea383 to this validator at the block, with no expiry and no disabled mode.
- Ruled out: fixed-signer: the owner is not fixed; it is read from the wallet's default validator, which the wallet can replace (setDefaultValidator) or re-enable with a new owner, through the entry point or itself.
- Ruled out: rechecked-later: the executor that holds the authorization loses nothing of its own; the wallet holds 0 ETH and 0 WETH at the block, and the owner can still act directly.
- Ruled out: breaks-by-itself: no fixed gas amount; the validator forwards to solady ECDSA, which calls the precompile with all gas.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
