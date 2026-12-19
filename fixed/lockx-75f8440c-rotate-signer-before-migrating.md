---
id: lockx-75f8440c-rotate-signer-before-migrating
format: 2
title: Lockx lockboxes lock if their signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a lockbox key's account takes real code, and the lockbox owner can rotate that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  name: Lockx
  project: lockx
  code: verified
  code_url: https://etherscan.io/address/0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8#code
  copies: 2
  family: b5bdc1e9756e5217b7c729e869df6e2d
  upgradeable: 'no'
  admin: '0xd327aee3a45e030f8d65f6c665e36400f3606621'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have each lockbox owner rotate its key with rotateLockboxKey before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/SignatureVerification.sol
  lines:
  - 136
  - 139
  has: address signer = expectedHash.recover(signature);
  says: the signature is recovered with ECDSA and must equal the lockbox's stored key, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is returned as an invalid signature
  for:
  - what
- id: owns
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/Deposits.sol
  lines:
  - 58
  - 60
  has: if (_erc721.ownerOf(tokenId) != msg.sender) revert NotOwner();
  says: the caller must own the lockbox NFT
  for:
  - what
- id: wdcall
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/Withdrawals.sol
  lines:
  - 83
  - 102
  has: OperationType.WITHDRAW_ETH,
  says: withdrawETH requires the lockbox owner as caller and calls verifySignature
  for:
  - what
- id: noowner
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/Lockx.sol
  line: 237
  has: function setDefaultMetadataURI(string memory newDefaultURI) external onlyOwner {
  says: the contract owner's function sets the default metadata URI
  for:
  - what
- id: rotate
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/SignatureVerification.sol
  lines:
  - 145
  - 146
  has: tokenAuth.activeLockboxPublicKey = newLockboxPublicKey;
  says: a verified ROTATE_KEY operation writes the new key
  for:
  - action
  - evidence-2
  - justification
- id: rotatefn
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/Lockx.sol
  lines:
  - 326
  - 351
  has: OperationType.ROTATE_KEY,
  says: rotateLockboxKey requires the lockbox owner as caller and the current key's signature, and passes the new
    key
  for:
  - action
  - evidence-2
  - justification
- id: rotsel
  selector: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  fn: rotateLockboxKey(uint256,bytes32,bytes,address,bytes32,uint256)
  says: rotateLockboxKey is in the runtime code
  for:
  - action
  - justification
- id: key-0
  call: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  fn: getActiveLockboxPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xd327aee3a45e030f8d65f6c665e36400f3606621'
  is: '0x080fa6ad2c9b9daa2317c70f8615a79cb65b4a7f'
  says: lockbox 0's stored key
  for:
  - notes
- id: key-1
  call: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  fn: getActiveLockboxPublicKeyForToken(uint256)(address)
  args:
  - 1
  from: '0xc4a26e163b0f281b455498414d6ab1fce06baf1b'
  is: '0x26b93714d0f9eb2664783412d3c7e498a9e19906'
  says: lockbox 1's stored key
  for:
  - notes
- id: keycode
  code: '0x26b93714d0f9eb2664783412d3c7e498a9e19906'
  is: empty
  says: lockbox 1's key has no code
  for:
  - notes
- id: lastuse
  tx: '0x71e4242a6a4e2d43deb29aca3128f2bb9e5e771488bd0c7f67a07a9ce3689d58'
  to: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  ok: true
  says: a successful call to this contract in block 23,294,296, 2025-09-05
  for:
  - notes
- id: team
  source: '0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8'
  file: contracts/Lockx.sol
  line: 2
  has: Copyright © 2025 Lockx.
  says: the verified source names Lockx as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75f8440c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''dormant: nothing called it in the 90 days'' is not backed by its checks (two 2,000-block
    windows of two events and a 2025 call); back it with a check covering the 90 days or drop the sentence (the
    card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Lockx lockboxes each move assets on one stored ECDSA key, which the owner
    can rotate with rotateLockboxKey; funds-locked. Refuter''s one objection (unbacked dormancy) was fixed by dropping
    the sentence.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "fa63165a1f3025356d5af7ee5e9153742e41087f73f36c5cb30d1906704e3270"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the lockbox owner loses and sends the transaction itself (withdrawETH etc. require ownerOf(tokenId) == msg.sender, Deposits.sol:58-60, Withdrawals.sol:82); the key is one the owner chose at mint (Lockx.sol:85-95), so the owner calls that key's wallet first and it vouches for the signature that verifySignature recovers (SignatureVerification.sol:136-137); rotateLockboxKey works the same way (Lockx.sol:326-351). ETH leaves by call with all gas (Withdrawals.sol:110), so nothing else locks."
related: []
---

## What happens

Each lockbox releases its assets only when its owner calls with a signature from the lockbox's one stored key. If that key's account takes real code, the lockbox locks; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8#code) recovers the signature with ECDSA and reverts unless it is the lockbox's stored key.
- [rotateLockboxKey](https://etherscan.io/address/0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8#code) installs a new key when the lockbox owner calls with the current key's signature.

## Reviewer notes

### Mechanism

Every signed function (withdrawETH, withdrawERC20, withdrawERC721, batchWithdraw, swapInLockbox, burnLockbox, setTokenMetadataURI, rotateLockboxKey) first requires msg.sender to own the soulbound lockbox NFT, then calls verifySignature (SignatureVerification.sol lines 115-148), which recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (line 136) and reverts unless the result equals the lockbox's stored activeLockboxPublicKey (line 137). So each signed path needs one key: the lockbox's own. ECDSA.tryRecover returns an error when ecrecover gives zero (ECDSA.sol lines 148-150), so a junk signature cannot match an unset key. rotateLockboxKey (Lockx.sol lines 326-353) passes newPublicKey to verifySignature, which writes it when opType is ROTATE_KEY and the key is nonzero (lines 145-146); it needs the owner as caller and the current key's signature. The contract has no pause. At the block lockboxes 0 to 11 exist; 0 belongs to the contract owner 0xd327aee3a45e030f8d65f6c665e36400f3606621, 1 to 11 to 0xc4a26e163b0f281b455498414d6ab1fce06baf1b, each with its own key; the twelve keys have no code and nonce 0. A swapInLockbox call succeeded on 2025-09-05.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: verifySignature has none (SignatureVerification.sol lines 136-139).
- Ruled out: an owner sweep: the contract owner's only function is setDefaultMetadataURI (Lockx.sol line 237); no onlyOwner function moves assets.
- Ruled out: an unset key accepting junk: ECDSA.recover reverts on a zero result, and every live lockbox has a nonzero key (key-0, key-1).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas; nothing fails with nobody migrating.
- Ruled out: contracts relying on an isValidSignature answer from here: the contract has no isValidSignature, and the dossier lists no dependents.
- Ruled out: the lockbox owner check is msg.sender, not a signature, so it does not change under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
