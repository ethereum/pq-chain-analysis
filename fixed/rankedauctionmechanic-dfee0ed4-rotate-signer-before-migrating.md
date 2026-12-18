---
id: rankedauctionmechanic-dfee0ed4-rotate-signer-before-migrating
format: 2
title: 'Ranked auction: replace the claim signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the claim signer moves its account to real code, and the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509'
  name: RankedAuctionMechanic
  code: verified
  code_url: https://etherscan.io/address/0x337c24425e4f748965cc76cbfc707e1936b297cf#code
  proxy_of: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
value:
  usd: 104
  basis: held
activity: {}
impact: liveness
action: Add a new platform executor with addOrDeprecatePlatformExecutor before moving the current executor's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 693
  has: address signer = ECDSA.recover(digest, claimSignature);
  says: _validateClaim recovers the claim signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 695
  has: signer == address(0) || !_isPlatformExecutor(signer)
  says: the signer must be a platform executor
  for:
  - evidence-1
  - justification
  - what
- id: reclaim
  source: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  lines:
  - 477
  - 479
  has: _validateClaim(claim, msg.sender, 1, claimSignature);
  says: reclaimBid needs a valid claim signature
  for:
  - what
- id: withdraw
  source: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  lines:
  - 501
  - 502
  has: _validateClaim(claim, msg.sender, 2, claimSignature);
  says: withdrawAuctionEarnings needs a valid claim signature
  for:
  - what
- id: mmcheck
  source: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  file: contracts/mint/mechanics/MechanicMintManagerClientUpgradeable.sol
  line: 75
  has: return IMechanicMintManagerView(mintManager).isPlatformExecutor(_executor);
  says: the mint manager decides who is a platform executor
  for:
  - evidence-1
- id: mm
  call: '0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509'
  fn: mintManager()(address)
  is: '0x1bf979282181f2b7a640d17aB5D2e25125F2de5e'
  says: the proxy's mint manager
  for:
  - what
- id: exec-len
  storage: '0x1bf979282181f2b7a640d17ab5d2e25125f2de5e'
  slot: '0xa4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the mint manager's executor set (slot 164) has one member
  for:
  - evidence-2
- id: exec-slot
  storage: '0x1bf979282181f2b7a640d17ab5d2e25125f2de5e'
  slot: '0xe434dc35da084cf8d7e8186688ea2dacb53db7003d427af3abf351bd9d0a4e8d'
  is: '0x000000000000000000000000308c9392223c1e283de54558e99344437ff623d2'
  says: its member is 0x308c9392223c1e283de54558e99344437ff623d2
  for:
  - evidence-2
- id: exec
  call: '0x1bf979282181f2b7a640d17ab5d2e25125f2de5e'
  fn: isPlatformExecutor(address)(bool)
  args:
  - '0x308c9392223c1e283de54558e99344437ff623d2'
  is: 'true'
  says: 0x308c…23d2 is a platform executor at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x308c9392223c1e283de54558e99344437ff623d2'
  is: empty
  says: 'the executor''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x337c24425e4f748965cc76cbfc707e1936b297cf'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: setter
  source: '0xf97379eca4f9e58626ea108a88f50448bc0411db'
  file: contracts/mint/MintManager.sol
  line: 581
  has: function addOrDeprecatePlatformExecutor(address _executor) external onlyOwner {
  says: the mint manager's owner adds or removes executors
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mm-owner
  call: '0x1bf979282181f2b7a640d17ab5d2e25125f2de5e'
  fn: owner()(address)
  is: '0xe637e568e1e12a45528aA4069FE200E4276c8Ae5'
  says: the mint manager's owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfee0ed4-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: reclaimBid and withdrawAuctionEarnings (RankedAuctionMechanic) call _validateClaim, which recovers
    the EIP-712 claim signer with ECDSA.recover (line 693) and reverts unless the mint manager''s isPlatformExecutor
    returns true for it (line 695, MechanicMintManagerClientUpgradeable line 75). The proxy''s mint manager is 0x1bf97928\u2026de5e
    (implementation 0xf97379ec\u202611db). Its executor set (slot 164) has length 1; the member is 0x308c9392\u202623d2,
    an account without code. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: both claim paths use ECDSA recovery of a mint-manager platform executor with no ERC-1271 path, the sole executor has no code, and the owner-only setter can rotate it, so PQ-17 INFORMATIONAL fits."
  claims: "81caa71c8fe3eba1def368c406588039fdd21ad880c974db136a76e8194b0fd9"
related: []
---

## What happens

This ranked auction pays back bids and pays out auction earnings only with an ECDSA claim signed by a platform executor of its mint manager. If that executor's account takes real code, its claims are refused; an EIP-7702 delegation keeps working. The mint manager's owner can add or remove executors.

## Evidence

- [_validateClaim](https://etherscan.io/address/0x337c24425e4f748965cc76cbfc707e1936b297cf#code) recovers the claim signer with ECDSA and accepts it only if the mint manager names it a platform executor.
- The one executor at the block is [0x308c…23d2](https://etherscan.io/address/0x308c9392223c1e283de54558e99344437ff623d2), an account without code.
- [addOrDeprecatePlatformExecutor](https://etherscan.io/address/0xf97379eca4f9e58626ea108a88f50448bc0411db#code) on the mint manager changes the executors; only its owner can call it.

## Reviewer notes

### Mechanism

reclaimBid and withdrawAuctionEarnings (RankedAuctionMechanic) call _validateClaim, which recovers the EIP-712 claim signer with ECDSA.recover (line 693) and reverts unless the mint manager's isPlatformExecutor returns true for it (line 695, MechanicMintManagerClientUpgradeable line 75). The proxy's mint manager is 0x1bf97928…de5e (implementation 0xf97379ec…11db). Its executor set (slot 164) has length 1; the member is 0x308c9392…23d2, an account without code. addOrDeprecatePlatformExecutor (MintManager lines 581-592) is onlyOwner; the owner is 0xe637e568…8ae5, a contract (a Safe-style proxy). Under EIP-8151 the recovery returns no address for an executor with real code, so claims fail until the owner adds another executor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: a fixed gas for the recovery: ECDSA.recover uses the Solidity ecrecover call, which forwards all gas.
- Ruled out: the implementation 0x337c2442 itself: never initialized, a removal of its own row; this proxy is the address in use (mintManager set).
- Ruled out: the mint manager's own executor-signed paths recover the same executor; they belong to the mint manager's own row, not this card.
- Ruled out: Not read: whether any auction is still open or holds bids; the proxy holds 0.057 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
