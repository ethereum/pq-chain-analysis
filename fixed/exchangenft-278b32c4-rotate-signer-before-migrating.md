---
id: exchangenft-278b32c4-rotate-signer-before-migrating
format: 2
title: ExchangeNFT owner must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code; the owner can transfer the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  name: ExchangeNFT
  code: verified
  code_url: https://etherscan.io/address/0x278b32c40a60805cc91cfe98d6a36a500799150b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to move ownership to a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/ExchangeNFT.sol
  line: 79
  has: require(messageHash.recover(signature) == owner(), "Invalid signature");
  says: the trade signature is recovered and required to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/libraries/ECDSA.sol
  line: 42
  has: return ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile directly
  for:
  - evidence-1
  - what
- id: recover-fn
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/libraries/ECDSA.sol
  lines:
  - 11
  - 44
  has: function recover(bytes32 hash, bytes memory signature)
  says: recover only checks the length and v, then calls ecrecover; no code-size branch
  for:
  - what
- id: signed-normal
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/ExchangeNFT.sol
  line: 111
  has: external verifySignature(nonce, _tradeAddress, _attributes, signature) {
  says: buyNFTNormal applies the verifySignature check
  for:
  - evidence-1
  - what
- id: signed-eth
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/ExchangeNFT.sol
  line: 174
  has: verifySignature(nonce, _tradeAddress, _attributes, signature)
  says: buyNFTETH applies the verifySignature check
  for:
  - evidence-1
  - what
- id: signed-offer
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/ExchangeNFT.sol
  line: 298
  has: external verifySignature(nonce, _tradeAddress, _attributes, signature) {
  says: acceptOfferNFT applies the verifySignature check
  for:
  - evidence-1
  - what
- id: rotate-guard
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is callable only by the current owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-write
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 71
  has: _transferOwnership(newOwner);
  says: transferOwnership writes the new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  fn: owner()(address)
  is: '0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52'
  says: the owner at the block is 0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52'
  is: 31
  says: the owner account has sent 31 transactions, so the key is live
  for:
  - notes
- id: no-1271
  bytecode: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: auction
  source: '0x278b32c40a60805cc91cfe98d6a36a500799150b'
  file: contracts/ExchangeNFT.sol
  line: 227
  has: whitelistAddress[msg.sender] == true,
  says: auctionNFT is gated by a whitelist and needs no signature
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
- who: r-278b32c4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ExchangeNFT checks trade signatures against its stored owner key, and the owner can replace the
    key by transferring ownership. The study filed the row LOW; a notice that breaks only when that key holder moves
    its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: no ERC-1271
    path, no fixed gas cap, and the owner is a live account with no code. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: each signed trade recovers with ECDSA and requires the owner, who can move ownership to a new key with transferOwnership."
  claims: "9438e4a310295cb44d1b6bc07801cd58857f19cb0e3c71a9fbfa49993baf5919"
related: []
---

## What happens

ExchangeNFT settles NFT trades in buyNFTNormal, buyNFTETH and acceptOfferNFT; each recovers an ECDSA signer and requires it to be the owner. If the owner's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership moves ownership to a new key.

## Evidence

- [Verified source](https://etherscan.io/address/0x278b32c40a60805cc91cfe98d6a36a500799150b#code) checks each signed trade with ECDSA and requires the signer to equal the contract owner.
- [Verified source](https://etherscan.io/address/0x278b32c40a60805cc91cfe98d6a36a500799150b#code) transferOwnership moves ownership to a new account; only the current owner can call it.
- [owner](https://etherscan.io/address/0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52) is an account with no code at the block, so it can still rotate.

## Reviewer notes

### Mechanism

verifySignature (contracts/ExchangeNFT.sol, lines 62-83) hashes msg.sender, the nonce, the trade addresses and the attributes, adds the Ethereum signed-message prefix and recovers the signer with ECDSA.recover (contracts/libraries/ECDSA.sol, lines 11-44), which calls ecrecover on line 42. Line 79 requires the recovered address to equal owner(), OpenZeppelin Ownable's _owner read by owner() (Ownable.sol, line 43). buyNFTNormal (line 111), buyNFTETH (line 174) and acceptOfferNFT (line 298) all apply the modifier. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so a signature from an owner account with real code recovers address(0) and the require reverts with "Invalid signature"; an EIP-7702 delegation still recovers. Ownable's transferOwnership (Ownable.sol, lines 69-72, onlyOwner) writes a new _owner, so the owner can move the role to a key without code before migrating. No ERC-1271 call exists: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code, and recover has no code-size branch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime bytecode, and ECDSA.recover has no code-size branch.
- Ruled out: a fixed gas amount on the way to ecrecover: ECDSA.recover calls ecrecover directly with no assembly call or gas cap, so nothing fails on activation day.
- Ruled out: the signature checked again after another party relied on it: the signature is checked in the same call that uses it, not later.
- Ruled out: the key unset or already a contract: owner() at block 26,438,999 is 0x89cd1b992d2a5ea9f5aeeb5de6fbc25f587efb52, an account with no code and nonce 31; owner is not address(0).
- Ruled out: a direct call doing the same: auctionNFT (ExchangeNFT.sol line 217) needs no signature but is restricted to whitelisted addresses and is a separate auction path, not the three signed trade functions.
- Ruled out: an implementation used only by proxies or a copy: this address is not a proxy, has no delegation, and is the only address in its code family.
- Ruled out: use: the study's tables hold no scan or use leads for this row, so no signature recovery is on record; the signed functions have no pause and the owner account is live.
- Ruled out: a rated issue beside this notice: no fixed gas amount and no replay on record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
