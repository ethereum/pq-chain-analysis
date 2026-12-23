---
id: account-6172f3da-signed-shortcut-lost
format: 2
title: Smart account's owner loses signed operations if its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code without ERC-1271; direct calls by the owner still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6172f3da46e3f5ad5ee68ef3831f1ac8ff0efb23'
  name: Account
  code: verified
  code_url: https://etherscan.io/address/0x0000000000001c05075915622130c16f6febc541#code
  proxy_of: '0x0000000000001c05075915622130c16f6febc541'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8a58728f977df21e4f22d4ed2b16efe57a34890a'
value:
  usd: 16
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Give the owner's new code an ERC-1271 answer for this account's hashes, or move ownership with transferOwnership,
  before migrating.
evidence_level: source
checks:
- id: impl
  storage: '0x6172f3da46e3f5ad5ee68ef3831f1ac8ff0efb23'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000001c05075915622130c16f6febc541'
  says: the proxy runs the NaniDAO Account implementation
  for:
  - notes
- id: owner
  call: '0x6172f3da46e3f5ad5ee68ef3831f1ac8ff0efb23'
  fn: owner()(address)
  is: '0x8a58728f977df21e4f22d4ed2b16efe57a34890a'
  says: the account's owner at the block
  for:
  - action
  - what
  - whose
- id: ownercode
  code: '0x8a58728f977df21e4f22d4ed2b16efe57a34890a'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x8a58728f977df21e4f22d4ed2b16efe57a34890a'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x6172f3da46e3f5ad5ee68ef3831f1ac8ff0efb23'
  - 0
  is: '1'
  says: one operation of this account went through the entry point with key 0
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6172f3da46e3f5ad5ee68ef3831f1ac8ff0efb23'
  is: '9000000000000000'
  says: the account holds 0.009 ETH
  for:
  - notes
- id: branch
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: src/Account.sol
  lines:
  - 40
  - 42
  has: '? _validateSignature(userOp, userOpHash)'
  says: operations with a nonce below type(uint64).max are checked by _validateSignature
  for:
  - what
- id: userop
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: lib/solady/src/accounts/ERC4337.sol
  lines:
  - 99
  - 101
  has: owner(), SignatureCheckerLib.toEthSignedMessageHash(userOpHash), userOp.signature
  says: the operation's signature is checked against owner()
  for:
  - evidence-1
  - what
  - whose
- id: ecdsa
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 153
  - 172
  has: if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {
  says: the library tries ecrecover first and accepts when it returns the signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 176
  - 177
  has: let f := shl(224, 0x1626ba7e)
  says: when the recovery does not match, the library asks the signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: lib/solady/src/accounts/ERC4337.sol
  lines:
  - 263
  - 265
  has: if (msg.sender != entryPoint()) _checkOwner();
  says: execute and the other call functions accept the entry point or, through _checkOwner, the owner
  for:
  - evidence-2
  - justification
  - what
- id: checkowner
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: lib/solady/src/accounts/ERC4337.sol
  line: 364
  has: if (msg.sender != owner()) if (msg.sender != address(this)) revert Unauthorized();
  says: a call from the owner's own address passes
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x0000000000001c05075915622130c16f6febc541'
  file: lib/solady/src/auth/Ownable.sol
  lines:
  - 174
  - 183
  has: function transferOwnership(address newOwner) public payable virtual onlyOwner {
  says: the owner can install a new owner
  for:
  - action
- id: validate-sel
  bytecode: '0x0000000000001c05075915622130c16f6febc541'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6172f3da, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EIP-1967 proxy running the NaniDAO Account implementation 0x0000000000001c05075915622130c16f6febc541
    (removed as not in use alone). Entry-point operations are checked with Solady SignatureCheckerLib, ecrecover
    first then ERC-1271, so an owner whose account takes real code with no ERC-1271 answer loses the signed entry-point
    path; the owner keeps a direct execute call (onlyEntryPointOrOwner). Moved from PQ-17 to PQ-19 (Choosing between
    patterns, step 3), INFORMATIONAL. Owner has no code and nonce 0, presumed live; one entry-point operation has
    gone through. Reader corrections after the pre-filing check: dropped an unchecked claim about the implementation''s
    owner and wrote the nonce bound as type(uint64).max. Author and refuter agree.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl, userop and ecdsa/fallback (Solady ecrecover first, ERC-1271 second, lines 153-177) settle the signed path; direct and checkowner keep the owner's direct call (PQ-19)."
  claims: "6d15ec3cd9b1a5934976268b2a07f06e585c35220e1ffd5517f2c700750a32b8"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the owner in the bundler's transaction before the owner's code can run, so no vouch can be set; the ERC-1271 fallback is the card's own path, not the amendment."
  claims: "cb9e35e0cad6fc810848785a00425c1c517163f741fc18db4c2422045bcc7e5d"
related: []
---

## What happens

This smart account runs entry-point operations when they carry its owner's ECDSA signature. If the owner's account takes real code, the recovery fails and the account asks that code through ERC-1271; the owner can still call it directly, and no vouch can be set in the bundler's validation.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0000000000001c05075915622130c16f6febc541#code) checks the owner's signature with ECDSA first and ERC-1271 second.
- [execute](https://etherscan.io/address/0x0000000000001c05075915622130c16f6febc541#code) accepts a direct call from the entry point or the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the Account implementation (storage slot read). validateUserOp (Account.sol 27-43) sends any operation with a nonce below type(uint64).max to _validateSignature (ERC4337.sol 94-110), which calls Solady SignatureCheckerLib.isValidSignatureNowCalldata with owner() and the eth-signed userOpHash. That library recovers with ecrecover first (lines 153-172) and only when the recovered address differs calls isValidSignature on the owner (lines 176-195). isValidSignature of the account (ERC1271.sol 60-104) uses the same library with the owner as signer. execute, executeBatch and delegateExecute take onlyEntryPointOrOwner (ERC4337.sol 263-266), so the owner can act by a direct call; transferOwnership (Ownable.sol 174-183) lets the owner replace itself. At the block the owner is 0x8a58728f977df21e4f22d4ed2b16efe57a34890a, an account with no code and a transaction count of 0 (it has only signed operations; the entry point's nonce for key 0 of this account is 1). The account holds 0.009 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271-first path: the library is Solady's, which tries ecrecover before asking a signer with code, so an owner whose new code does not answer ERC-1271 loses the signed path (lines 153-195).
- Ruled out: a lock: execute and the other call functions accept a direct call from the owner (ERC4337.sol 263-266, 363-365), so nothing is locked by the change alone.
- Ruled out: the validator path (nonce of type(uint64).max or more): it forwards the operation to a validator contract stored by the account, which does its own checking; it does not use this account's recovery. Which validators are set was not read.
- Ruled out: a key that is already a contract: the owner has no code at the block.
- Ruled out: an unused implementation: this is a proxy with an owner set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
