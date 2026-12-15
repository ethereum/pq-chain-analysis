---
id: utlty-37f34b89-rotate-signer-before-migrating
format: 2
title: UTLTY whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  name: UTLTY
  code: verified
  code_url: https://etherscan.io/address/0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setSignerPublicKey before moving the signer's account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  file: contracts/UTLTY.sol
  line: 60
  has: _recoverAddress(msg.sender, signature) == _signerPublicKey
  says: whitelistMint requires the recovered address to equal the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  file: contracts/UTLTY.sol
  line: 196
  has: return ECDSA.recover(_hash(account), signature);
  says: the signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  file: contracts/UTLTY.sol
  lines:
  - 130
  - 132
  has: function setSignerPublicKey(address signerPublicKey_) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  min: 3667
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: signer
  storage: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  slot: 19
  is: '0x00000000000000000000000046edcffb745759a1c122516fb427019bf03aaa50'
  says: the stored signer key at the block
  for:
  - what
- id: signer-7702
  code: '0x46edcffb745759a1c122516fb427019bf03aaa50'
  is: delegation
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: wl-open
  call: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  fn: isWhitelistSalesActive()(bool)
  is: true
  says: the whitelist sale is active at the block
  for:
  - what
- id: pub-open
  call: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  fn: isPublicSalesActive()(bool)
  is: true
  says: the public mint without a signature is active at the block
  for:
  - what
- id: supply
  call: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  fn: totalSupply()(uint256)
  is: 21
  says: 21 tokens minted at the block
  for:
  - what
- id: wl-cap
  call: '0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac'
  fn: maxWhitelistSupply()(uint256)
  is: 2500
  says: the whitelist cap is 2500, far above the supply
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
- who: r-37f34b89, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UTLTY: whitelistMint checks an ECDSA signature against one stored signer key (slot 19), with
    no ERC-1271 path; the owner, a live account without code, can replace it with setSignerPublicKey. A migration
    notice: LOW re-rated INFORMATIONAL, impact liveness. The signer holds an EIP-7702 delegation, which still recovers,
    so nothing breaks unless it takes real code. Both the whitelist sale and the unsigned public mint are open at
    the block. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: whitelistMint compares ECDSA.recover to stored _signerPublicKey (UTLTY.sol:60,196); onlyOwner setSignerPublicKey (:130) rotates it; sale open (21<2500); no ERC-1271 or other path."
  claims: "19207fb7c3b4858f77965c42b353e5c1b89d80df9fb7575e1e4ff24b5b7af844"
related: []
---

## What happens

The UTLTY NFT lets whitelisted buyers mint with a signature from one stored signer key, recovered with ECDSA. The whitelist sale is open. If the signer's account takes real code, whitelist mints fail; its EIP-7702 delegation today keeps working. The public mint needs no signature.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac#code) requires the address recovered from the signature to equal the stored signer key.
- [setSignerPublicKey](https://etherscan.io/address/0x37f34b89dcb8f2c295edbd6b63250ee4afde1dac#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

whitelistMint (UTLTY.sol lines 51-78) requires _recoverAddress(msg.sender, signature) == _signerPublicKey (line 60). _recoverAddress (line 196) calls OpenZeppelin ECDSA.recover on an EIP-712 hash of the buyer's address; there is no ERC-1271 branch. _signerPublicKey sits in storage slot 19 and holds 0x46edcffb745759a1c122516fb427019bf03aaa50 at the block; that account holds an EIP-7702 delegation (still recovered under EIP-8151) and has nonce 31. setSignerPublicKey (line 130) is onlyOwner; the owner is the EOA 0x99834733c91aae2f5bb0725105c9e843cb297a27 with nonce 3667. At the block the whitelist and public sales are both active, totalSupply is 21, maxWhitelistSupply 2500 and maxSupply 500, so the signed path is open. mint() (lines 32-49) is a public path without a signature, with its own per-account limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverAddress uses ECDSA.recover only (line 196).
- Ruled out: a closed path: isWhitelistSalesActive() is true and totalSupply 21 is below maxWhitelistSupply 2500 at the block.
- Ruled out: an unset or code-holding key: slot 19 holds 0x46ed...aa50, which holds an EIP-7702 delegation, not real code.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover with all gas forwarded.
- Ruled out: a proxy: the address has no DELEGATECALL and no implementation slots; it runs its own verified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
