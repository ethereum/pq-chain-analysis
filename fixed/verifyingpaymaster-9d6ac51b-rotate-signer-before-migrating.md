---
id: verifyingpaymaster-9d6ac51b-rotate-signer-before-migrating
format: 2
title: 'VerifyingPaymaster: replace the verifier before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The EntryPoint deposit is 0; once funded, a verifier with real code breaks sponsorship until the
  owner rotates the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6731de143cd04d7e9aebe3b1b00adbbd4710249'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier with setVerifier before moving the current verifier's account to real code.
evidence_level: source
checks:
- id: validate
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: account-abstraction/contracts/core/BasePaymaster.sol
  lines:
  - 26
  - 30
  has: return _validatePaymasterUserOp(userOp, userOpHash, maxCost);
  says: validatePaymasterUserOp is the paymaster entry point called by the EntryPoint and runs the signature check
  for:
  - what
- id: parse
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: contracts/VerifyingPaymaster.sol
  line: 154
  has: signature = paymasterAndData[SIGNATURE_OFFSET:];
  says: the signature is read from the paymaster data of the user operation
  for:
  - evidence-1
  - what
- id: hash
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: contracts/VerifyingPaymaster.sol
  line: 99
  has: bytes32 hash = ECDSA.toEthSignedMessageHash(getHash(userOp, validUntil, validAfter, erc20Token, exchangeRate));
  says: the signed hash covers the user operation and its paymaster data fields
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: contracts/VerifyingPaymaster.sol
  line: 111
  has: if (verifier != ECDSA.recover(hash, signature)) {
  says: the paymaster compares the ECDSA-recovered signer with its stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-null
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovered address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover passes the error to _throwError
  for:
  - what
- id: ecdsa-revert
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: _throwError reverts on an invalid signature
  for:
  - justification
  - what
- id: rotate
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: contracts/VerifyingPaymaster.sol
  lines:
  - 44
  - 46
  has: function setVerifier(address _verifier) public onlyOwner {
  says: setVerifier replaces the stored verifier and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-now
  call: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: owner()(address)
  is: '0xf6731de143cd04d7e9aebe3b1b00adbbd4710249'
  says: the owner at the block is 0xf6731de143cd04d7e9aebe3b1b00adbbd4710249
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf6731de143cd04d7e9aebe3b1b00adbbd4710249'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xf6731de143cd04d7e9aebe3b1b00adbbd4710249'
  is: 135
  says: the owner has sent 135 transactions at the block
  for:
  - notes
- id: verifier-now
  call: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: verifier()(address)
  is: '0x6e1dcd49251ba93b77d51c097fa99f37c7986d57'
  says: the verifier at the block is 0x6e1dcd49251ba93b77d51c097fa99f37c7986d57
  for:
  - action
- id: verifier-code
  code: '0x6e1dcd49251ba93b77d51c097fa99f37c7986d57'
  is: empty
  says: the verifier account has no code at the block
  for:
  - action
- id: verifier-nonce
  nonce: '0x6e1dcd49251ba93b77d51c097fa99f37c7986d57'
  is: 0
  says: the verifier has sent no transaction at the block; a key that never signed is presumed live
  for:
  - notes
- id: deposit
  call: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster's EntryPoint deposit is 0 at the block
  for:
  - evidence-3
  - justification
  - what
- id: deposit-open
  source: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  file: account-abstraction/contracts/core/BasePaymaster.sol
  lines:
  - 63
  - 65
  has: function deposit() public payable {
  says: deposit is public and payable, so anyone can fund the EntryPoint deposit
  for:
  - evidence-3
  - justification
  - what
- id: deposit-to
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/StakeManager.sol
  line: 49
  has: function depositTo(address account) public payable {
  says: anyone can credit any account's EntryPoint deposit with depositTo
  for:
  - what
- id: prefund
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 332
  has: requiredPrefund = requiredGas * mUserOp.maxFeePerGas;
  says: the prefund is the operation gas times maxFeePerGas, nonzero for a nonzero fee
  for:
  - what
- id: aa31
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  lines:
  - 448
  - 450
  has: revert FailedOp(opIndex, "AA31 paymaster deposit too low");
  says: the EntryPoint reverts an operation whose prefund exceeds the paymaster deposit
  for:
  - evidence-3
  - what
- id: aa31-before-sig
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 452
  has: 'try IPaymaster(paymaster).validatePaymasterUserOp{gas : gas}(op, opInfo.userOpHash, requiredPreFund) returns
    (bytes memory _context, uint256 _validationData){'
  says: the deposit check runs before the EntryPoint calls the paymaster signature check
  for:
  - what
- id: aa33
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 456
  has: 'revert FailedOp(opIndex, string.concat("AA33 reverted: ", revertReason));'
  says: a revert from validatePaymasterUserOp becomes an AA33 FailedOp
  for:
  - notes
- id: no-1271
  selector: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: setVerifier(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xf6731de143cd04d7e9aebe3b1b00adbbd4710249'
  is: []
  says: the owner can replace the verifier with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29'
  fn: setVerifier(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9d6ac51b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): VerifyingPaymaster validates paymaster signatures
    with ECDSA.recover against a stored verifier that setVerifier replaces (onlyOwner); no ERC-1271 path. At block
    26,438,999 the verifier (no code, nonce 0) and owner (no code, nonce 135) are code-less live accounts; EntryPoint
    deposit is 0 so the paymaster is dormant, and the owner can withdraw the 0.1 ETH stake. A verifier account taking
    real code stops recovering until replaced, a 7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: validatePaymasterUserOp compares ECDSA.recover with stored verifier replaceable by onlyOwner; verifier and owner are code-less live accounts; deposit 0 makes it dormant; no ERC-1271."
  claims: "0f3c2de1c90754a5f72b0fd7652689a2bafc6407d5cf6b862b2ad164b2a1e8c4"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "faea48b5c2e85b5b52262003b9340f2eb155506b83c79165b66b531ee8ed01e8"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered, no unfixed: owner 0xf6731de1 (no code, nonce 135) replaces the verifier by a direct setVerifier call behind onlyOwner; the new owner call passes and a stranger reverts with Ownable"
  claims: "9e3a67508c7c8c3863993dc655064e91d61552b169e9e83b7a3e7dc57508a083"
related: []
---

## What happens

This paymaster sponsors user operations signed by its stored verifier with ECDSA; its deposit is 0, so it is idle until funded. If the verifier's account has real code, its signatures fail: the recovery runs before any code of the signer. setVerifier replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0x9d6ac51b972544251fcc0f2902e633e3f9bd3f29#code) recovers the paymaster signature with ECDSA and compares it with the stored verifier.
- `setVerifier` is onlyOwner and replaces the verifier; the [owner](https://etherscan.io/address/0xf6731de143cd04d7e9aebe3b1b00adbbd4710249) has no code.
- Its EntryPoint deposit is 0; the [EntryPoint](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#code) reverts AA31 below the prefund; deposit() is public payable.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster.sol lines 26-30) is called by the EntryPoint and runs _validatePaymasterUserOp (VerifyingPaymaster.sol lines 80-116). It parses validUntil, validAfter, erc20Token, exchangeRate and the signature from paymasterAndData (lines 87-93, 137-155), hashes the operation with ECDSA.toEthSignedMessageHash(getHash(userOp, ...)) (line 99), and compares verifier with ECDSA.recover(hash, signature) (line 111). ECDSA.recover calls ecrecover (ECDSA.sol line 152); a zero recovered address returns InvalidSignature (lines 153-155) and _throwError reverts "ECDSA: invalid signature" (lines 88-92, 27), which the EntryPoint turns into AA33 (EntryPoint.sol line 456). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a verifier account with real code makes validation revert; an EIP-7702 delegation still recovers. setVerifier (VerifyingPaymaster.sol lines 44-46) is onlyOwner (Ownable.sol lines 35-38, 50-52). At block 26,438,999 verifier() is 0x6E1DCd49251BA93B77d51C097Fa99F37C7986D57 and owner() is 0xf6731De143cd04d7e9aEBe3B1b00aDBBd4710249, both without code; nonces are 0 and 135. getDeposit() is 0; the v0.6 EntryPoint reverts AA31 when the deposit is below the prefund (EntryPoint.sol lines 448-450), computed as gas times maxFeePerGas (line 332), before validatePaymasterUserOp (line 452). deposit() is public payable (BasePaymaster.sol lines 63-65). Neither ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with real code: neither isValidSignature selector is in the runtime code, and the one recovery call is ECDSA.recover at VerifyingPaymaster.sol line 111.
- Ruled out: a direct path without a signature: the only check in _validatePaymasterUserOp is verifier == ECDSA.recover(hash, signature) (line 111), and its failure sets sigFailed (line 112); setVerifier (lines 44-46) is the only writer of verifier.
- Ruled out: a signature checked after another party relied on it: the paymaster checks it in the same validatePaymasterUserOp call that decides the sponsorship.
- Ruled out: a fixed gas amount: ECDSA.sol line 152 calls Solidity's ecrecover builtin with no assembly gas cap.
- Ruled out: a path closed or unset: verifier() and owner() are accounts without code at the block (nonces 0 and 135), and setVerifier is onlyOwner.
- Ruled out: a dormant contract with no way back: the EntryPoint deposit is 0, so an operation with a nonzero prefund reverts AA31 before validatePaymasterUserOp; deposit() is public payable, so it can be funded again.
- Ruled out: a copy or an implementation: this address is not a proxy and one address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered (#5704): owner-only setVerifier.
