---
id: acodistributor-a39d1e9c-fixed-signer
format: 2
title: Halted option distributor trusts a fixed signer that cannot move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  name: ACODistributor
  code: verified
  code_url: https://etherscan.io/address/0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc25a67941ae0897933fc9abd6862dc7c34d49155'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while any claim is due, or deploy a new distributor with
  a new signer.
evidence_level: source
checks:
- id: recover
  source: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  file: browser/ACODistributor.sol
  line: 22
  has: require(signer == ecrecover(
  says: claim requires the ECDSA-recovered address to equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  file: browser/ACODistributor.sol
  line: 12
  has: address immutable public signer;
  says: the signer is an immutable set at deployment; no function changes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  file: browser/ACODistributor.sol
  line: 130
  has: ACOAssetHelper._callTransferERC20(_aco, account, amount);
  says: a valid claim transfers ACO tokens to the claiming account
  for:
  - what
  - whose
- id: sethalt
  source: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  file: browser/ACODistributor.sol
  line: 59
  has: function setHalt(bool _halted) onlyOwner external {
  says: the owner can halt or resume claims
  for:
  - what
- id: halted
  call: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  fn: halted()(bool)
  is: true
  says: claims are halted at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  nonce: '0xc25a67941ae0897933fc9abd6862dc7c34d49155'
  is: 462
  says: the owner account has sent 462 transactions, a live key
  for:
  - what
- id: empty0
  call: '0x53125350574a2fc46cb49cabc9c4677489c04184'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  is: 0
  says: the distributor holds none of the first option
  for:
  - evidence-2
  - justification
  - what
- id: empty4
  call: '0xb50947a52c15e7d02cbf12d6faba7995f93af3e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  is: 0
  says: the distributor holds none of the fifth option
  for:
  - what
- id: amt0
  call: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  fn: acosAmount(address)(uint256)
  args:
  - '0x53125350574a2fc46cb49cabc9c4677489c04184'
  is: 0
  says: nothing of the first option is left to claim
  for:
  - evidence-2
- id: amt4
  call: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  fn: acosAmount(address)(uint256)
  args:
  - '0xb50947a52c15e7d02cbf12d6faba7995f93af3e0'
  is: 0
  says: nothing of the fifth option is left to claim
  for:
  - evidence-2
- id: expiry
  call: '0x53125350574a2fc46cb49cabc9c4677489c04184'
  fn: expiryTime()(uint256)
  is: 1632988800
  says: the first option expired on 2021-09-30 08:00 UTC
  for:
  - what
- id: empty1
  call: '0xcc4a861df6aece576b109fb8187eed97b034b621'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  is: 0
  says: the distributor holds none of the second option
  for:
  - what
- id: empty2
  call: '0xb51a3b33a6ae736a1ae1b120d50083ba003e4110'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  is: 0
  says: the distributor holds none of the third option
  for:
  - what
- id: empty3
  call: '0x58ea371c3d7bca0ed0c3a4e4dc9bb92702310489'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  is: 0
  says: the distributor holds none of the fourth option
  for:
  - what
- id: expiry1
  call: '0xcc4a861df6aece576b109fb8187eed97b034b621'
  fn: expiryTime()(uint256)
  is: 1632988800
  says: this option expired on 2021-09-30 08:00 UTC
  for:
  - what
- id: expiry2
  call: '0xb51a3b33a6ae736a1ae1b120d50083ba003e4110'
  fn: expiryTime()(uint256)
  is: 1632988800
  says: this option expired on 2021-09-30 08:00 UTC
  for:
  - what
- id: expiry3
  call: '0x58ea371c3d7bca0ed0c3a4e4dc9bb92702310489'
  fn: expiryTime()(uint256)
  is: 1632988800
  says: this option expired on 2021-09-30 08:00 UTC
  for:
  - what
- id: expiry4
  call: '0xb50947a52c15e7d02cbf12d6faba7995f93af3e0'
  fn: expiryTime()(uint256)
  is: 1632988800
  says: this option expired on 2021-09-30 08:00 UTC
  for:
  - what
- id: len
  call: '0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391'
  fn: acosLength()(uint256)
  is: 5
  says: the distributor lists five option tokens
  for:
  - what
- id: "who-sends"
  source: "0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391"
  file: "browser/ACODistributor.sol"
  line: 108
  has: "function claim("
  says: "claim does not test its sender: any account can send it with the signature"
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
- who: r-a39d1e9c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ACODistributor (verified): claims need an ECDSA signature from a signer fixed at deployment (0xe52d...0924,
    no code, nonce 0), no setter. Halted at the block and its ACO tokens expired in 2021, but the live owner (nonce
    462) can lift the halt, and withdrawToken moves tokens without a signature. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ACODistributor (verified): claims need an ECDSA signature from a signer fixed at deployment (0xe52d...0924, no code, nonce 0), no setter. Halted at the block and its ACO tokens expired in 2021, but..."
  claims: "75e551f8dcbeebf0a97b6591f0f76ea87fff88a90c31dcfa49e27ba979002ea8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "287802cbb8e94ed6aecdcd5a442354fd46fec7e116b45d056b722a2bd848f050"
related: []
---

## What happens

Claims pay out ACO option tokens only with an ECDSA signature of a signer fixed at deployment. If that signer's account takes real code, claims stop. Claimants cannot make it vouch. It is halted and holds none of its five options, all expired in 2021; its owner could lift the halt.

## Evidence

- The [verified source](https://etherscan.io/address/0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391#code) requires the recovered address to equal the immutable signer; no function replaces it.
- At this block the [distributor](https://etherscan.io/address/0xa39d1e9cbecdb17901bfa87a5b306d67f15a2391#readContract) is halted and has nothing left to distribute.

## Reviewer notes

### Mechanism

claim (ACODistributor.sol lines 108-121) runs the isValidMessage modifier (lines 21-28): ecrecover over the eth-signed hash of (this, id, account, amount) must equal signer, an immutable set in the constructor (lines 12, 33). No function sets signer and the contract is not a proxy. claim then requires !halted and an unused id, and _claim transfers from the acos list in order, up to each acosAmount. withdrawToken, setAcoBalances and setHalt are onlyOwner. At block 26,438,999: halted() is true; acosLength() is 5; acosAmount and balanceOf for all five ACO tokens are 0; each expired at 1632988800 (2021-09-30 08:00 UTC). The signer 0xe52d...0924 has no code and nonce 0; the owner 0xc25a...9155 has no code and nonce 462, so it could call setHalt(false), and setAcoBalances after tokens are sent in. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isValidMessage only compares ecrecover's result (lines 21-28).
- Ruled out: a direct path: claim has no caller-based alternative; withdrawToken lets the owner move tokens out without a signature (lines 41-51), so nothing can be locked by the signer migrating.
- Ruled out: path closed for good: the owner is a live EOA (nonce 462) and setHalt is onlyOwner (lines 59-62), so the halt can be lifted; the card states the dormancy instead.
- Ruled out: a gas fault: the recovery uses Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
