---
id: cgutoken-849a226f-rotate-signer-before-migrating
format: 2
title: CGU token stops minting bridged tokens if a validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  name: CguToken
  code: verified
  code_url: https://etherscan.io/address/0x849a226f327b89e3133d9930d927f9eb9346f8c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd48e934fcb64d79712d2ef70e8795ebaf2492074'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a validator's new key with addBridgeValidator and remove the old one before that validator's account
  moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  file: contracts/EthCguToken.sol
  line: 25
  has: require(checkSignatures(messageHash, _signatures), "Incorrect signature(s)");
  says: mint requires the validators' signatures over the mint message
  for:
  - what
- id: ecdsa
  source: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  file: contracts/Validators.sol
  line: 45
  has: address extractedAddress = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each signature is recovered with ECDSA and looked up in the stored validator list
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  file: contracts/Validators.sol
  line: 42
  has: require(_signatures.length == bridgeValidators.length,
  says: there must be one signature per stored validator
  for:
  - evidence-1
  - what
- id: add
  source: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  file: contracts/Validators.sol
  line: 12
  has: function addBridgeValidator(address _validator) external onlyOwner {
  says: the owner adds a validator key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  file: contracts/Validators.sol
  line: 18
  has: function removeBridgeValidator(address _validator) external onlyOwner {
  says: the owner removes a validator key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validators
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: getListBridgeValidators()(address[])
  is:
  - '0x390c0a8060789b11e5f4f4800fabb4e91b68a071'
  - '0xfec2c7058d023d1d2ba46f2085bcbaf784783b48'
  says: two validators are stored at the block
  for:
  - what
- id: owner
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: owner()(address)
  is: '0xd48e934fcb64d79712d2ef70e8795ebaf2492074'
  says: the owner that can add and remove validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xd48e934fcb64d79712d2ef70e8795ebaf2492074'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xd48e934fcb64d79712d2ef70e8795ebaf2492074'
  is: 104
  says: the owner has sent 104 transactions
  for:
  - notes
- id: name
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: name()(string)
  is: Crypto Gaming United
  says: the token's name
  for:
  - what
- id: symbol
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: symbol()(string)
  is: CGU
  says: the token's symbol
  for:
  - what
- id: pending
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: pendingOwner()(address)
  is: '0xe398c472f4a3578095045c7eaec9ca3c0deaeb55'
  says: a pending owner is set and can claim ownership
  for:
  - notes
- id: v1code
  code: '0x390c0a8060789b11e5f4f4800fabb4e91b68a071'
  is: empty
  says: the first validator has no code
  for:
  - notes
- id: v2code
  code: '0xfec2c7058d023d1d2ba46f2085bcbaf784783b48'
  is: empty
  says: the second validator has no code
  for:
  - notes
- id: v1nonce
  nonce: '0x390c0a8060789b11e5f4f4800fabb4e91b68a071'
  is: 0
  says: the first validator has sent no transaction
  for:
  - notes
- id: v2nonce
  nonce: '0xfec2c7058d023d1d2ba46f2085bcbaf784783b48'
  is: 0
  says: the second validator has sent no transaction
  for:
  - notes
- id: supply
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: totalSupply()(uint256)
  is: '50000108600000'
  says: 500,001.086 CGU (8 decimals) have been minted
  for:
  - notes
- id: decimals
  call: '0x849a226f327b89e3133d9930d927f9eb9346f8c9'
  fn: decimals()(uint8)
  is: 8
  says: the token has 8 decimals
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
- who: r-849a226f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CGU token bridge mint: mint needs one ECDSA signature from each of its two stored validators
    (no code, no transactions); a validator with real code makes mint revert. Nothing breaks unless a validator
    key holder moves to code: migration notice, LOW to INFORMATIONAL, PQ-17. Action: the owner (live, 104 transactions)
    swaps the key with addBridgeValidator and removeBridgeValidator; a pending owner is set. Refuter agrees; no
    corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "74b29bb7b4c10a0ce08fafdd6145964773a7319176815ba87244c88ef85dd6f3"
related: []
---

## What happens

This Crypto Gaming United (CGU) token mints bridged tokens only when each of its two stored validators signs with ECDSA. If a validator's account moves to real code, minting stops until the owner replaces that key; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x849a226f327b89e3133d9930d927f9eb9346f8c9#code) recovers each signature with ECDSA and needs one from every listed validator.
- The [owner](https://etherscan.io/address/0xd48e934fcb64d79712d2ef70e8795ebaf2492074) can add and remove validators with addBridgeValidator and removeBridgeValidator.

## Reviewer notes

### Mechanism

mint (EthCguToken.sol lines 24-27) hashes the caller, source chain id, this chain id, lock id and amount, and requires checkSignatures before minting to the caller. checkSignatures (Validators.sol lines 41-53) requires exactly as many signatures as stored validators, recovers each with ECDSA over the eth_sign hash and requires each to match a distinct entry of bridgeValidators. Under EIP-8151 a validator whose account has real code recovers to nothing, ECDSA.recover reverts on the zero address, and mint fails for everyone. addBridgeValidator and removeBridgeValidator (lines 12 and 18) are onlyOwner; the owner at the block is an account without code that has sent 104 transactions. A pending owner is set (0xe398c472f4a3578095045c7eaec9ca3c0deaeb55, an account without code) and can claim ownership. Both validators are accounts without code that have never sent a transaction. The contract holds no ETH or priced tokens; the token supply at the block is 500,001.086 CGU, all of it minted through this path since the constructor mints nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for validators with code: checkSignatures has none (Validators.sol lines 41-53).
- Ruled out: a fixed gas amount: recovery uses the Solidity ecrecover builtin, which forwards the needed gas (ECDSA.sol line 79).
- Ruled out: a rechecked signature: the validators' signature is checked in the same call that mints, after the user's lock on the other chain, so no party acts on it before the check.
- Ruled out: a direct path to mint without signatures: _mint is called only from mint (EthCguToken.sol line 27).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
