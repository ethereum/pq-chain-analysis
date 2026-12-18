---
id: rewardtoken-5db7e181-signed-shortcut-lost
format: 2
title: PRT holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  name: RewardToken
  code: verified
  code_url: https://etherscan.io/address/0x5db7e18114816e154376c79950a9b7970ddada5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe8a2441a524f35883c1bc655d8a43bb27ca7bec7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: bysig-fn
  selector: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: delegate-fn
  selector: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-body
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  line: 1297
  has: function delegateBySig(
  says: RewardToken's delegateBySig is defined here
  for:
  - notes
- id: bysig-recover
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  line: 1333
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-guards
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  lines:
  - 1334
  - 1336
  has: 'require(signatory != address(0), "DexToken::delegateBySig: invalid signature");'
  says: a recovery that returns nothing reverts; the other guards are the signer's own nonce and the expiry
  for:
  - what
- id: bysig-acts
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  line: 1337
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
- id: delegate-body
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  lines:
  - 1284
  - 1286
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: contract-line
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  line: 1199
  has: contract RewardToken is BEP20('PAYW Reward Token', 'PRT') {
  says: RewardToken is a BEP20-style token with this name and symbol
  for:
  - notes
- id: supply
  call: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this block
  for:
  - what
- id: symbol
  call: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  fn: symbol()(string)
  is: PRT
  says: the token's symbol is PRT
  for:
  - what
- id: owner
  call: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  fn: owner()(address)
  is: '0xe8a2441a524f35883c1bc655d8a43bb27ca7bec7'
  says: the token has a non-zero owner at this block
  for:
  - what
- id: mint
  source: '0x5db7e18114816e154376c79950a9b7970ddada5c'
  file: RewardToken.sol
  line: 1201
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: the owner can mint tokens to any address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5db7e181, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): RewardToken''s delegateBySig recovers the
    holder with ECDSA only; delegate does the same directly. Live, though no supply exists at the block and only
    the owner mints. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover only (RewardToken.sol:1333-1337, no 1271 selector) beside direct delegate (1284-1286); supply 0 and owner mint read at block, path stated dormant"
  claims: "56c38662797e5c5504cf64c36a1e1075c9608d214a18788bd9aea50ca149e441"
related: []
---

## What happens

The PRT token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. At this block it has no supply; its owner can mint. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x5db7e18114816e154376c79950a9b7970ddada5c#code) recovers the signer with ECDSA and delegates its votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0x5db7e18114816e154376c79950a9b7970ddada5c#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 1297-1338) builds an EIP-712 digest over the token's name, the chain id and its own address, recovers the signer with ecrecover on line 1333, requires it to be non-zero, to match its own nonce and the expiry not to have passed (lines 1334-1336), and delegates that signer's votes on line 1337. delegate (lines 1284-1286) does the same for msg.sender. The path has no pause, owner check or cap: it is callable at the block, but the token has no supply, so no holder has votes to delegate until the owner mints (line 1201). Nothing calls the holder's account (no isValidSignature selector), so under EIP-8151 a holder with real code recovers to nothing and line 1334 reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and delegateBySig has no such branch (lines 1297-1338).
- Ruled out: another signed function at this address: the only other ecrecover in the verified file (line 1068) belongs to DEXToken, a different contract in the same file.
- Ruled out: a guard that closes the signed path: none beyond the signer's own nonce and expiry (lines 1334-1336); the owner's functions (mint at 844 and 1201, burn, safeDexTokenTransfer, transferOwnership, renounceOwnership) set no flag the path reads.
- Ruled out: an unused implementation: the address is a plain token with its own constructor, not a proxy target; it has no supply at the block, and its owner (non-zero) can mint, so the notice stands as dormant until tokens exist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
