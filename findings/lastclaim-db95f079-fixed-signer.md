---
id: lastclaim-db95f079-fixed-signer
format: 2
title: 'MoonLanderz minter: its fixed backend key must not move to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  name: LastClaim
  label: 'deployed by MoonLanderz: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xdb95f079155aaf1088e3106eb39eade65f2dcb5e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9417baef2f55583e52dd2ec64b74acafe8a05db'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the backend signing key without real code, or move MoonBase to a new minter with giveBackOwnership
  before it migrates.
evidence_level: source
checks:
- id: const
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  line: 299
  has: address private constant AUTHORITY = 0x8FDb63D69bCd146D7a52C55196d8ec5692e41369;
  says: the signing key is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: backend
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  line: 298
  has: // Backend wallet used to sign randomization of mint
  says: the key is the team's backend wallet
  for:
  - whose
- id: mint-check
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  line: 460
  has: ) != AUTHORITY
  says: mint reverts unless the recovered address is AUTHORITY
  for:
  - evidence-1
  - justification
  - what
- id: claim-check
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  line: 397
  has: ) != AUTHORITY
  says: freeClaim reverts unless the recovered address is AUTHORITY
  for:
  - evidence-1
  - what
- id: auth-code
  code: '0x8fdb63d69bcd146d7a52c55196d8ec5692e41369'
  is: empty
  says: 'the backend key''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: giveback
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  lines:
  - 327
  - 328
  has: Ownable(address(moonBase)).transferOwnership(msg.sender);
  says: the owner can take MoonBase ownership back
  for:
  - action
  - justification
- id: owner
  call: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  fn: owner()(address)
  is: '0xc9417baef2f55583e52dd2ec64b74acafe8a05db'
  says: LastClaim's owner is set at the block
  for:
  - action
  - what
- id: mb-owner
  call: '0x72c685f206b30b4f5bda2778e5a7ef14132daa8a'
  fn: owner()(address)
  is: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  says: LastClaim owns MoonBase at the block
  for:
  - action
- id: claim-time
  call: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  fn: freeClaimTime()(uint256)
  is: '0'
  says: the free claim time is unset at the block
  for:
  - what
- id: claim-zero
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  line: 341
  has: if (block.timestamp < claimTime || claimTime == 0)
  says: freeClaim reverts while the claim time is 0
  for:
  - what
- id: claim-set
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: LastClaim.sol
  line: 315
  has: function setFreeClaimTime(uint256 time) external onlyOwner {
  says: the owner sets the free claim time
  for:
  - what
- id: who-sends
  source: '0xdb95f079155aaf1088e3106eb39eade65f2dcb5e'
  file: 'LastClaim.sol'
  line: 363
  has: 'bytes memory encodedMessage = abi.encodePacked(msg.sender);'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-db95f079, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LastClaim (verified): mint and freeClaim accept only signatures from AUTHORITY, a key fixed in
    the code (no code, nonce 0). Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the key must move its
    account to code). Dormant: freeClaimTime is 0 and no call in 90 days; the owner can take MoonBase back (giveBackOwnership)
    and install a new minter. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and freeClaim revert unless recovery equals constant AUTHORITY (LastClaim.sol:299,397,460); key has no code; giveBackOwnership lets a new minter in"
  claims: "3c37ea47a2838936307aeb8be77e8754326582a0544e0194a60c52aabc412ed7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "9ecffc2c0f689987be70184e9a0a12c24ff326194a05648aec0dcaba3ef8a55a"
related: []
---

## What happens

LastClaim mints MoonLanderz NFTs only with an ECDSA signature of a backend key fixed in its code. If that key's account takes real code, every signed mint reverts. Minters can't make the key vouch; an EIP-7702 delegation still works. The free claim is closed at the block; the owner can reopen it.

## Evidence

- [mint and freeClaim](https://etherscan.io/address/0xdb95f079155aaf1088e3106eb39eade65f2dcb5e#code) revert unless the recovered address equals the constant AUTHORITY.

## Reviewer notes

### Mechanism

mint and freeClaim (LastClaim.sol, lines 331-464) mint through MoonBase, then recover an ECDSA signature over the caller and the token ids and revert unless it equals AUTHORITY, a constant at line 299. No function changes it. LastClaim owns MoonBase at the block; its owner can hand MoonBase ownership back with giveBackOwnership (lines 327-329) and install another minter. freeClaimTime is 0 at the block, so freeClaim reverts until the owner sets it. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the comparison is a plain equality with AUTHORITY (lines 397, 460).
- Ruled out: a key already with code: AUTHORITY has no code and nonce 0 at the block.
- Ruled out: a direct path: MoonBase's mint price is 10 ETH at the block, set by LastClaim as a deterrent (line 296); whether its mint is open to anyone was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
