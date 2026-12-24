---
id: hzntoken-89e2db17-fixed-signer
format: 2
title: HZNToken's signed mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  name: HZNToken
  code: verified
  code_url: https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7684cf162df806cb31dc72ca337aba68ebfed69'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code; if it must take real code, deploy a new contract with a new
  signer first.
evidence_level: source
checks:
- id: signer-const
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  line: 44
  has: address constant SIGNER = 0x8983B079f9bD27F6Aec4bd637016b22b0E80D729;
  says: the mint signer is a compile-time constant in the contract's code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-in-code
  bytecode: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  has: 8983b079f9bd27f6aec4bd637016b22b0e80d729
  says: the signer address is embedded in the runtime code, not stored
  for:
  - notes
- id: recover
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  lines:
  - 207
  - 216
  has: address signer = messagehash.toEthSignedMessageHash().recover( _signature );
  says: signerIsValid recovers each mint signature with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  line: 214
  has: require(signer == SIGNER, "Signature not valid");
  says: the recovered address must equal the constant signer or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whitelist-mint
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  lines:
  - 67
  - 77
  has: signerIsValid(HASH_1, _signature)
  says: whitelistMint checks the signature against the signer
  for:
  - what
- id: waitlist-mint
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  lines:
  - 79
  - 89
  has: signerIsValid(HASH_2, _signature)
  says: waitListMint checks the signature against the signer
  for:
  - what
- id: ecrecover
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 155
  has: if (signer == address(0)) {
  says: no address from ecrecover is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the recover helper reverts when no signer address comes back
  for:
  - what
- id: no-1271
  bytecode: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 signature check selector
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-2
- id: signer-code
  code: '0x8983b079f9bd27f6aec4bd637016b22b0e80d729'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x8983b079f9bd27f6aec4bd637016b22b0e80d729'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - notes
- id: total-supply
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: totalSupply()(uint256)
  is: 111
  says: 111 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: MAX_SUPPLY()(uint256)
  is: 1000
  says: the collection cap is 1,000 tokens
  for:
  - evidence-3
  - what
- id: within-supply
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  lines:
  - 202
  - 205
  has: require(totalSupply() + _quantity <= MAX_SUPPLY, "Exceeded max supply");
  says: a mint must fit under the 1,000-token cap
  for:
  - what
- id: whitelist-time
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: whitelistBatchTime()(uint256)
  is: 1668183060
  says: the whitelist sale start time is 1668183060, in November 2022
  for:
  - evidence-3
  - what
- id: waitlist-time
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: waitlistBatchTime()(uint256)
  is: 1668193860
  says: the waitlist sale start time is 1668193860, in November 2022
  for:
  - evidence-3
  - what
- id: open-whitelist
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: whitelistMint(bytes)
  args:
  - '0xec699e2365f966f33485d8a3df30566cc848efa757ede5c8375e87c60944df2e57d37fcb99b7b5a1618ecb17949705c1eec8885da31515e45315c777866d7f471b'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: Signature not valid
  says: a valid signature from another key reaches the signer check, so the time gate passed
  for:
  - evidence-3
  - what
- id: open-waitlist
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: waitListMint(bytes)
  args:
  - '0xee7a00b013e39676a8c7f9cc831419df068495170b7808ff25d292e2e1ef82694a0659d9573a295c37ab18824cb9e5026ed4be3392d5c6c9ed5b786b2f2196a91c'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: Signature not valid
  says: waitListMint passes its time gate and rejects a different signer
  for:
  - evidence-3
  - what
- id: owner
  call: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  fn: owner()(address)
  is: '0xf7684cf162df806cb31dc72ca337aba68ebfed69'
  says: the owner at the block is 0xf7684cf162df806cb31dc72ca337aba68ebfed69
  for:
  - notes
- id: owner-nonce
  nonce: '0xf7684cf162df806cb31dc72ca337aba68ebfed69'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: set-time
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: undefined/HZN.sol
  lines:
  - 121
  - 127
  has: whitelistBatchTime = _whitelist;
  says: the owner can move both sale start times
  for:
  - notes
- id: who-sends
  source: '0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca'
  file: 'undefined/HZN.sol'
  line: 209
  has: 'abi.encodePacked(address(this), _hash, msg.sender)'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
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
- who: r-89e2db17, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HZNToken 0x89e2db17: moved from rotate-signer-before-migrating to fixed-signer (PQ-17, INFORMATIONAL,
    candidate, source). whitelistMint (HZN.sol lines 67-77) and waitListMint (lines 79-89) run signerIsValid (lines
    207-216), which recovers with ECDSA and requires signer == SIGNER, an address constant in code (line 44, embedded
    in the runtime code); no function replaces it. The signer 0x8983B079 has no code and nonce 0; 111 of 1,000 tokens
    are minted and both start times are past; no ERC-1271 path. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: both signed mints recover with ECDSA and require the constant SIGNER embedded in code; no function replaces it; the signer has no code; 111 of 1,000 tokens are minted and both start times are past; no ERC-1271 selectors; checks all re-ran green at block 26,438,999. Correctly moved to fixed-signer (PQ-17)."
  claims: "ac86eaff1690852e6017c5eb90971fb59da85fb95d69524a4c186569ac1764f2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "c0ff93e7f46999585d66b92c8c71f49b1fcca2c3f238b5d2e837583bf116dce2"
related: []
---

## What happens

Both signed mints accept an ECDSA signature that must recover to one fixed signer address; no function changes it. Minting is open: 111 of 1,000 tokens are minted and both start times are past. If the signer's account takes real code, both signed mints revert. Minters can't make the key vouch.

## Evidence

- [Verified source](https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code) recovers each mint signature with ECDSA and requires the signer address fixed in its code.
- [The signer](https://etherscan.io/address/0x8983B079f9bD27F6Aec4bd637016b22b0E80D729) is an account without code; no function changes it, and the code never asks a contract to validate the signature.
- [111 of 1,000 tokens](https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code) are minted and both sale start times are past, so the signed mints are open.

## Reviewer notes

### Mechanism

whitelistMint (HZN.sol lines 67-77) and waitListMint (lines 79-89) both run the signerIsValid modifier (lines 207-216). It hashes abi.encodePacked(address(this), HASH_1 or HASH_2, msg.sender), applies the eth_sign prefix with toEthSignedMessageHash() and recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol line 152). Line 214 requires signer == SIGNER, the compile-time constant 0x8983B079f9bD27F6Aec4bd637016b22b0E80D729 (HZN.sol line 44). SIGNER is constant and no function writes it; the contract is not a proxy and has no delegatecall, so only a new deployment changes it. Neither ERC-1271 selector is in the runtime code and signerIsValid has no code-length branch, so a signer contract is never asked. Under EIP-8151 ecrecover returns no address when the recovered account has real code; ECDSA.tryRecover turns that into InvalidSignature (ECDSA.sol lines 151-155) and recover reverts (line 27), so both signed mints fail for every caller. An EIP-7702 delegation still recovers. At the block totalSupply is 111 of MAX_SUPPLY 1,000 (withinSupply, lines 202-205), both start times are in 2022, and a call with a valid signature from another key reaches the signer check and reverts 'Signature not valid', so both paths are open. Minters can't make the key vouch and the contract never calls it: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 1626ba7e nor 20c13b0b is in the runtime code, and signerIsValid has no code-length branch.
- Ruled out: a setter for the signer (the old row's rotation premise): SIGNER is a compile-time constant at line 44, no function writes it, and the contract is not a proxy and has no delegatecall.
- Ruled out: the signer already being a contract: the signer account has no code at the block and has never sent a transaction (nonce 0).
- Ruled out: a path closed for good: totalSupply is 111 of 1,000, both sale start times (2022) are past, and a call with a valid signature from another key reverts 'Signature not valid' at the signer check, not at a time or supply gate.
- Ruled out: a break with nobody migrating: the recovery is the OpenZeppelin ECDSA library with all gas forwarded and no fixed gas amount; no replay is on record for this code.
- Ruled out: the owner's role: owner is 0xf7684cf162df806cb31dc72ca337aba68ebfed69, an account that has sent transactions; the owner can set sale times, price and metadata and mint, but no function changes SIGNER.
- Ruled out: other copies of this code: the row's copies field is 1 and the dossier lists no copies; this address is the deployed token contract itself with 111 tokens minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
