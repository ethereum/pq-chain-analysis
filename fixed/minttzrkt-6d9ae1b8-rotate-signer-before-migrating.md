---
id: minttzrkt-6d9ae1b8-rotate-signer-before-migrating
format: 2
title: MintTZRKT whitelist signers must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account takes real code; the owner can replace each signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  name: MintTZRKT
  code: verified
  code_url: https://etherscan.io/address/0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5#code
  copies: 3
  family: 91995d47bae8b0ada6bc0a397c7499e6
  upgradeable: 'no'
  admin: '0x4ef6a665a2bd1fb7dd577fa3e98e6aedf3165a97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a whitelist signer key with its setter before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  file: contracts/MintTZRKT.sol
  lines:
  - 316
  - 317
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature over the caller's address is recovered with ECDSA and compared with a stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: mintpath
  source: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  file: contracts/MintTZRKT.sol
  lines:
  - 232
  - 248
  has: ITZRKT(_tzrktContract).mint(_msgSender(), amount);
  says: mintBilly mints to the caller after one of the three signer checks passes
  for:
  - what
- id: setters
  source: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  file: contracts/MintTZRKT.sol
  lines:
  - 81
  - 104
  has: function setOgBillySignerAddress(address newSigner) public onlyOwner {
  says: three owner-only setters replace each stored signer key
  for:
  - action
  - evidence-2
  - justification
- id: settime
  source: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  file: contracts/MintTZRKT.sol
  lines:
  - 136
  - 140
  has: function setBillyMintTime(uint256 startTime, uint256 endTime) public onlyOwner {
  says: the owner can set a new mint window
  for:
  - what
- id: owner
  call: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  fn: owner()(address)
  is: '0x4ef6a665a2bd1fb7dd577fa3e98e6aedf3165a97'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  code: '0x4ef6a665a2bd1fb7dd577fa3e98e6aedf3165a97'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x4ef6a665a2bd1fb7dd577fa3e98e6aedf3165a97'
  min: 193
  says: the owner has sent at least 193 transactions, a live key
  for:
  - action
  - justification
  - what
- id: token
  storage: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  slot: 1
  is: '0x0000000000000000000000001113edefdd493d03bd7dbcd59189851491140b78'
  says: the token this contract mints
  for:
  - what
- id: tname
  call: '0x1113edefdd493d03bd7dbcd59189851491140b78'
  fn: name()(string)
  is: BOOOST TZRKT DEV
  says: the minted token's name
  for:
  - what
- id: minter
  call: '0x1113edefdd493d03bd7dbcd59189851491140b78'
  data: '0x40c10f1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  is: 0x
  says: the token accepts a mint call from this contract
  for:
  - what
- id: window
  storage: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  slot: 11
  is: '0x00000000000000000000000000000000000000000000000000000000649f0a10'
  says: the last mint window ended at 1688144400, 2023-06-30
  for:
  - what
- id: closed
  call: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  fn: checkBillyMintTime()(bool)
  is: false
  says: the last mint window is not open at the block
  for:
  - what
- id: window1
  storage: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000064958577'
  says: the first mint window ended at 1687520631, 2023-06-23
  for:
  - what
- id: window2
  storage: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  slot: 9
  is: '0x00000000000000000000000000000000000000000000000000000000649e614f'
  says: the second mint window ended at 1688101199, 2023-06-30
  for:
  - what
- id: closed1
  call: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  fn: checkOgBillyMintTime()(bool)
  is: false
  says: the first mint window is not open at the block
  for:
  - what
- id: closed2
  call: '0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5'
  fn: checkBillyPlusMintTime()(bool)
  is: false
  says: the second mint window is not open at the block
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
- who: r-6d9ae1b8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): MintTZRKT whitelist mints check an ECDSA signature against
    one of three stored signer keys (slots 3-5, all keyless); the owner (keyless, 193 txs) can replace each key
    and reopen the mint windows, which closed in June 2023. Dormant, not retired; holds nothing. The refuter agrees;
    no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "5c094ea323eb820d8fe2eaff150ff8b2555360d57a9654797b86f7e841a91d27"
related: []
---

## What happens

This contract mints the BOOOST TZRKT DEV token to callers holding a whitelist signature from one of three stored signer keys. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its mint windows ended in June 2023; the owner can reopen them.

## Evidence

- [_verifyAddressSigner](https://etherscan.io/address/0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5#code) compares a stored signer key with the address recovered from a signature.
- [setOgBillySignerAddress](https://etherscan.io/address/0x6d9ae1b8e09c58130fa7ebf386ee0cd6dd3f20f5#code) and two like it let the owner replace each signer key.

## Reviewer notes

### Mechanism

mintOgBilly, mintBillyPlus and mintBilly (lines 149-251) require the current time to fall inside that tier's window and a signature that _verifyAddressSigner (lines 311-318) accepts: it hashes the caller's address, applies the eth-signed-message prefix, recovers the signer with OpenZeppelin ECDSA and compares it with the stored key for that tier (_ogBillySignerAddress, _billyPlusSignerAddress, _billySignerAddress, slots 3 to 5). On success it calls mint on the stored token (slot 1, a token named BOOOST TZRKT DEV, symbol TZRKTDEV, total supply 0 at the block), which accepts this contract as minter (a mint call from it does not revert). The owner (an EOA with 193 transactions) can replace each signer key with setOgBillySignerAddress, setBillyPlusSignerAddress and setBillySignerAddress (lines 81-104) and move the windows with the three set...MintTime functions (lines 112-140). All three windows ended by 2023-06-30 (slot 11 = 1688144400) and none is open at the block. The three signer keys are EOAs today.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyAddressSigner only compares the recovered address (lines 311-318).
- Ruled out: a path closed for good: the windows are shut, but the live owner can reopen them with the set...MintTime functions, so the path is dormant.
- Ruled out: a user losing access by migrating: the recovered address is the signer key, and the user is only the caller, so a user with real code still mints with a valid whitelist signature.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls the precompile without a fixed gas amount, and no transaction of this address was found to replay.
- Ruled out: a direct path doing the same: this contract has no mint without a signature; the token's own owner path is outside this card.
- Ruled out: funds at stake: the address holds 0 ETH and no priced token at the block, so whose money it is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
