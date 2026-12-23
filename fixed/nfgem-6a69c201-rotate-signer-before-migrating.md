---
id: nfgem-6a69c201-rotate-signer-before-migrating
format: 2
title: NFGem presale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  name: NFGem
  code: verified
  code_url: https://etherscan.io/address/0x6a69c201c5d531205e70db7bf69762aa8f8268e1#code
  copies: 6
  family: a012a09afa22fceb3491a032e953eb91
  upgradeable: 'no'
  admin: '0xd816f4416d58b31ff4398c57bb274063930c5c2f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  line: 570
  has: _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifySignerAddress recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  line: 569
  has: presaleSignerAddress ==
  says: the recovered address must equal the stored presale signer
  for:
  - evidence-1
  - what
- id: require-sig
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  lines:
  - 620
  - 623
  has: verifySignerAddress(_messageHash, _signature),
  says: presaleMint reverts unless the signature matches the presale signer
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  slot: 9
  is: '0x0000000000000000000000002aa9a8709fef6d954304f71da01278039d9f17ea'
  says: presaleSignerAddress, slot 9 in the declared layout, is 0x2aa9a8709fef6d954304f71da01278039d9f17ea at the
    block
  for:
  - what
- id: signer-code
  code: '0x2aa9a8709fef6d954304f71da01278039d9f17ea'
  is: empty
  says: 'the presale signer''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: setter
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  line: 457
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  lines:
  - 453
  - 455
  has: external onlyOwner
  says: only the owner can call setPresaleSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  fn: owner()(address)
  is: '0xd816f4416d58b31ff4398c57bb274063930c5c2f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd816f4416d58b31ff4398c57bb274063930c5c2f'
  is: empty
  says: the owner is an account controlled by a key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xd816f4416d58b31ff4398c57bb274063930c5c2f'
  min: 17
  says: 'the owner has sent transactions: its key is live'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale-active
  call: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 2
  is: true
  says: token 2's presale flag is on
  for:
  - what
- id: presale-time
  call: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  fn: tokenPresaleTimeIsActive(uint256)(bool)
  args:
  - 2
  is: false
  says: token 2's presale window is not open at the block
  for:
  - what
- id: presale-end
  call: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  fn: tokenPresaleSaleEndTime(uint256)(uint256)
  args:
  - 2
  is: 1691251200
  says: token 2's presale ended at 1691251200, 2023-08-05 16:00 UTC
  for:
  - what
- id: time-guard
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  lines:
  - 584
  - 587
  has: tokenPresaleTimeIsActive(_tokenId),
  says: presaleMint requires the presale window to be open
  for:
  - what
- id: end-setter
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  lines:
  - 525
  - 530
  has: tokenPresaleSaleEndTime[_tokenId] = _presaleEndTime;
  says: the owner can set a new presale end time
  for:
  - evidence-2
  - what
- id: use-times-setter
  source: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  file: NFGem.sol
  lines:
  - 536
  - 544
  has: tokenUsePresaleTimes[_tokenId] = _usePresaleTimes;
  says: the owner can stop enforcing the presale window
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6a69c201c5d531205e70db7bf69762aa8f8268e1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a69c201, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFGem presale mint accepts only an ECDSA signature from the stored signer key (no code); the
    live owner can replace it with setPresaleSignerAddress. Presale window closed in 2023 and can be reopened by
    the owner. INFORMATIONAL PQ-17 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs ECDSA recovery equal to stored presaleSignerAddress (NFGem.sol:569-570,620); live owner can replace it (setPresaleSignerAddress:453-457) and reopen token 2; all checks ok"
  claims: "4407d0fe2489fb1667868794f6414fc30c149a81e2d815c7dd7ffa21c1f4fb80"
related: []
---

## What happens

NFGem's presale mint needs an ECDSA signature from one stored signer key; the owner can replace that key. Token 2's presale window closed in August 2023; the owner can reopen it. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0x6a69c201c5d531205e70db7bf69762aa8f8268e1#code) compares the ECDSA-recovered address with the stored presale signer; presaleMint requires a match.
- The [owner](https://etherscan.io/address/0xd816f4416d58b31ff4398c57bb274063930c5c2f) can replace the signer with setPresaleSignerAddress and reopen the presale window.

## Reviewer notes

### Mechanism

presaleMint (NFGem.sol, lines 576-636) checks the sale flag, the sale window, the caps and the price, requires the message hash to be keccak256(msg.sender, maximumAllowedMints, tokenId), then calls verifySignerAddress (lines 564-571), which recovers the eth-signed hash with OpenZeppelin ECDSA and compares it with presaleSignerAddress. That variable is private; in the declared layout it is slot 9 (ERC1155 slots 0-2, supply 3, owner and paused 4, reentrancy 5, royalty 6-7, operator filter registry and its revoked flag 8), and it holds 0x2aa9a8709fef6d954304f71da01278039d9f17ea, an account with no code. setPresaleSignerAddress (onlyOwner, lines 453-458) replaces it. The owner is 0xd816f4416d58b31ff4398c57bb274063930c5c2f, an account with no code and 17 sent transactions. At the block token 2 has its presale flag on but uses sale times, and its end time 1691251200 (2023-08-05) has passed, so tokenPresaleTimeIsActive(2) is false and presaleMint reverts for it; the owner can set a new end time (setTokenPresaleEndTime) or switch the times off (setTokenUsePresaleTimes).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress only compares an ECDSA recovery (lines 568-570), and the code holds neither isValidSignature selector.
- Ruled out: a direct path for the signer: presaleMint mints only to msg.sender and needs the signer's signature; the signer 0x2aa9...17ea is not the owner. The owner's giftTokens (lines 239-261) mints without a signature, but that is the owner's act, not an allowlisted buyer's.
- Ruled out: a closed path: the presale of token 2 is out of its window at the block, but the live owner can reopen it with setTokenPresaleEndTime or setTokenUsePresaleTimes, so the notice stays and the card states the dormancy.
- Ruled out: a break with nobody migrating: the recovery uses Solidity's ecrecover, which forwards the call's gas; the scan found no constant gas amount.
- Ruled out: an implementation not used alone: this address has its own owner and has minted 10 of token 1 and 3 of token 2; 5 other addresses run the same code and are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
