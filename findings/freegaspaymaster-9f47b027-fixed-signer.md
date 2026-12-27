---
id: freegaspaymaster-9f47b027-fixed-signer
format: 2
title: Paymaster stops sponsoring gas if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the key is fixed, so only a new paymaster
  helps.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  name: FreeGasPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Deploy a new paymaster with a new signer before moving the signing key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  file: contracts/paymaster/FreeGasPaymaster.sol
  lines:
  - 134
  - 140
  has: getHash(userOp, sigTime).toEthSignedMessageHash().recover(
  says: validatePaymasterUserOp recovers the paymaster signature with ECDSA and fails unless it equals verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  file: contracts/paymaster/FreeGasPaymaster.sol
  line: 21
  has: address public immutable verifyingSigner;
  says: the signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  file: contracts/paymaster/FreeGasPaymaster.sol
  lines:
  - 26
  - 27
  has: verifyingSigner = _verifyingSigner;
  says: the signer is set only in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pinned
  call: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  fn: verifyingSigner()(address)
  is: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  says: the fixed signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: embedded
  bytecode: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  has: 241a4e0b1b1c9248bfdae99d08a21b803b026b11
  says: the signer address is written into the runtime code
  for:
  - notes
- id: hook
  source: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  file: contracts/@eth-infinitism-v0.6/interfaces/IPaymaster.sol
  lines:
  - 19
  - 23
  has: 'payment validation: check if paymaster agrees to pay.'
  says: validatePaymasterUserOp is the entry point's validation hook, which bundlers simulate and run before execution
  for:
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  is: '0'
  says: the paymaster's deposit at the v0.6 entry point is zero
  for:
  - evidence-2
  - what
  - whose
- id: supported
  call: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  fn: isSupportedEntryPoint(address)(bool)
  args:
  - '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 'true'
  says: the v0.6 entry point is on the paymaster's supported list
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  file: contracts/paymaster/FreeGasPaymaster.sol
  lines:
  - 90
  - 100
  has: IEntryPoint(entryPoint).withdrawTo(withdrawAddress, amount);
  says: the owner withdraws the deposit to a whitelisted address without a signature
  for:
  - whose
- id: signer-eoa
  code: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: 0
  says: the signing key has sent no transaction; it signs off chain
  for:
  - notes
- id: owner-eoa
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner
  call: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  fn: owner()(address)
  args: []
  from: '0x1111111111111111111111111111111111111111'
  is: '0x000000000000000000000000a07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  says: the owner at the block, who has no function that replaces the signer
  for:
  - notes
- id: signer-no-setverifying
  selector: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function
  for:
  - notes
- id: signer-no-setsigner
  selector: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  fn: setSigner(address)
  absent: true
  says: no setSigner function
  for:
  - notes
- id: signer-setter-refused
  call: '0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f'
  fn: setVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  reverts: true
  says: 'a setVerifyingSigner call by the owner reverts: no such function'
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9f47b027, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FreeGasPaymaster sponsors user operations only when its validation recovers verifyingSigner, an immutable.
    Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed no-vouch: the check runs inside the entry
    point''s validation of a bundle someone else sends, where the signer''s code cannot run first (AGENTS.md table;
    the lead''s reading of 2026-12-21 on #209, point 2). Its v0.6 deposit is 0; the owner withdraws without a signature.
    Candidate on its open questions (use, other entry points, team). The refuter agreed; no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyingSigner is immutable, set only in the constructor (FreeGasPaymaster.sol:21,26-27), checked only by ECDSA in validatePaymasterUserOp (134-140); a bundler's validation is no-vouch"
  claims: "c63366eba01f412551229387b9a26fd7a20ef58839c63923d483afd1509c3246"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: verifyingSigner is an immutable in the runtime code, no setter, not a proxy; the owner's setVerifyingSigner call reverts; checked in a bundler's validation."
  claims: "21f94b8fbc28020e8799e932df1cf5aef29e73d6287aeb20074d82d90496dcd3"
related: []
---

## What happens

This paymaster pays gas for user operations that one signing key, fixed at deployment, approves. If that key's account takes real code, sponsorship stops: the check runs in a bundler's validation, where the key cannot vouch first. Its entry point deposit is empty today.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x9f47b0277b44d44aa9575c7f0e0e961651a27c9f#code) recovers the signature with ECDSA and fails unless it matches the immutable verifyingSigner.
- The [signer](https://etherscan.io/address/0x241a4e0b1b1c9248bfdae99d08a21b803b026b11) is set only in the constructor; the paymaster's deposit at the v0.6 entry point is zero.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (lines 127-144) reads a time word from paymasterAndData[20:52], hashes the user operation with getHash (sender, nonce, initCode, callData, gas fields, chain id, this address, time word), applies the eth_signed_message prefix and recovers paymasterAndData[52:] with OpenZeppelin ECDSA. A mismatch with verifyingSigner returns SIG_VALIDATION_FAILED; a match returns the time word as validation data. verifyingSigner is immutable (line 21), set only in the constructor (lines 26-27), and the runtime code embeds 0x241a...6b11. No function replaces it, and the contract is not a proxy. The hook is called by the entry point during a bundler's validation phase, before any of the signer's code can run, so the signer cannot vouch for its signature there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: validatePaymasterUserOp has only the ECDSA comparison (lines 134-143); validatePaymasterUserOpWithoutSig is not the entry point's hook and approves nothing on its own.
- Ruled out: a setter for the signer: none in the verified source; the address is an immutable in the runtime code.
- Ruled out: funds locked: the paymaster's deposit at the v0.6 entry point is zero at the block, and the owner (an account without code) can withdraw a deposit with withdrawDepositNativeToken and tokens with withdrawERC20, without any signature.
- Ruled out: a key that is already code: the signer has no code and a nonce of 0 at the block.

### Questions

- Has this paymaster sponsored any user operation (UserOperationEvent logs of the v0.6 entry point with this address as paymaster), and when last?
- Which entry points did addSupportedEntryPoint add (AddSupportedEntryPoint logs), and does any other entry point hold a deposit for it?
- Which team runs this paymaster and holds the signing key? Neither the source nor the chain names it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: stays unfixed: no-vouch under the census ruling of 2026-12-27 (#5704): the key is fixed in code and no function or upgrade replaces it.
