---
id: paragonpaymaster-63df3915-fixed-signer
format: 2
title: ParagonPaymaster stops sponsoring if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can still withdraw the deposit by
  a direct call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  name: ParagonPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x63df3915a65b0222af715238c17a2fd2e9a19ec7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7aa50053b5ecd6a7db93107ff58b63d4dd3c086'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Deploy a new paymaster with a new signer and move the deposit with withdrawTo before the current signer's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: contracts/ParagonPaymaster.sol
  line: 95
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: _validatePaymasterUserOp recovers the signer with ECDSA and compares it with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: contracts/ParagonPaymaster.sol
  line: 96
  has: return ("", _packValidationData(true, validUntil, validAfter));
  says: on mismatch it returns a failed signature, so the EntryPoint refuses the operation
  for:
  - what
- id: sigfail
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@account-abstraction/contracts/core/Helpers.sol'
  lines:
  - 65
  - 66
  has: 'function _packValidationData(bool sigFailed, uint48 validUntil, uint48 validAfter) pure returns (uint256)
    { return (sigFailed ? 1 : 0) | (uint256(validUntil) << 160) | (uint256(validAfter) << (160 + 48));'
  says: _packValidationData(true, ...) sets the failed-signature bit the EntryPoint reads
  for:
  - what
- id: pass
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: contracts/ParagonPaymaster.sol
  line: 101
  has: return ("", _packValidationData(false, validUntil, validAfter));
  says: on a match it returns a valid signature, so the EntryPoint charges gas to this paymaster
  for:
  - what
- id: pay
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: contracts/ParagonPaymaster.sol
  line: 13
  has: '* - the paymaster checks a signature to agree to PAY for GAS.'
  says: the contract's comment says the signature decides whether the paymaster pays for gas
  for:
  - what
- id: immut
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: contracts/ParagonPaymaster.sol
  line: 20
  has: address public immutable verifyingSigner;
  says: the signer is an immutable, part of the deployed code
  for:
  - action
  - evidence-1
  - what
- id: ctor
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: contracts/ParagonPaymaster.sol
  line: 31
  has: verifyingSigner = _verifyingSigner;
  says: the signer is set once, in the constructor
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: verifyingSigner()(address)
  is: '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
  says: verifyingSigner() returns 0x0b07421b023c66ae59e6e76baf72676fe43ef7b0 at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
  is: empty
  says: 'the signer''s account has no code at the block: an ECDSA key controls it'
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x0b07421b023c66ae59e6e76baf72676fe43ef7b0'
  is: 46
  says: 'the signer has sent 46 transactions: a live key'
  for:
  - notes
- id: owner
  call: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: owner()(address)
  is: '0xe7aa50053b5ecd6a7db93107ff58b63d4dd3c086'
  says: owner() returns 0xe7aa50053b5ecd6a7db93107ff58b63d4dd3c086 at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0xe7aa50053b5ecd6a7db93107ff58b63d4dd3c086'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xe7aa50053b5ecd6a7db93107ff58b63d4dd3c086'
  is: 10
  says: 'the owner has sent 10 transactions: a live key'
  for:
  - notes
- id: withdraw
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@account-abstraction/contracts/core/BasePaymaster.sol'
  lines:
  - 72
  - 74
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyOwner { entryPoint.withdrawTo(withdrawAddress,
    amount); }
  says: the owner withdraws the EntryPoint deposit by a direct call, no signature
  for:
  - action
  - evidence-3
  - justification
- id: deposit
  call: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: getDeposit()(uint256)
  is: '186231380763767883'
  says: the paymaster has 0.186 ETH deposited at the EntryPoint
  for:
  - evidence-2
  - justification
  - what
- id: entrypoint
  call: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: entryPoint() returns the EntryPoint at 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
  for:
  - notes
- id: only-entrypoint
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@account-abstraction/contracts/core/BasePaymaster.sol'
  lines:
  - 26
  - 30
  has: function validatePaymasterUserOp(UserOperation calldata userOp, bytes32 userOpHash, uint256 maxCost) external
    override returns (bytes memory context, uint256 validationData) { _requireFromEntryPoint(); return _validatePaymasterUserOp(userOp,
    userOpHash, maxCost); }
  says: validatePaymasterUserOp only runs when the EntryPoint calls it
  for:
  - what
- id: entrypoint-gate
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@account-abstraction/contracts/core/BasePaymaster.sol'
  line: 110
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: 'only the EntryPoint can call the validation: msg.sender must be the EntryPoint'
  for:
  - what
- id: handleops
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@account-abstraction/contracts/interfaces/IEntryPoint.sol'
  line: 128
  has: function handleOps(UserOperation[] calldata ops, address payable beneficiary) external;
  says: the EntryPoint runs a batch of user operations through handleOps
  for:
  - what
- id: empty
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the library treats an empty recovery (address zero) as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts with invalid signature when the recovery is empty
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - justification
  - what
- id: noproxy
  storage: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
- id: no-upgrade
  selector: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  is: '0'
  says: the address itself holds 0 wei; the deposit sits at the EntryPoint
  for:
  - notes
- id: no-setter-verifying
  selector: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner
  for:
  - notes
- id: no-setter-update
  selector: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner
  for:
  - notes
- id: no-setter-change
  selector: '0x63df3915a65b0222af715238c17a2fd2e9a19ec7'
  fn: changeSigner(address)
  absent: true
  says: the code has no changeSigner
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63df3915, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ParagonPaymaster 0x63df3915: validatePaymasterUserOp (ParagonPaymaster.sol 76-102) compares verifyingSigner,
    an immutable set in the constructor, with ECDSA.recover of the user operation hash; on a match the EntryPoint
    charges the operation''s gas to the paymaster''s 0.186 ETH deposit, and on a mismatch it returns the failed-signature
    bit. The runtime has no ERC-1271 selector and no proxy or upgrade; the signer is an account with no code (nonce
    46) and the owner (no code, nonce 10) can withdraw the deposit with withdrawTo. INFORMATIONAL PQ-17 migration
    notice, unfixed no-vouch: the check runs in the EntryPoint''s validation call in a bundler''s transaction, so
    the signer''s account cannot run code first to vouch, and users who submit the operation lose sponsorship if
    the signer takes real code. The team deploys a new paymaster with a new signer and moves the deposit first.
    Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ParagonPaymaster compares an ECDSA recovery with an immutable verifyingSigner and never asks it through ERC-1271; the check runs in EntryPoint validation sent by a bundler, so a signer with real code cannot vouch (no-vouch), and the owner withdraws the deposit by a direct call."
  claims: "6fe31271ab29facf9529e118894fca70cb029fcfac816667dbce8a35f124cacf"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed no-vouch holds: verifyingSigner is an immutable set in the constructor, three setter selectors absent, so only an upgrade or a new deployment replaces it."
  claims: "e271d5298065a1d874fc18d4bf1e0869aef31cdfdf49ee1271be2e0c66c8fd1c"
related: []
---

## What happens

This paymaster pays gas for user operations with an ECDSA signature from one signer fixed in its code. If that signer takes real code, EIP-8151 makes the recovery fail and users lose sponsorship. A bundler sends the transaction, so the signer's account cannot vouch; EIP-7702 delegations still work.

## Evidence

- [The verified source](https://etherscan.io/address/0x63df3915a65b0222af715238c17a2fd2e9a19ec7#code) recovers the signature with ECDSA and accepts a signer fixed in the code at deployment; it never asks that account.
- [The signer](https://etherscan.io/address/0x0b07421b023c66ae59e6e76baf72676fe43ef7b0) is an account without code at the block; [the EntryPoint deposit](https://etherscan.io/address/0x63df3915a65b0222af715238c17a2fd2e9a19ec7#readContract) is 0.186 ETH.
- [The owner](https://etherscan.io/address/0xe7aa50053b5ecd6a7db93107ff58b63d4dd3c086) withdraws the EntryPoint deposit with withdrawTo, a direct call that needs no signature.

## Reviewer notes

### Mechanism

BasePaymaster.validatePaymasterUserOp (BasePaymaster.sol lines 26-30) requires msg.sender to be the EntryPoint (line 110) and calls _validatePaymasterUserOp (ParagonPaymaster.sol lines 76-102). It parses validUntil, validAfter and the signature from paymasterAndData (lines 83-85, 104-118), hashes the operation (line 92) and compares verifyingSigner with ECDSA.recover (line 95). On mismatch it returns _packValidationData(true, ...) (line 96), the failed-signature bit (Helpers.sol lines 65-66); on a match _packValidationData(false, ...) (line 101), so the EntryPoint charges the operation's gas to this paymaster's deposit (getDeposit() is entryPoint.balanceOf(this), lines 87-89; 186,231,380,763,767,883 wei). verifyingSigner is immutable (line 20), written once in the constructor (line 31); no source function writes it and the address is not a proxy. ECDSA.tryRecover (ECDSA.sol lines 152-155) calls ecrecover with all gas and treats address(0) as InvalidSignature; recover reverts (line 27). Under EIP-8151 ecrecover returns empty once the signer's account has real code (a 7702 delegation still recovers), so validation fails and sponsorship stops. The check runs in the EntryPoint's validation call in a bundler's transaction: the signer is not the sender, so its code cannot run first to vouch (no-vouch).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a second path for a signer with real code: neither isValidSignature selector is in the code, and _validatePaymasterUserOp compares only with ECDSA.recover (ParagonPaymaster.sol line 95).
- Ruled out: A setter or upgrade for the signer: verifyingSigner is immutable (line 20) and written only in the constructor (line 31); no verified source file writes it elsewhere; the EIP-1967 slot is empty and the code has no upgradeTo selector.
- Ruled out: Key state: verifyingSigner() is 0x0b07421b023c66ae59e6e76baf72676fe43ef7b0, an account without code and nonce 46 at the block: a live key.
- Ruled out: Breaks by itself: the signer has no code at the block, so a recovery still returns it; ECDSA.recover gives the precompile all gas; the dossier holds no replay or transaction of this address.
- Ruled out: A direct call that sponsors without a signature: only the EntryPoint can call validatePaymasterUserOp (BasePaymaster.sol lines 28, 110), and success needs the recovered address to equal verifyingSigner.
- Ruled out: Value: the address itself holds 0 wei and the tool reads value.usd 0; its 0.186 ETH EntryPoint deposit is gas money the owner withdraws with withdrawTo (onlyOwner, BasePaymaster.sol lines 72-74).
- Ruled out: Copies: the dossier lists this address alone (copies 1, no code family).
- Ruled out: replay evidence: none in the dossier.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: no-vouch stands (#5704): immutable signer, no setter.
