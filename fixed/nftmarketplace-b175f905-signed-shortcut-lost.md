---
id: nftmarketplace-b175f905-signed-shortcut-lost
format: 2
title: NFTMarketplace meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb175f9058f70a8cb887126d6c598b5356047feb8'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xf577959c9071751599b4596c299168d576a55428#code
  proxy_of: '0xf577959c9071751599b4596c299168d576a55428'
  copies: 2
  family: 8869225ac7f835ba6bf6ca3d6c853e89
  upgradeable: 'yes'
  admin: '0xebc7fdf3d57cf46a9e524c424ac7393c093d3815'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to call the marketplace directly instead of through the relay before moving the signing account
  to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xb175f9058f70a8cb887126d6c598b5356047feb8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f577959c9071751599b4596c299168d576a55428'
  says: the EIP-1967 implementation slot names the NFTMarketplace implementation
  for:
  - notes
- id: impl-code
  code: '0xf577959c9071751599b4596c299168d576a55428'
  is: contract
  bytes: 14101
  says: the implementation holds 14,101 bytes of code at the block
  for:
  - notes
- id: relay-fn
  selector: '0xf577959c9071751599b4596c299168d576a55428'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the implementation code has the meta-transaction relay function
  for:
  - what
- id: relay-verify
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  line: 1588
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the signature of the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  line: 1629
  has: ecrecover(
  says: verify recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: relay-compare
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  lines:
  - 1635
  - 1636
  has: return signer == user;
  says: the recovered signer must equal the user named in the call
  for:
  - evidence-1
  - what
- id: relay-runs
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  line: 1594
  has: address(this).call(abi.encodePacked(functionSignature, userAddress));
  says: the relay runs the call on this contract with the user appended as sender
  for:
  - what
- id: msg-sender
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  lines:
  - 1639
  - 1652
  has: sender = msg.sender;
  says: a direct call gets the caller as its sender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-fn
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  line: 3524
  has: function unlistNftByListingCreator(uint256 _nftListingId)
  says: unlistNftByListingCreator is an external marketplace function
  for:
  - action
  - evidence-2
  - what
- id: direct-uses-sender
  source: '0xf577959c9071751599b4596c299168d576a55428'
  file: NFTMarketplace.sol
  line: 3528
  has: address _sender = msgSender();
  says: the delist function acts for the address msgSender() returns
  for:
  - action
  - evidence-2
  - what
- id: listings
  call: '0xb175f9058f70a8cb887126d6c598b5356047feb8'
  fn: getCurrentNftListingCount()(uint256)
  is: 5
  says: the marketplace has 5 active listings at the block
  for:
  - evidence-3
- id: owner
  call: '0xb175f9058f70a8cb887126d6c598b5356047feb8'
  fn: owner()(address)
  is: '0x33d73cc0e060939476a10e47b86a4568c7dcf261'
  says: 'the proxy is initialized: owner() returns a non-zero address'
  for:
  - evidence-3
- id: paused
  call: '0xb175f9058f70a8cb887126d6c598b5356047feb8'
  fn: isPaused()(bool)
  is: false
  says: the marketplace is not paused at the block
  for:
  - notes
- id: impl-owner
  call: '0xf577959c9071751599b4596c299168d576a55428'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation itself is not initialized: its owner is zero'
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb175f9058f70a8cb887126d6c598b5356047feb8'
  is: 0
  says: the proxy holds 0 ETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xf577959c9071751599b4596c299168d576a55428'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf577959c9071751599b4596c299168d576a55428'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b175f905, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTMarketplace proxy 0xb175f905 (implementation 0xf577959c..., verified; initialized, owner set,
    5 active listings): executeMetaTransaction recovers the signer with ecrecover and requires it to equal the user
    named in the call, while direct functions such as unlistNftByListingCreator take msg.sender with no signature;
    under EIP-8151 the relayed path stops for users whose accounts take real code (an EIP-7702 delegation keeps
    working) and the direct call stays open. Migration notice, PQ-19, INFORMATIONAL: nothing is locked, the proxy
    holds $0. No ERC-1271 selector is in the implementation; the signature is checked and spent in the same call
    and ecrecover has no fixed gas. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The marketplace's meta-transaction relay recovers the signer with ecrecover and requires it to equal the named user, while direct calls use msg.sender; the proxy is initialized with 5 listings."
  claims: "5ac832f33d68efa7d32690ee758ee37ab484d0cc9fe1aaa8ee3344a1b8c427c0"
related: []
---

## What happens

NFTMarketplace lets a user act by an ECDSA-signed meta-transaction, or by a direct call. The relay recovers the signer and requires it to equal the user named in the call. A user whose account takes real code loses the relay; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0xf577959c9071751599b4596c299168d576a55428#code) recovers the signer with ecrecover and requires it to equal the user named in the call.
- [unlistNftByListingCreator](https://etherscan.io/address/0xf577959c9071751599b4596c299168d576a55428#code) is a direct call by the listing creator and takes no signature.
- The [proxy](https://etherscan.io/address/0xb175f9058f70a8cb887126d6c598b5356047feb8#code) is initialized and has 5 active listings at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 AdminUpgradeabilityProxy whose implementation slot names NFTMarketplace at 0xf577959c9071751599b4596c299168d576a55428; the proxy is initialized (owner 0x33d73cc0e060939476a10e47b86a4568c7dcf261) and has 5 active listings. executeMetaTransaction (NFTMarketplace.sol lines 1569-1599, from EIP712MetaTransactionUpgradeable) requires verify(userAddress, metaTx, sigR, sigS, sigV) (line 1588). verify recovers the EIP-712 digest with ecrecover (line 1629), rejects address(0) (line 1635) and returns signer == user (line 1636); executeMetaTransaction then runs the call on this contract with the user appended (line 1594) and increments the user nonce (line 1591). msgSender() (lines 1639-1654) returns the appended address only when msg.sender == address(this), otherwise msg.sender, so the marketplace functions that read it (for example unlistNftByListingCreator, lines 3524-3537) remain callable directly by the user. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so verify reverts and the relay stops working for that user while the direct call stays open. The implementation has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for users with code: neither isValidSignature selector is in the implementation code (checks no-1271, no-1271-legacy), and verify compares the recovered address with the user argument.
- Ruled out: A fixed gas amount on the recovery: ecrecover is the Solidity built-in, which forwards the remaining gas; no literal gas amount is set on the call.
- Ruled out: A signature another party holds and the contract checks later: executeMetaTransaction verifies the signature and spends it in the same call, incrementing the user's nonce (line 1591); it is not checked again later.
- Ruled out: A failure with nobody migrating: no fixed gas amount is set and the dossier holds no replay, so nothing changes on activation day.
- Ruled out: A closed, paused or unused path: the proxy is initialized (owner is non-zero), isPaused() is false and 5 active listings are open at the block (checks owner, paused, listings).
- Ruled out: The implementation instead of the proxy: the implementation at 0xf577959c9071751599b4596c299168d576a55428 has no owner (not initialized); this row's address is the proxy users call, and it is in use.
- Ruled out: A copy in use instead of this address: this proxy itself is in use; the header counts 2 addresses running this code.
- Ruled out: Holdings: the proxy holds 0 ETH at the block (check eth-zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
