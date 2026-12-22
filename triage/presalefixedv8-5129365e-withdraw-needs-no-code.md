---
id: presalefixedv8-5129365e-withdraw-needs-no-code
format: 2
title: 'Presale buyers whose account has code cannot claim their HABE'
status: candidate
severity: INFORMATIONAL
justification: 'Only the buyer can claim what it bought, and the call refuses an account with code; one of two buyers already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e"
  name: "PresaleFixedV8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Let buyers name a recipient, or accept accounts with code; a delegated buyer can clear its delegation before it claims.'
evidence_level: onchain
checks:
- id: gate
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 332
  has: require(msg.sender.code.length == 0, "Only EOA");
  says: claimToken refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: exit
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 331
  has: function claimToken() external nonReentrant notPaused
  says: claimToken is the function that carries the check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 339
  has: IERC20(HABE).safeTransfer(msg.sender, pending);
  says: claimToken sends the bought tokens to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  data: '0x4451d89f'
  from: '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae'
  reverts_with: Token claim has not started yet
  says: a buyer without code passes the check; claims have not started
  for:
  - notes
  - evidence-1
- id: coded
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  data: '0x4451d89f'
  from: '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae'
  override:
    '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae':
      code: '0x00'
  reverts_with: Only EOA
  says: the same buyer is refused at the check once its account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: their-buy
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: mapBuyInfo(address)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  is:
  - 600000
  - 88921771924467702739738
  - 521503818305956488416
  - 0
  - 524562375590252060376
  - 0
  says: 0x6b16030a bought 88,921.77 HABE
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  is: delegation
  says: that buyer's account already has code, a delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  data: '0x4451d89f'
  from: '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  reverts_with: Only EOA
  says: that buyer is refused at the check today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: status
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: claimStatus()(bool)
  args: []
  is: false
  says: claims have not started
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This presale records the HABE that buyers pay for and hands it out only when the buyer itself calls claimToken. That call refuses an account that has code. A buyer whose account moves to code can no longer claim what it bought. One buyer's account already has code.

## Evidence

- [claimToken](https://etherscan.io/address/0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e#code) refuses any caller that has code. No other function hands out a buyer's tokens.
- [A buyer](https://etherscan.io/address/0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8) with 88,921.77 HABE to claim already has code, a delegation. Its claim is refused today.

## Reviewer notes

### Mechanism

claimToken requires that the caller has no code, then that claims have started, and sends the caller what it bought and earned. The two buying functions carry the same check. The owner starts claims with startClaim and can move tokens out with withdrawToken, so it could pay a refused buyer by hand; nothing obliges it to.

At the block: two buyers, claims not started, and the contract holds no HABE yet, so nobody can claim. 0x1a310b03 (no code) bought 38.41 HABE, 0x6b16030a 88,921.77. Dormant: the owner has to fund the contract and start the claims.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1a310b03 gets past the code check and stops at "Token claim has not started yet"; with one byte of code it stops at the check. 0x6b16030a stops at the check as it is.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
