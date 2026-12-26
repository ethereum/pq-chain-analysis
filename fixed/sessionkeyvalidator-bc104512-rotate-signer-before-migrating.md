---
id: sessionkeyvalidator-bc104512-rotate-signer-before-migrating
format: 2
title: A session key a wallet registers here fails once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a registered session key's account takes real code, and the wallet can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  name: SessionKeyValidator
  code: verified
  code_url: https://etherscan.io/address/0xbc104512b85b2ebf1ede03ec125b3d623d0288a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any wallet that registers a session key here to set a new one with setSessionKey before the old key's
  account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: contracts/validator/SessionKeyValidator/SessionKeyValidator.sol
  line: 17
  has: contract SessionKeyValidator is IValidator {
  says: the verified source names the contract SessionKeyValidator
  for:
  - name
- id: recover
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: contracts/validator/SessionKeyValidator/SessionKeyValidator.sol
  line: 63
  has: (address recoveredAddr, ECDSA.RecoverError error,) = ECDSA.tryRecover(userOpHash, validatorSignature[0:65]);
  says: validateUserOp recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: contracts/validator/SessionKeyValidator/SessionKeyValidator.sol
  lines:
  - 67
  - 71
  has: SessionKeyInfo memory sessionKeyInfo = sessionKeys[walletAddress]; if (recoveredAddr != sessionKeyInfo.sessionKey)
    { return SIG_VALIDATION_FAILED; }
  says: the recovered address must be the session key stored for the wallet
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fail
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: contracts/validator/SessionKeyValidator/SessionKeyValidator.sol
  lines:
  - 64
  - 66
  has: if (error != ECDSA.RecoverError.NoError) { return SIG_VALIDATION_FAILED; }
  says: a recovery error fails the user operation
  for:
  - evidence-1
  - what
- id: sig1271
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: contracts/validator/SessionKeyValidator/SessionKeyValidator.sol
  lines:
  - 163
  - 171
  has: if (recoveredAddr != sessionKeyInfo.sessionKey) { return INVALID_ID; }
  says: validateSignature recovers with ECDSA and fails unless it is the calling wallet's session key
  for:
  - evidence-2
  - what
- id: zero
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: a zero recovery is returned as an error, not as a signer
  for:
  - what
- id: set
  source: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  file: contracts/validator/SessionKeyValidator/SessionKeyValidator.sol
  lines:
  - 48
  - 55
  has: function setSessionKey(address sessionKey, uint32 validUntil, bytes32 merkleRoot) external { address walletAddress
    = msg.sender;
  says: any wallet can replace its own session key, validity and root at any time
  for:
  - action
  - evidence-3
  - justification
  - what
- id: noowner
  selector: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  fn: owner()
  absent: true
  says: the runtime code has no owner() function
  for:
  - notes
- id: nopause
  selector: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  fn: paused()
  absent: true
  says: the runtime code has no paused() function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  is: '0'
  says: the validator holds no ETH
  for:
  - notes
- id: code
  code: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  is: contract
  bytes: 4877
  says: the address runs 4,877 bytes of code at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  selector: '0xbc104512b85b2ebf1ede03ec125b3d623d0288a6'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,bytes)
  says: "validateUserOp takes the operation format of EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bc104512, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SessionKeyValidator 0xbc104512 (verified source, 4,877 bytes, not a proxy). Any wallet can register
    its own session key, validity and Merkle root with setSessionKey (keyed by msg.sender). validateUserOp and validateSignature
    recover the signature with OZ ECDSA.tryRecover and accept only if it equals the calling wallet''s stored session
    key; ECDSA only, no ERC-1271 call to the key''s account. Under EIP-8151 a key whose account takes real code
    recovers address(0), which tryRecover reports as InvalidSignature, so both fail closed until the wallet sets
    a new key; an EIP-7702 delegation keeps working. No owner() and no paused() in the runtime; holds no ETH at
    block 26438999. The card claims no wallet use either way. Rated INFORMATIONAL, PQ-17 (rotate signer before migrating),
    liveness, confirmed. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only session-key validation and unrestricted wallet key rotation; no duplicate finding covers this address."
  claims: "6fcb2bb78ef994c12fca7ca58b6fb0adafd5be20d06edc48e6508265e02965fa"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "65bb0c4ffc10e9f05751c0ec82b6b455332faf75a3679c222d015a6d8f8795c1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "ba7dccb9d0b7b4fce07b27261a9e34743c14c47d37e795b13beb1d9cb30f5de3"
related: []
---

## What happens

A wallet registers its session key with setSessionKey; the module then checks that key's user operations with ECDSA only. If the key's account takes real code, it can send its operation to EntryPoint v0.7 itself, so its wallet vouches first; the wallet can also set a new key at any time.

## Evidence

- [validateUserOp](https://eth.blockscout.com/address/0xbc104512b85b2ebf1ede03ec125b3d623d0288a6?tab=contract) recovers the signature with ECDSA and fails unless it is the wallet's stored session key.
- [validateSignature](https://eth.blockscout.com/address/0xbc104512b85b2ebf1ede03ec125b3d623d0288a6?tab=contract) answers signed-message checks with the same ECDSA match against the session key.
- [setSessionKey](https://eth.blockscout.com/address/0xbc104512b85b2ebf1ede03ec125b3d623d0288a6?tab=contract) lets a wallet replace its own session key at any time.

## Reviewer notes

### Mechanism

validateUserOp recovers the first 65 bytes of the validator signature with OpenZeppelin ECDSA.tryRecover and compares the result with sessionKeys[userOp.sender].sessionKey; a mismatch or a recovery error returns SIG_VALIDATION_FAILED. It then checks a Merkle multiproof against the wallet's stored root and the call's targets, and returns the key's validUntil. validateSignature does the same ECDSA match for the calling wallet and returns the ERC-1271 magic value only for an approved caller before validUntil. Under EIP-8151 a session key whose account has real code recovers address(0); tryRecover turns that into InvalidSignature, so both functions fail closed. setSessionKey writes sessionKeys[msg.sender], so each wallet replaces its own key, validity and root at any time; the contract has no owner and no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a session key with real code: neither validateUserOp nor validateSignature asks the key's account; both use ECDSA alone.
- Ruled out: a zero recovery matching an unset key: tryRecover returns InvalidSignature for address(0), and both functions return failure on any error.
- Ruled out: a fixed gas amount for the recovery: the library calls the precompile with all gas; no real transaction of this contract is in the study's replays.
- Ruled out: proxy or implementation use: the address is not a proxy, and its entries are keyed by the calling wallet (msg.sender), so a wallet calls it directly.
- Ruled out: the same act by a direct call: the contract has no function through which the session key's own account acts for the wallet without a signature.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
