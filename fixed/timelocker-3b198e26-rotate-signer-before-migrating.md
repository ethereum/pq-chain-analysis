---
id: timelocker-3b198e26-rotate-signer-before-migrating
format: 2
title: Bridge unlocks stop if a validator moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves to real code; the owner can replace that validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  name: TimeLocker
  code: verified
  code_url: https://etherscan.io/address/0x3b198e26e473b8fab2085b37978e36c9de5d7f68#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaded97ecb7457a7d01cab18ce28771f038860b55'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator with removeBridgeValidator and addBridgeValidator before that validator's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/Validators.sol
  lines:
  - 45
  - 46
  has: address extractedAddress = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each signature is recovered with ECDSA and looked up in the validator list
  for:
  - evidence-1
  - justification
  - what
- id: all
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/Validators.sol
  line: 42
  has: require(_signatures.length == bridgeValidators.length
  says: there must be one signature per listed validator, each from a distinct validator
  for:
  - evidence-1
  - what
- id: unlock
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/ETHTimeLocker.sol
  lines:
  - 49
  - 54
  has: require(checkSignatures(messageHash, _signatures), "Incorrect signature(s)");
  says: unlock pays TIME to the caller only after checkSignatures accepts
  for:
  - what
- id: lock
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/ETHTimeLocker.sol
  line: 44
  has: erc20Time.safeTransferFrom(_msgSender(), address(this), _amount);
  says: lock pulls the user's TIME into the contract
  for:
  - what
  - whose
- id: add
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/Validators.sol
  line: 12
  has: function addBridgeValidator(address _validator) external onlyOwner {
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/Validators.sol
  line: 18
  has: function removeBridgeValidator(address _validator) external onlyOwner {
  says: the owner can remove a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  file: contracts/access/Ownable.sol
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits the stored owner
  for:
  - evidence-2
- id: owner
  call: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  fn: owner()(address)
  is: '0xaded97ecb7457a7d01cab18ce28771f038860b55'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xaded97ecb7457a7d01cab18ce28771f038860b55'
  is: contract
  says: the owner is a contract
  for:
  - evidence-2
- id: threshold
  call: '0xaded97ecb7457a7d01cab18ce28771f038860b55'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - evidence-2
- id: owners
  call: '0xaded97ecb7457a7d01cab18ce28771f038860b55'
  fn: getOwners()(address[])
  is:
  - '0x6e03a5121ee73160e4faa03192d458de303cb29a'
  - '0xe398c472f4a3578095045c7eaec9ca3c0deaeb55'
  - '0x6189ade023a502ea5d419d986408ab9b50f55008'
  says: the owner Safe has three owners
  for:
  - notes
- id: validators
  call: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  fn: getListBridgeValidators()(address[])
  is:
  - '0x390c0a8060789b11e5f4f4800fabb4e91b68a071'
  - '0xfec2c7058d023d1d2ba46f2085bcbaf784783b48'
  says: two validators are listed at the block
  for:
  - what
- id: v1
  code: '0x390c0a8060789b11e5f4f4800fabb4e91b68a071'
  is: empty
  says: the first validator has no code
  for:
  - notes
- id: v2
  code: '0xfec2c7058d023d1d2ba46f2085bcbaf784783b48'
  is: empty
  says: the second validator has no code
  for:
  - notes
- id: token
  call: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  fn: erc20Time()(address)
  is: '0x485d17a6f1b8780392d53d64751824253011a260'
  says: the token the bridge locks
  for:
  - what
- id: tokensym
  call: '0x485d17a6f1b8780392d53d64751824253011a260'
  fn: symbol()(string)
  is: TIME
  says: the token's symbol is TIME
  for:
  - what
- id: balance
  call: '0x485d17a6f1b8780392d53d64751824253011a260'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  is: 2808773151
  says: the bridge holds 28.08773151 TIME (8 decimals)
  for:
  - what
  - whose
- id: locks
  call: '0x3b198e26e473b8fab2085b37978e36c9de5d7f68'
  fn: lastLockId()(uint256)
  is: 1473
  says: 1,473 locks have been made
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
- who: r-3b198e26, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: TimeLocker unlocks need both validators'' ECDSA signatures; owner Safe (2 of 3)
    can swap a validator. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ba7089d752e3895c868d6cddf838cff39c371b9f60f32e704142599708e6a60e"
related: []
---

## What happens

This bridge holds TIME tokens that users lock and pays them out on unlock when every listed validator signs with ECDSA. If one of its two validators moves its account to real code, unlocks stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x3b198e26e473b8fab2085b37978e36c9de5d7f68#code) recovers each signature with ECDSA and needs one from every listed validator.
- The [owner](https://etherscan.io/address/0xaded97ecb7457a7d01cab18ce28771f038860b55), a 2-of-3 multisig, can add and remove validators.

## Reviewer notes

### Mechanism

unlock (ETHTimeLocker.sol, lines 49-56) requires that the burn id is unused, hashes the caller, source chain, chain id, burn id and amount, and calls checkSignatures (Validators.sol, lines 40-54). checkSignatures requires as many signatures as listed validators, recovers each with ECDSA over the eth-signed hash and requires each recovered address to be a distinct listed validator. On success unlock marks the burn id and transfers TIME to the caller. addBridgeValidator and removeBridgeValidator (onlyOwner) edit the list. No pause flag or deadline guards the path. At the block the list holds two validators (both with no code and nonce 0), the allowed chain ids are 56 and 137, lastLockId is 1473, and the owner is a Safe 1.3.0 with threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: checkSignatures has none (Validators.sol, lines 40-54).
- Ruled out: a fixed gas amount: recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: a key already with code or unset: both validators have no code at the block (nonce 0, presumed live).
- Ruled out: an owner that cannot act: the owner is a live Safe 1.3.0 contract with threshold 2 and three owners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
