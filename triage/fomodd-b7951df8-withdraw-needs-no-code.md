---
id: fomodd-b7951df8-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675"
  name: "FomoDD"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  file: FomoDD.sol
  line: 181
  has: require(_codeLength == 0, "non smart contract address only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  file: FomoDD.sol
  line: 180
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  file: FomoDD.sol
  line: 478
  has: plyr_[_pID].addr.transfer(_eth);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000142928292600000000000000000000000000000000000000000000000000000116e99766d3000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x23804ce3 is owed 0.000328835 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  data: '0x3ccfd60b'
  from: '0x23804ce3d408b71af30557a29c3cc217bb2bd269'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  data: '0x3ccfd60b'
  from: '0x23804ce3d408b71af30557a29c3cc217bb2bd269'
  override:
    '0x23804ce3d408b71af30557a29c3cc217bb2bd269':
      code: '0x00'
  reverts_with: non smart contract address only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675'
  is: 341250000000000
  says: the contract holds 0.00034125 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xb7951df8fec4e1adeb6f12c7af6ef480fd19f675#code) refuses any caller that has code, with "non smart contract address only".
- [The only player](https://etherscan.io/address/0x23804ce3d408b71af30557a29c3cc217bb2bd269) that is owed 0.000328835 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. No other function of the source pays a player's vaults out.

At the block, 1 player is owed 0.000328835 ETH; it has no code. The contract holds 0.00034125 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x23804ce3, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
