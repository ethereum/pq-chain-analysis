---
id: verifyingpaymaster-95341fe3-fixed-signer
format: 2
title: Paymaster stops sponsoring operations if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the fixed signer takes real code; its signature then no longer recovers and
  sponsorship stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x95341fe310fcdca0d08c7b263773963ff4bc3439#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new paymaster with a new signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: contracts/samples/VerifyingPaymaster.sol
  lines:
  - 72
  - 78
  has: verifyingSigner != hash.toEthSignedMessageHash().recover(paymasterAndData[20 :])
  says: the paymaster compares the ECDSA recovery of the operation signature with verifyingSigner and pays only
    on a match
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: immutable
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: contracts/samples/VerifyingPaymaster.sol
  lines:
  - 23
  - 27
  has: address public immutable verifyingSigner;
  says: the signer is immutable, assigned only in the constructor; no function replaces it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigfail
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: contracts/interfaces/IPaymaster.sol
  lines:
  - 24
  - 26
  has: <byte> sigFailure - (1) to mark signature failure
  says: the first byte of sigTimeRange marks a signature failure with 1
  for:
  - what
- id: ok
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 78
  has: return ("", 0);
  says: a matching signature returns sigTimeRange 0
  for:
  - evidence-1
  - what
- id: ipay
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: contracts/interfaces/IEntryPoint.sol
  line: 22
  has: the paymaster that pays for this request
  says: the entry point records the paymaster as the one that pays for a request
  for:
  - what
- id: ecdsa
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile, with no gas limit set
  for:
  - evidence-1
  - evidence-2
  - what
- id: empty
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery (address 0) is treated as an invalid signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: throw
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 90
  - 94
  has: _throwError(error);
  says: recover reverts when the recovery returns an error
  for:
  - evidence-2
  - what
- id: revert
  source: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid signature reverts with ''ECDSA: invalid signature'''
  for:
  - evidence-2
  - justification
  - what
- id: call-revert
  call: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - '0x95341fe310fcdca0d08c7b263773963ff4bc3439000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signature whose recovery is empty makes the validation revert with ''ECDSA: invalid signature'''
  for:
  - evidence-2
  - justification
  - what
- id: call-fail
  call: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - '0x95341fe310fcdca0d08c7b263773963ff4bc343928a10df3c999af4c6443ce14976442f20bd141993e84730083c63e2fcd79dd475228f4a013a80aa1e71d192bc32c9cd8dae2ffcb120334491fca886680bff9d61c'
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is:
  - 0x
  - 1
  says: a valid signature from another key returns sigTimeRange 1, so the paymaster pays nothing
  for:
  - evidence-3
- id: signer
  call: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  fn: verifyingSigner()(address)
  is: '0xe7b7516af57dd645decb52ec10b0ce92315d8404'
  says: the verifying signer the paymaster compares against is 0xE7B7...8404
  for:
  - what
- id: signer-code
  code: '0xe7b7516af57dd645decb52ec10b0ce92315d8404'
  is: empty
  says: the signer has no code at this block, so it can sign today
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xe7b7516af57dd645decb52ec10b0ce92315d8404'
  is: 7
  says: the signer account has sent 7 transactions
  for:
  - notes
- id: entry
  call: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  fn: entryPoint()(address)
  is: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  says: the paymaster's entry point is 0x0F46...163A
  for:
  - evidence-3
  - what
- id: ep-call
  bytecode: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  has: f465c77e
  says: the entry point's code contains the validatePaymasterUserOp selector
  for:
  - evidence-3
  - what
- id: ep-handle
  bytecode: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  has: 1fad948c
  says: the entry point's code contains the handleOps selector
  for:
  - evidence-3
  - what
- id: spec
  ref: https://github.com/ethereum/ercs/blob/c8d8c2107f63c996fe8b60af20081d4d911e1f9d/ERCS/erc-4337.md
  says: 'ERC-4337: bundlers send a handleOps transaction, which calls validatePaymasterUserOp'
  for:
  - evidence-3
  - what
- id: deposit
  call: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  fn: getDeposit()(uint256)
  is: 161896765715783907
  says: the paymaster has 0.1619 ETH deposited at its entry point to pay for operations
  for:
  - evidence-3
  - what
- id: owner
  call: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  fn: owner()(address)
  is: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner is the deterministic deployment proxy at 0x4e59...956C
  for:
  - notes
- id: owner-code
  bytecode: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  has: 7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe03601600081602082378035828234f58015156039578182fd5b8082525050506014600cf3
  says: the owner's code is the deterministic deployment proxy, which only deploys contracts
  for:
  - notes
- id: no1271
  bytecode: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the paymaster's code
  for:
  - notes
- id: no-proxy
  storage: '0x95341fe310fcdca0d08c7b263773963ff4bc3439'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x95341fe3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VerifyingPaymaster pays gas for a user operation only when validatePaymasterUserOp recovers its immutable
    verifyingSigner over the operation hash. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed
    third-party: users submit the operation with the signer''s signature and lose sponsorship; the signer loses
    nothing and a bundler sends handleOps, so its account cannot vouch in that call. The paymaster holds 0.1619
    ETH at its EntryPoint deposit; the owner is the deterministic deployment proxy, so only a new deployment replaces
    the signer. The refuter agreed; no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the operation signature with ECDSA and compares it to the immutable verifyingSigner; an empty recovery reverts and a bundler sends handleOps, so users lose sponsorship while the signer loses nothing (unfixed third-party); no setter, upgrade or ERC-1271 path."
  claims: "7f70b513f9fd54bb250f25b1210dc25e8390b78c8ef4637296c81810f7170690"
related: []
---

## What happens

This paymaster pays an operation's gas when its fixed signer signs with ECDSA. Once the signer has real code, EIP-8151 makes recovery empty: validation fails, users lose sponsorship, not the signer. Warming only saves gas; a vouch fails: a bundler sends the call; the signer's account is not called.

## Evidence

- The [verified source](https://etherscan.io/address/0x95341fe310fcdca0d08c7b263773963ff4bc3439#code) recovers the operation's signature with ECDSA, compares it with the immutable verifying signer, and returns sigTimeRange 0 on a match.
- OpenZeppelin's recover reverts with 'ECDSA: invalid signature' when ecrecover returns nothing; the [paymaster's validation](https://etherscan.io/address/0x95341fe310fcdca0d08c7b263773963ff4bc3439#code) uses it, and an EIP-7702 delegation still recovers.
- The [entry point](https://etherscan.io/address/0x0F46c65C17AA6b4102046935F33301f0510B163A) calls this validation in handleOps, which [bundlers](https://github.com/ethereum/ercs/blob/c8d8c2107f63c996fe8b60af20081d4d911e1f9d/ERCS/erc-4337.md) send; a signature from another key returns sigTimeRange 1. The paymaster holds 0.1619 ETH there as its deposit.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (contracts/samples/VerifyingPaymaster.sol lines 60-79) builds the hash with getHash, takes the 64- or 65-byte signature from paymasterAndData[20:], and compares verifyingSigner with hash.toEthSignedMessageHash().recover(...). A match returns ("", 0) (sigTimeRange 0); a mismatch returns ("", 1). verifyingSigner is immutable and set only in the constructor (lines 23-27); no function replaces it. OpenZeppelin's ECDSA.tryRecover calls ecrecover and returns InvalidSignature when it gives address(0) (ECDSA.sol lines 157-160); recover then reverts with 'ECDSA: invalid signature' (lines 90-94, 26-27). Under EIP-8151 ecrecover returns nothing for an account with real code, so once the signer's account takes real code the validation reverts and no operation it signs is sponsored. The EntryPoint 0x0F46...163A calls this validation during handleOps (its code holds both selectors); a bundler sends that transaction and the signer's account is not called, so the signer cannot vouch. The recovery forwards all gas (ECDSA.sol line 157), so warming the signer changes only its cost. At the block the signer is an account with no code and nonce 7; the owner is the deterministic deployment proxy 0x4e59...956C, which cannot replace the signer either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature call and no 0x1626ba7e selector in the paymaster's code; only ECDSA.recover is used (line 72).
- Ruled out: A second path that pays without a signature: validatePaymasterUserOp is the only function that returns sigTimeRange, and it always compares the recovery with verifyingSigner (lines 72-78).
- Ruled out: Proxy or clone: the EIP-1967 implementation slot is 0, the address is a 4,890-byte contract, and no upgrade function exists.
- Ruled out: The key is not a contract: verifyingSigner() is 0xE7B7...8404, an account with no code and nonce 7 at the block, so it signs today.
- Ruled out: A setter replaces the signer: verifyingSigner is immutable and assigned only in the constructor (lines 23-27); the owner is 0x4e59...956C, the deterministic deployment proxy whose code only deploys contracts, and no owner function changes the signer.
- Ruled out: Wrong root issue: the signature is checked in the same transaction that uses it (handleOps calls validatePaymasterUserOp), not later on chain, so not a signature another party relied on; ecrecover gets no fixed gas amount (ECDSA.sol line 157).
- Ruled out: Who loses: the paymaster's 0.1619 ETH deposit at the entry point pays for operations, not to the signer; users lose the sponsorship and the signer loses nothing.
- Ruled out: No transaction, scan or replay lead exists for this address in the row's data, so no real operation is cited.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
