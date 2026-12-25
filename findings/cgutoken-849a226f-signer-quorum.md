---
id: cgutoken-849a226f-signer-quorum
format: 2
title: "CGU token mints on two validators' forgeable ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint CGU with nothing behind it; the owner can replace validators, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  name: "CguToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x849a226f327b89e3133d9930d927f9eb9346f8c9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd48e934fcb64d79712d2ef70e8795ebaf2492074"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose mint checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  file: "contracts/Validators.sol"
  line: 45
  has: "address extractedAddress = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each signature is recovered with ECDSA and looked up in the stored validator list"
  for:
  - evidence-1
  - what
- id: "count"
  source: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  file: "contracts/Validators.sol"
  line: 42
  has: "require(_signatures.length == bridgeValidators.length,"
  says: "there must be one signature per stored validator"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  file: "contracts/Validators.sol"
  line: 12
  has: "function addBridgeValidator(address _validator) external onlyOwner {"
  says: "the owner adds a validator key"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  source: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  file: "contracts/Validators.sol"
  line: 18
  has: "function removeBridgeValidator(address _validator) external onlyOwner {"
  says: "the owner removes a validator key"
  for:
  - evidence-2
- id: "owner"
  call: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  fn: "owner()(address)"
  is: "0xd48e934fcb64d79712d2ef70e8795ebaf2492074"
  says: "the owner that can add and remove validators"
  for:
  - evidence-2
  - justification
  - action
- id: "mint"
  source: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  file: "contracts/EthCguToken.sol"
  line: 25
  has: "require(checkSignatures(messageHash, _signatures), \"Incorrect signature(s)\");"
  says: "mint requires the validators' signatures over the mint message"
  for:
  - what
- id: "validators"
  call: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  fn: "getListBridgeValidators()(address[])"
  is: ["0x390c0a8060789b11e5f4f4800fabb4e91b68a071", "0xfec2c7058d023d1d2ba46f2085bcbaf784783b48"]
  says: "two validators are stored at the block"
  for:
  - what
- id: "supply"
  call: "0x849a226f327b89e3133d9930d927f9eb9346f8c9"
  fn: "totalSupply()(uint256)"
  is: "50000108600000"
  says: "500,001.086 CGU (8 decimals) have been minted"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures needs one ECDSA signature per stored validator (Validators.sol 42-45) before mint (EthCguToken.sol 25); two validators; the owner adds and removes them"
  claims: "51f7b9fda3e3569261bb774fa186f0d6da302876e27d31387a006104b79271cb"
related:
- cgutoken-849a226f-rotate-signer-before-migrating
---

## What happens

This Crypto Gaming United (CGU) token mints tokens for a transfer from another chain when both its validators sign with ECDSA. A quantum attacker who derives the two keys can mint CGU to itself, at the cost of everyone who holds it.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x849a226f327b89e3133d9930d927f9eb9346f8c9#code) recovers each signature with ECDSA and needs one from every listed validator.
- The [owner](https://etherscan.io/address/0xd48e934fcb64d79712d2ef70e8795ebaf2492074) can add and remove validators with addBridgeValidator and removeBridgeValidator.

## Reviewer notes

### Mechanism

mint (EthCguToken.sol lines 24-27) hashes the caller, source chain id, this chain id, lock id and amount, and requires checkSignatures before minting to the caller. checkSignatures (Validators.sol lines 41-53) requires exactly as many signatures as stored validators, recovers each with ECDSA over the eth_sign hash and requires each to match a distinct entry of bridgeValidators. A pending owner is set (0xe398c472f4a3578095045c7eaec9ca3c0deaeb55, an account without code) and can claim ownership. Both validators are accounts without code that have never sent a transaction. Rated MEDIUM (exposure rubric, step 3): the token can't be upgraded, so the fix is a new token that holders move to.

### Checks

- eth_getCode at block 26,700,000: 16,300 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd48e934fcb64d79712d2ef70e8795ebaf2492074
- Sourcify for 0x849a226f327b89e3133d9930d927f9eb9346f8c9: verified, name CguToken
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
