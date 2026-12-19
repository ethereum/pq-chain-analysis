---
id: nftcollection-09367fc0-rotate-signer-before-migrating
format: 2
title: Dormant NFT allowlist sale refuses its signer once that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  name: NFTCollection
  code: verified
  code_url: https://etherscan.io/address/0xc7c78e847d550c9087d7ff43600d9d30043aa33a#code
  proxy_of: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  copies: 13
  family: 6ca77f076fcf94f5d2ac222f6b31edd6
  upgradeable: 'no'
  admin: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setWhitelistSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  line: 697
  has: address signer = ethSignedMessageHash.recover(signature);
  says: the allowlist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  line: 699
  has: if (signer != whitelistSigner) {
  says: the recovered address must equal the one stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  lines:
  - 927
  - 934
  has: if (currentPhase.isWhitelist) {
  says: purchaseWithSignature checks the signature only in a purchase phase marked whitelist
  for:
  - what
- id: zero-revert
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is flagged InvalidSignature
  for:
  - what
- id: zero-throw
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: and recover then reverts with ECDSAInvalidSignature
  for:
  - what
- id: setter
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  lines:
  - 601
  - 608
  has: function setWhitelistSigner(
  says: the owner can replace the stored signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: update-phase
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  lines:
  - 648
  - 657
  has: phases[phaseId] = newPhase;
  says: the owner can rewrite any existing phase, including its window and whitelist flag
  for:
  - evidence-2
  - what
- id: signer
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: whitelistSigner()(address)
  is: '0xe26ce53a1dba68a3effcf3f03122ad3621348b06'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xe26ce53a1dba68a3effcf3f03122ad3621348b06'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: owner()(address)
  is: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  min: 59
  says: the owner has sent at least 59 transactions
  for:
  - evidence-2
- id: rotate-ok
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  data: '0xcf494e130000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: 0x
  says: setWhitelistSigner from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: reopen-ok
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  data: '0x82930cac0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000068e207bc0000000000000000000000000000000000000000000000000000000068e208340000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000957686974656c6973740000000000000000000000000000000000000000000000'
  from: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: 0x
  says: updatePhase from the owner, turning phase 3 into an open-ended whitelist purchase phase, succeeds at the
    block
  for:
  - evidence-2
  - what
- id: phase-now
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: getCurrentPhaseStatus()(int256,uint256,uint256)
  is:
  - '3'
  - '0'
  - '0'
  says: phase 3 is current at the block
  for:
  - what
- id: phase3
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: phases(uint256)(string,uint256,uint256,bool,bool,bool,bool,uint256,uint256,uint256)
  args:
  - '3'
  is:
  - Claim NFT
  - '1759644000'
  - '64873547666'
  - 'true'
  - 'false'
  - 'false'
  - 'true'
  - '0'
  - '0'
  - '0'
  says: phase 3 is a claim phase with no end time, not a purchase or whitelist phase
  for:
  - what
- id: last-phase
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: phases(uint256)(string,uint256,uint256,bool,bool,bool,bool,uint256,uint256,uint256)
  args:
  - '4'
  reverts: true
  says: there is no phase after phase 3
  for:
  - what
- id: phase-pick
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  lines:
  - 714
  - 721
  has: for (uint256 i = phases.length; i > 0; i--) {
  says: the current phase is the last started one still in its window, so an open-ended last phase stays current
  for:
  - what
- id: phase1
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: phases(uint256)(string,uint256,uint256,bool,bool,bool,bool,uint256,uint256,uint256)
  args:
  - '1'
  is:
  - Whitelist
  - '1759643580'
  - '1759643700'
  - 'false'
  - 'true'
  - 'true'
  - 'false'
  - '10'
  - '10'
  - '0'
  says: phase 1 was the whitelist purchase phase
  for:
  - what
- id: wl-before
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: getCurrentPhaseStatus()(int256,uint256,uint256)
  at: 23509611
  is:
  - '1'
  - '10'
  - '10'
  says: at block 23,509,611 the whitelist phase was current
  for:
  - what
- id: wl-after
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: getCurrentPhaseStatus()(int256,uint256,uint256)
  at: 23509612
  is:
  - '2'
  - '10'
  - '10'
  says: at block 23,509,612 the public phase had replaced it
  for:
  - what
- id: name
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: name()(string)
  is: Test transfer
  says: the collection's name
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  is: '0'
  says: the collection holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  is: '0'
  says: the collection holds no USDT, its payment token
  for:
  - notes
- id: pay-token
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: usdtToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: purchases are paid in USDT
  for:
  - notes
- id: own-nfts
  call: '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09367fc0b713558d900124e1bbc2e76c7b8d495e'
  is: '0'
  says: the collection holds none of its own NFTs unclaimed
  for:
  - notes
- id: pay-out
  source: '0xc7c78e847d550c9087d7ff43600d9d30043aa33a'
  file: contracts/NFTCollection.sol
  line: 1016
  has: usdtToken.safeTransferFrom(msg.sender, revenueWallet, totalCost);
  says: a USDT payment goes straight from the buyer to the revenue wallet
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
- who: r-09367fc0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTCollection clone 0x0936 (''Test transfer'', 5th clone of factory 0x1d47): allowlist purchases
    need an ECDSA approval from the one stored whitelistSigner 0xe26c (no code); no owner mint and the signer has
    no direct call (PQ-17). Dormant: the allowlist phase ended at block 23,509,612 and phase 3 is a claim phase;
    the owner (EOA, 59 txs) can reopen it with updatePhase (the refuter noted it takes two calls, since phase 2''s
    max must be rewritten too) and setWhitelistSigner. Two NFTs exist; not replaced by a later clone. whose empty.
    LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only whitelist approvals, a dormant sale the owner can reopen, and successful signer rotation; no duplicate finding exists."
  claims: "bfdc58490303224a60b153423549df4b8fdf04ea5c6895c3d72f4d5b433cdc54"
related: []
---

## What happens

This NFT collection's allowlist sale needs an approval its one stored signer made in ECDSA. It is dormant: the allowlist ended at block 23,509,612 and an endless claim phase runs; the owner can reopen it. If the signer's account takes real code, its approvals fail; an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0xc7c78e847d550c9087d7ff43600d9d30043aa33a#code) recovers the approval with ECDSA and refuses any address but the stored whitelistSigner.
- The [owner](https://etherscan.io/address/0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf), an account without code, can replace the signer and rewrite the sale phases.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of NFTCollection, initialized as the collection 'Test transfer'. purchaseWithSignature calls _getUserStatusInCurrentPhaseWithSignature; in a purchase phase marked isWhitelist it calls _verifyWhitelistSignature, which hashes the collection, external id, buyer, cap and nonce, applies the EIP-191 prefix, recovers the signer with OpenZeppelin 5.1 ECDSA.recover and reverts with NFTCollection_InvalidSignature unless it equals whitelistSigner. Under EIP-8151 a signer with real code recovers as zero, and ECDSA.recover reverts with ECDSAInvalidSignature. The phase is picked by scanning phases from the last; phase 3 is a claim phase with no end time and is the last one, so it stays current and no purchase can run. The owner, an account without code, can call updatePhase to turn a phase back into a whitelist sale and setWhitelistSigner to install another key; both succeed in a call from the owner at the block. USDT payments go straight from buyer to revenue wallet.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyWhitelistSignature calls ECDSA.recover only (line 697).
- Ruled out: a closed path: phase 3 holds the sale shut, but the owner's updatePhase reopens a whitelist phase in a call at the block.
- Ruled out: a direct path for the signer: the signer has no function that mints for a buyer; the owner could instead open a public phase where purchase() needs no approval, which drops the allowlist.
- Ruled out: implementation code: this address is an initialized clone with its own owner and phases; its target 0xc7c78e847d550c9087d7ff43600d9d30043aa33a is the template.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: held value: ETH, USDT and the collection's own NFTs read zero at the block; other tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
