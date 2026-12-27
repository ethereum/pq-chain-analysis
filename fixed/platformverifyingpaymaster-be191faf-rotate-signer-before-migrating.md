---
id: platformverifyingpaymaster-be191faf-rotate-signer-before-migrating
format: 2
title: Paymaster signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and its owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  name: PlatformVerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658#code
  copies: 2
  family: 679d1d823d5694a3d52ec8c5c5db9633
  upgradeable: 'no'
  admin: '0x58499c480558646c0b49baac1f4f17e299a63283'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement signer with addSigner, then remove the old key with removeSigner, before that signer's
  account takes real code.
evidence_level: source
checks:
- id: entry
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: BasePaymaster.sol
  lines:
  - 35
  - 42
  has: function validatePaymasterUserOp( PackedUserOperation calldata userOp, bytes32 userOpHash, uint256 maxCost
    ) external override returns (bytes memory context, uint256 validationData) { _requireFromEntryPoint(); return
    _validatePaymasterUserOp(userOp, userOpHash, maxCost); }
  says: the EntryPoint calls validatePaymasterUserOp, which runs the paymaster's own validation
  for:
  - evidence-1
  - what
- id: is-signer-map
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: PlatformVerifyingPaymaster.sol
  line: 36
  has: mapping(address => bool) public isSigner;
  says: the trusted signers are stored in the contract in a mapping
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: PlatformVerifyingPaymaster.sol
  lines:
  - 140
  - 145
  has: bytes32 hash = MessageHashUtils.toEthSignedMessageHash( getHash(userOp, validUntil, validAfter, limits, declaredAmount)
    ); if (!isSigner[ECDSA.recover(hash, sig)]) { return ("", _packValidationData(true, validUntil, validAfter));
    }
  says: the paymaster recovers the signature with ECDSA and rejects it unless the address is in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: ECDSA.sol
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: the library calls the ecrecover precompile and treats a zero-address recovery as invalid
  for:
  - justification
  - what
- id: ecdsa-recover
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: ECDSA.sol
  lines:
  - 89
  - 93
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error, errorArg); return recovered;
    }
  says: recover throws when the recovery is invalid, so validation reverts
  for:
  - what
- id: rotate
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: PlatformVerifyingPaymaster.sol
  lines:
  - 65
  - 77
  has: function addSigner(address s) external onlyOwner { _addSigner(s); } function removeSigner(address s) external
    onlyOwner { if (!isSigner[s]) revert SignerNotFound(); if (signerCount == 1) revert CannotRemoveLastSigner();
    isSigner[s] = false;
  says: only the owner can add or remove signers, and the last signer cannot be removed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  fn: owner()(address)
  is: '0x58499C480558646c0b49BaAc1F4F17e299A63283'
  says: the owner at the block is 0x58499c480558646c0b49baac1f4f17e299a63283
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: is-signer-owner
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  fn: isSigner(address)(bool)
  args:
  - '0x58499c480558646c0b49baac1f4f17e299a63283'
  is: true
  says: the owner is in the stored signer set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer-count
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  fn: signerCount()(uint256)
  is: 1
  says: exactly one signer is set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x58499c480558646c0b49baac1f4f17e299a63283'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x58499c480558646c0b49baac1f4f17e299a63283'
  is: 71
  says: the owner account has sent transactions (nonce 71)
  for:
  - notes
- id: add-ok
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  data: '0xeb12d61e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x58499c480558646c0b49baac1f4f17e299a63283'
  is: 0x
  says: a simulated addSigner call from the owner succeeds
  for:
  - action
- id: remove-last
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  data: '0x0e316ab700000000000000000000000058499c480558646c0b49baac1f4f17e299a63283'
  from: '0x58499c480558646c0b49baac1f4f17e299a63283'
  reverts_with: '0xc4c85473'
  says: removing the only signer reverts with CannotRemoveLastSigner
  for:
  - action
- id: non-owner
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  data: '0xeb12d61e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: a caller other than the owner cannot add a signer
  for:
  - action
  - evidence-2
  - what
- id: deposit
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster has no deposit in the EntryPoint at the block
  for:
  - what
- id: get-deposit-src
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: BasePaymaster.sol
  lines:
  - 124
  - 126
  has: function getDeposit() public view returns (uint256) { return entryPoint.balanceOf(address(this)); }
  says: getDeposit reads the paymaster's balance in the EntryPoint
  for:
  - what
- id: fund
  source: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  file: BasePaymaster.sol
  lines:
  - 96
  - 98
  has: 'function deposit() public payable { entryPoint.depositTo{value: msg.value}(address(this)); }'
  says: anyone can fund the paymaster's EntryPoint deposit by calling deposit
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x58499c480558646c0b49baac1f4f17e299a63283'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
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
- who: r-be191faf, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): PlatformVerifyingPaymaster sponsors ERC-4337
    user operations signed by a stored signer; it checks ECDSA signatures with no ERC-1271 path. At block 26,438,999
    the sole signer is the owner 0x58499c... (signerCount 1, no code, nonce 71), and the owner can rotate: addSigner
    first because removeSigner reverts while signerCount is 1, then removeSigner. It has no EntryPoint deposit and
    0 ETH at the block. A signer account taking real code makes signature checks fail and operations are refused
    until the key is replaced; an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show paymaster validates ECDSA signer in isSigner, owner sole signer can add/remove, no ERC-1271, zero EntryPoint deposit."
  claims: "9115033ed87f0ed1306f73b8ac5f4a577f4bdd18fd20ff298e668cc861454827"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "5dae64b1ad54bf5e065035f00c896d7b9afecc9d17b82cb1bf689ba2c5ba5da0"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: covered holds: addSigner is onlyOwner, the live owner adds a signer by a direct call (owner ok, stranger reverts 0x118cdaa7), so a missing unfixed is correct."
  claims: "3433ee0a33712898d9e01872be88557a17b979bde25a43a0766061a44b505a7e"
related: []
---

## What happens

This paymaster sponsors user operations signed by a stored signer; only the owner can replace signers, and the sole signer is the owner. If the signer takes real code, sponsoring stops until the key is replaced: the recovery runs before any code of the signer.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658#code) accepts a paymaster signature only when it recovers to an address in the stored signer set.
- [PlatformVerifyingPaymaster](https://etherscan.io/address/0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658#code) lets its owner add and remove signers; at the block its only signer is the owner.
- [The owner account, the only signer,](https://etherscan.io/address/0x58499C480558646c0b49BaAc1F4F17e299A63283) has no code at the block.

## Reviewer notes

### Mechanism

BasePaymaster.validatePaymasterUserOp (BasePaymaster.sol:35-42) is the EntryPoint entry point and calls PlatformVerifyingPaymaster._validatePaymasterUserOp (PlatformVerifyingPaymaster.sol:125-170). It parses paymasterAndData (lines 172-197), builds the hash with getHash and toEthSignedMessageHash (lines 89-117, 140-142), and checks isSigner[ECDSA.recover(hash, sig)] (line 143). OpenZeppelin's ECDSA.recover calls ecrecover (ECDSA.sol:89-93, 142-145) and reverts with ECDSAInvalidSignature when it returns address(0). Under EIP-8151 ecrecover returns nothing for an account with real code, so the signer's signatures stop passing. isSigner is written only by addSigner and removeSigner (PlatformVerifyingPaymaster.sol:65-87), both onlyOwner; removeSigner reverts while signerCount is 1 (line 71). At the block owner() is 0x58499c480558646c0b49baac1f4f17e299a63283, isSigner(owner) is true and signerCount is 1, so the sole signer is the owner; its account has no code and nonce 71. getDeposit() reads the EntryPoint balance (BasePaymaster.sol:124-126) and is 0; deposit() is public payable (lines 96-98).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: the recovered address is only looked up in isSigner (PlatformVerifyingPaymaster.sol:143); the signer's account is never called.
- Ruled out: The signer is set and is an EOA at the block: signerCount is 1, isSigner(owner) is true, owner code is empty and its nonce is 71.
- Ruled out: The setter is reachable: addSigner succeeds in a simulated call from the owner; removeSigner from the owner reverts CannotRemoveLastSigner, so a replacement is added first; a non-owner call reverts OwnableUnauthorizedAccount.
- Ruled out: Not closed for good: there is no pause or cap, deposit() is public payable (BasePaymaster.sol:96-98), and the owner is live.
- Ruled out: No fixed gas amount: ECDSA.recover calls ecrecover with the gas Solidity forwards; the dossier has no replay and nothing breaks at activation with nobody migrating.
- Ruled out: Not a proxy or implementation: the facts read no proxy slot or DELEGATECALL, and the recovery is in this contract's own code.
- Ruled out: An EIP-7702 delegation at the signer still recovers under EIP-8151; only an account that takes real code stops recovering.
- Ruled out: No direct path sponsors a user operation without the paymaster signature; the owner's functions only add or remove signers.
- Ruled out: The signature is checked in the validation call that uses it, not later after another party relied on it.
- Ruled out: The row lists 2 addresses running this code; this card assesses only 0xbe191fafa7ac005d0ac2c9c6c2a733657f5da658.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered (#5704): owner-only addSigner replaces the key.
