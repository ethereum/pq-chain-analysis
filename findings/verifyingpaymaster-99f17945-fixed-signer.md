---
id: verifyingpaymaster-99f17945-fixed-signer
format: 2
title: Gas sponsor stops approving if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; its key is fixed, so a new paymaster
  must replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x99f17945cb2c88d894864c777132fa746e5d26f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c97458bc2f8e6ef2336c8b34a713993f78d7d63'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Deploy a new paymaster with a new signer and move the deposit to it before moving the signer's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 83
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the paymaster signature is recovered with ECDSA and compared with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 84
  has: return ("", _packValidationData(true, validUntil, validAfter));
  says: a mismatch returns a failed validation, so the operation is not sponsored
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: the signer is an immutable, fixed in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  lines:
  - 31
  - 33
  has: verifyingSigner = _verifyingSigner;
  says: the signer is set only in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  fn: verifyingSigner()(address)
  is: '0x5c97458bc2f8e6ef2336c8b34a713993f78d7d63'
  says: the fixed signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: signernocode
  code: '0x5c97458bc2f8e6ef2336c8b34a713993f78d7d63'
  is: empty
  says: the signer's account has no code at the block, so its signatures still count today
  for:
  - what
- id: owner
  call: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  fn: owner()(address)
  is: '0x5c97458bc2f8e6ef2336c8b34a713993f78d7d63'
  says: the owner is the same address as the signer
  for:
  - action
  - whose
- id: deposit
  call: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  fn: getDeposit()(uint256)
  is: '2601036124545539'
  says: the paymaster's own deposit at the EntryPoint, which pays the sponsored gas
  for:
  - whose
- id: withdraw
  source: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  file: lib/account-abstraction/contracts/core/BasePaymaster.sol
  lines:
  - 105
  - 110
  has: public onlyOwner {
  says: the owner withdraws the deposit by a direct call, with no signature
  for:
  - action
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: no-setter-verifying-signer
  selector: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  fn: setVerifyingSigner(address)
  absent: true
  says: the runtime code has no setVerifyingSigner selector
  for:
  - notes
- id: no-setter-verifier
  selector: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  fn: setVerifier(address)
  absent: true
  says: the runtime code has no setVerifier selector
  for:
  - notes
- id: no-setter-signer
  selector: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner selector
  for:
  - notes
- id: signer-setter-refused
  call: '0x99f17945cb2c88d894864c777132fa746e5d26f9'
  data: '0xf5cba98c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5c97458bc2f8e6ef2336c8b34a713993f78d7d63'
  reverts: true
  says: even the owner's direct call to a signer setter reverts, no such function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-99f17945, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VerifyingPaymaster of EntryPoint 0x0000000071727de2: sponsorship needs a signature from the immutable
    signer, also the owner (no code, nonce 54); a paymaster, not an entry point, so PQ-17, not PQ-23. INFORMATIONAL
    from MEDIUM: breaks only if the signer moves to real code; the owner withdraws the 0.0026 ETH EntryPoint deposit
    directly. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp compares with the immutable signer (line 83); owner withdraws the EntryPoint deposit directly"
  claims: "e02e280128552f3f14237d08a15fdcac2501485522388f5452129ac8e61c8710"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "c9786f4ca6b633fc176f244fc291f6ef60dfec883eba461ad8ec1d67e9335e55"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: verifyingSigner is an immutable; the new checks show no signer-setter selector and the owner's direct call reverts; transferOwnership changes only the owner (the signer's own address)"
  claims: "f49adfd27c22e814a60aa66b8466487dfa44f4792d7a30fea273d6872d18eb91"
related: []
---

## What happens

This paymaster pays gas for user operations that one key, fixed at deployment, signs with ECDSA. If that key's account takes real code, sponsoring stops: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x99f17945cb2c88d894864c777132fa746e5d26f9#code) recovers the signature with ECDSA and fails the operation unless it is verifyingSigner.
- [verifyingSigner](https://etherscan.io/address/0x99f17945cb2c88d894864c777132fa746e5d26f9#readContract) is immutable, set once in the constructor; the paymaster has no function that changes it.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster, lines 35-42) accepts calls only from the EntryPoint 0x0000000071727De22E5E9d8BAf0edAc6f37da032 and runs _validatePaymasterUserOp (VerifyingPaymaster, lines 72-90): it hashes the operation with validUntil and validAfter, recovers the signature with OpenZeppelin ECDSA.recover and returns SIG_VALIDATION_FAILED unless the result equals verifyingSigner. verifyingSigner is an immutable set in the constructor (lines 25, 31-33); the contract is not a proxy and has no setter. At the block the signer is 0x5c97458bc2f8e6ef2336c8b34a713993f78d7d63, an account with no code and nonce 54, which is also owner(). The paymaster holds no ETH itself; its EntryPoint deposit is 2,601,036,124,545,539 wei, unstaked. withdrawTo, unlockStake and withdrawStake are onlyOwner direct calls to the EntryPoint, so the owner can move the deposit without any signature, also after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validatePaymasterUserOp has none (lines 72-90).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which uses Solidity's ecrecover with all remaining gas; the paymaster's verification gas limit is set per operation by the sender.
- Ruled out: a lock of the deposit: withdrawTo (BasePaymaster, lines 105-110) is an onlyOwner direct call, and the owner is the signer's own address, which keeps calling after it takes real code.
- Ruled out: a replacement of the key: transferOwnership changes the owner only; verifyingSigner is immutable and the address is not a proxy.
- Ruled out: use: the dossier lists no calls in the 90 days to the block; operations reach the paymaster through the EntryPoint, so its use is not established here and the card does not claim it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5744: stays unfixed: no-vouch under the 2026-12-27 ruling (#5704): the signer is immutable and no direct call replaces it.
