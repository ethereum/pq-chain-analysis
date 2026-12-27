---
id: offchainpaymaster-7fd9f00d-rotate-signer-before-migrating
format: 2
title: Paymaster rejects signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an allowed signer moves its account to real code, and the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  name: OffChainPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any allowed signer key with updateAllowedSigners before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  line: 357
  has: address signer = ECDSA.recover(signerDataHash, signerSignature);
  says: each paymaster signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  line: 358
  has: return allowedSigners[signer];
  says: the recovered address is accepted only when it is an allowed signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: the library treats a zero recovered address as an invalid signature
  for:
  - what
- id: revert
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 178
  has: else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature(); }
  says: the library reverts with ECDSAInvalidSignature for an invalid signature
  for:
  - what
- id: modes
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 18
  - 21
  has: enum PaymasterMode { Sponsor, ChargeInPostOp }
  says: the paymaster has a sponsor mode and a token-charge mode
  for:
  - what
- id: entry
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: lib/account-abstraction/contracts/core/BasePaymaster.sol
  lines:
  - 35
  - 42
  has: return _validatePaymasterUserOp(userOp, userOpHash, maxCost);
  says: the EntryPoint calls the paymaster's validation function
  for:
  - what
- id: sponsor
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 132
  - 140
  has: isValidSignature = _isValidSigner(signerDataHash, signerSignature);
  says: sponsor mode validates the signature with _isValidSigner
  for:
  - what
- id: charge
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 146
  - 159
  has: (isValidSignature, signerDataHash) = _validateChargeModeSignature(
  says: charge mode delegates its signature check to _validateChargeModeSignature
  for:
  - what
- id: chargecheck
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 203
  - 219
  has: bool isValidSignature = _isValidSigner(signerDataHash, signerSignature);
  says: the charge-mode validation also calls _isValidSigner
  for:
  - what
- id: chargepost
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 410
  - 414
  has: bool chargeSuccessful = _tryTransferToken(
  says: charge mode charges the token cost from the payer
  for:
  - what
- id: transfer
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 493
  - 502
  has: IERC20.transferFrom, ( chargeFrom, feeCollector,
  says: the charge is transferred from chargeFrom to feeCollector
  for:
  - what
- id: update
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 93
  - 105
  has: allowedSigners[signers[i]] = alloweds[i];
  says: updateAllowedSigners sets each signer's allowed flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: src/paymaster/OffChainPaymaster.sol
  lines:
  - 93
  - 96
  has: function updateAllowedSigners( address[] calldata signers, bool[] calldata alloweds ) public onlyOwner
  says: updateAllowedSigners can be called only by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: owner()(address)
  is: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  says: the owner is the Safe at 0x4c3e28cd788190f4641c5a8c41561f557a2709d3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe requires 3 signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safeowners
  call: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  fn: getOwners()(address[])
  is:
  - '0xb9e29984fe50602e7a619662ebed4f90d93824c7'
  - '0x636e1a283f753e347d7c64eb5cc12bc5314a82dd'
  - '0xb7c7124c1edf51378994f877d2a17ecd6b7901a3'
  - '0x3ab664759ea565c27260d5a2144d74f5f01c8fc0'
  - '0xcc734cebf6bd685e1d74ac6b09bf2fca867d7791'
  says: the owner Safe has five owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: version
  call: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe version 1.4.1
  for:
  - evidence-2
- id: safenonce
  call: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  fn: nonce()(uint256)
  is: 2
  says: the owner Safe has executed 2 transactions
  for:
  - evidence-2
- id: canrotate
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: updateAllowedSigners(address[],bool[])()
  args:
  - - '0x0000000000000000000000000000000000000001'
  - - true
  from: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  is: 0x
  says: the owner's call to updateAllowedSigners succeeds
  for:
  - action
  - evidence-2
  - what
- id: notowner
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: updateAllowedSigners(address[],bool[])()
  args:
  - - '0x0000000000000000000000000000000000000001'
  - - true
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: a non-owner call to updateAllowedSigners reverts
  for:
  - evidence-2
- id: deposit
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: getDeposit()(uint256)
  is: 30000000000000000
  says: the paymaster's EntryPoint deposit is 30000000000000000 wei
  for:
  - notes
- id: withdraw
  source: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  file: lib/account-abstraction/contracts/core/BasePaymaster.sol
  lines:
  - 105
  - 110
  has: function withdrawTo( address payable withdrawAddress, uint256 amount ) public onlyOwner
  says: the owner can withdraw the paymaster's EntryPoint deposit
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return empty output for accounts with real code, while a 7702 delegation still
    recovers
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: updateAllowedSigners(address[],bool[])()
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  - - true
  from: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  is: 0x
  says: the owner can allow a replacement signer with a direct call
  for:
  - notes
- id: signer-clear-owner
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: updateAllowedSigners(address[],bool[])()
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  - - false
  from: '0x4c3e28cd788190f4641c5a8c41561f557a2709d3'
  is: 0x
  says: the owner can clear a signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da'
  fn: updateAllowedSigners(address[],bool[])()
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  - - true
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused with OwnableUnauthorizedAccount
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
- who: r-7fd9f00d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OffChainPaymaster 0x7fd9f00d: _validatePaymasterUserOp both modes need a signature that _isValidSigner
    (l.353-359) checks with ECDSA.recover against allowedSigners; no ERC-1271 path and no fixed gas amount. INFORMATIONAL
    PQ-17 migration notice: the allowed signer set is only in event logs (the card names no current signer), the
    owner is a live 3-of-5 Safe 1.4.1 at 0x4c3e28cd... (5 owners, threshold 3, nonce 2) and updateAllowedSigners
    is onlyOwner (a non-owner call reverts; the owner''s succeeds). Holds /bin/bash (0.03 ETH EntryPoint deposit
    withdrawable by the owner); 0 calls in 90 days. Refuter agreed with no objection; no corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValidSigner recovers ECDSA directly against allowedSigners with no ERC-1271 path; updateAllowedSigners is onlyOwner on a live 3-of-5 Safe owner."
  claims: "d09b612166afbd02aef1d82d7b3d338616bae9701b1d93897e42cc281df47ae2"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "e48c36119b717f0deddee5c814f40ceb197ae4ab765537619a5d5a128c26f1e5"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: the owner, a live 3-of-5 Safe 1.4.1 (nonce 2, no guard or module guard at the block), sets or clears signers by a direct onlyOwner call; a stranger is refused; all new checks ok."
  claims: "5842bb6c2adbbf9129ed7c9529b845f24ddda44cd36f4345d2a938cbe01f1102"
related: []
---

## What happens

This paymaster sponsors gas or charges tokens for operations after ECDSA recovery to an allowed signer. A signer whose account takes real code stops recovering, so operations it signs fail until the owner replaces the key: the recovery runs before any code of the signer.

## Evidence

- [Verified source](https://etherscan.io/address/0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da#code) recovers each paymaster signature with ECDSA and requires the recovered address to be an allowed signer.
- The [owner](https://etherscan.io/address/0x4c3e28cd788190f4641c5a8c41561f557a2709d3), a 3-of-5 Safe multisig, can set or clear any signer with [updateAllowedSigners](https://etherscan.io/address/0x7fd9f00dffc93fde1ae66fbdf8e553fc114152da#code).

## Reviewer notes

### Mechanism

validatePaymasterUserOp in BasePaymaster.sol (lines 35-42) requires the EntryPoint caller and calls _validatePaymasterUserOp. In Sponsor mode (OffChainPaymaster.sol lines 132-140) it computes signerDataHash from the userOp, validity window, chain id and this contract and calls _isValidSigner with the signature from paymasterAndData; in ChargeInPostOp mode (lines 146-159) it decodes PaymentData and a signature and calls _validateChargeModeSignature, which also calls _isValidSigner (lines 203-219). _isValidSigner (lines 353-359) recovers the signer with ECDSA.recover and returns allowedSigners[signer]. Under EIP-8151, ecrecover returns empty output when the recovered account has real code (an EIP-7702 delegation still recovers), so ECDSA.tryRecover sees address(0), returns InvalidSignature (ECDSA.sol lines 148-151) and recover reverts with ECDSAInvalidSignature (lines 169-178); validation therefore fails for a signer whose account takes real code. updateAllowedSigners (OffChainPaymaster.sol lines 93-105) is onlyOwner and sets allowedSigners entries. At the block the owner is 0x4c3e28cd788190f4641c5a8c41561f557a2709d3, a Safe 1.4.1 proxy with five owners, threshold 3 and Safe nonce 2, so the owner is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: _isValidSigner only recovers with ECDSA and reads allowedSigners (OffChainPaymaster.sol lines 353-359).
- Ruled out: No direct-call alternative for the signer: both modes of _validatePaymasterUserOp require an allowed signer's signature (lines 131-167); no function lets a signer authorise an operation directly.
- Ruled out: No fixed gas amount: recovery uses the Solidity ecrecover builtin in ECDSA.tryRecover (ECDSA.sol line 148), not a 3,000-gas staticcall.
- Ruled out: Owner is live: owner() is the 3-of-5 Safe 1.4.1 at 0x4c3e28cd788190f4641c5a8c41561f557a2709d3 (getOwners 5, getThreshold 3, nonce 2); a non-owner call to updateAllowedSigners reverts OwnableUnauthorizedAccount (0x118cdaa7) and the owner's call succeeds.
- Ruled out: Value and activity: the tool reads $0 (0 ETH, no priced tokens) and the row records 0 transactions calling this address in the 90 days to the block. The EntryPoint deposit is 0.03 ETH (30000000000000000 wei), withdrawable by the owner through withdrawTo (onlyOwner); unpriced tokens were not enumerated, so the card does not claim it holds nothing.
- Ruled out: Allowed signer addresses are only visible in event logs, which this review cannot read; the card names none and does not claim a signer is currently set. The live owner can set or replace signers.
- Ruled out: Project: the verified source does not name a project for this paymaster and there is no explorer label, so none is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered (#5704).
