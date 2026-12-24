---
id: alphapass-a619e497-fixed-signer
format: 2
title: AlphaPass claims stop if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the pass and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa619e4976555501931faf7f9980e48397ab99f60'
  name: AlphaPass
  code: verified
  code_url: https://etherscan.io/address/0xa619e4976555501931faf7f9980e48397ab99f60#code
  copies: 1
  upgradeable: 'no'
  admin: '0x556b25640a632695150200f1c83e04108d60ed4b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while claims are open; the signer is set at deployment and cannot
  be replaced.
evidence_level: source
checks:
- id: recover
  source: '0xa619e4976555501931faf7f9980e48397ab99f60'
  file: contracts/AlphaPass.sol
  lines:
  - 35
  - 38
  has: .recover(signature) == signer);
  says: the claim's signature is recovered with ECDSA and must equal signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: mint
  source: '0xa619e4976555501931faf7f9980e48397ab99f60'
  file: contracts/AlphaPass.sol
  line: 39
  has: _safeMint(msg.sender, 1);
  says: a valid signature mints one pass to the caller
  for:
  - what
  - whose
- id: immutable
  source: '0xa619e4976555501931faf7f9980e48397ab99f60'
  file: contracts/AlphaPass.sol
  line: 18
  has: address public immutable signer;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0xa619e4976555501931faf7f9980e48397ab99f60'
  file: contracts/AlphaPass.sol
  line: 28
  has: signer = _signer;
  says: the signer is set only in the constructor
  for:
  - justification
- id: cap
  source: '0xa619e4976555501931faf7f9980e48397ab99f60'
  file: contracts/AlphaPass.sol
  line: 14
  has: uint256 immutable maxSupply = 100;
  says: at most 100 passes
  for:
  - what
- id: supply
  call: '0xa619e4976555501931faf7f9980e48397ab99f60'
  fn: totalSupply()(uint256)
  is: '23'
  says: 23 passes exist at the block
  for:
  - what
- id: signer
  call: '0xa619e4976555501931faf7f9980e48397ab99f60'
  fn: signer()(address)
  is: '0x176e2807BE192f84809A13EB904ce18Ad4c9dA43'
  says: the signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0x176e2807be192f84809a13eb904ce18ad4c9da43'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - what
- id: "who-sends"
  source: "0xa619e4976555501931faf7f9980e48397ab99f60"
  file: "contracts/AlphaPass.sol"
  line: 34
  has: "require(!claimed[msg.sender], \"ALREADY_CLAIMED\");"
  says: "mintAlphaPass acts for its sender: the user sends it with the signature"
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
- who: r-a619e497, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''What the team can do'' is empty; it should say the signer is immutable with no setter,
    so the signer key must stay an EOA (an EIP-7702 delegation keeps working) for as long as claims should stay
    open. (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlphaPass (verified): a pass is minted only against a signature from a signer set at deployment
    (immutable, no setter). Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer must move its account
    to code; holds nothing; 23 of 100 passes exist, claims open; the signer has no code). Candidate: whether anyone
    still claims and who holds the key. Reader correction from the refuter: action added (keep the signer''s account
    plain while claims are open).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAlphaPass requires ECDSA recovery to equal immutable signer set only in constructor (AlphaPass.sol:18,28,35-38); signer has no code, 23/100 minted"
  claims: "81df963fe1a99cf3f3d13ed464a71fae0e11a8d54e4b0420ba5e1653c9fc916c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the pass; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "f35c84bd00e42582bcd49a0968053adeb1c2c68c6e1667729ddae1d39d64a715"
related: []
---

## What happens

AlphaPass lets an account mint one pass when it shows a signature of a signer fixed at deployment. If that signer's account takes real code, no new claim passes. 23 of the 100 passes exist, so claims are still open. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mintAlphaPass](https://etherscan.io/address/0xa619e4976555501931faf7f9980e48397ab99f60#code) recovers the signature with ECDSA and requires the fixed signer.

## Reviewer notes

### Mechanism

mintAlphaPass (AlphaPass.sol, lines 32-41) requires totalSupply()+1 <= 100 and that the caller has not claimed, then recovers an eth_sign signature over keccak256(msg.sender) and requires it to equal signer. signer is an immutable set in the constructor (line 28); the contract has no setter for it and is not a proxy. At the block totalSupply is 23 and the signer is an account without code that has sent 16 transactions. The owner can only change the base URI (setBaseURI); it cannot mint or change the signer. Amended text: claimants send the key's signature and lose the pass when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second mint path: mintAlphaPass is the only mint after the constructor and only compares the recovered address (lines 32-41).
- Ruled out: path closed: totalSupply is 23 of a cap of 100 at the block, so claims remain possible.
- Ruled out: the earlier MEDIUM rating: no funds are held or locked and nothing breaks unless the signer moves to real code, so this is a migration notice.

### Questions

- Who holds the signer key 0x176e2807be192f84809a13eb904ce18ad4c9da43 and whether claims are still being made (needs Redeemed/Transfer logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
