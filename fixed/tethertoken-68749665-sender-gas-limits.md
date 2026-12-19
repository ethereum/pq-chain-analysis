---
id: tethertoken-68749665-sender-gas-limits
format: 2
title: XAUt permits sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A permit whose limit was estimated before activation with little margin fails; the sender sets the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  name: TetherToken
  project: tether
  code: verified
  code_url: https://etherscan.io/address/0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566#code
  proxy_of: '0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  copies: 1
  upgradeable: 'yes'
  admin: '0x856fcc085290ac1e40392442211e6a333afb873e'
value:
  usd: 43
  basis: held
activity: {}
impact: liveness
action: 'Wallets and services that set XAUt permit gas limits, such as 0x6f8f...1cb4: estimate again after activation;
  resend any that ran out.'
evidence_level: executed
checks:
- id: impl
  storage: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  says: the proxy runs TetherToken at the block
  for:
  - evidence-1
  - what
- id: supply
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: totalSupply()(uint256)
  is: '827417630000'
  says: 827,417.63 XAUt (6 decimals) are outstanding at the block
  for:
  - notes
- id: permit-recover
  source: '0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - what
- id: permit-set
  source: '0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x499a52792d8523acfb3a2e58ae2de9770343ba6fb5aa023b5cc4d83230d7b4ef'
  to: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  ok: true
  says: a real permit sent directly to this address succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval
  logs: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000007bf738895366a726486e0c6daa5c53ec792010df'
  - '0x0000000000000000000000006f8f2e14805371aa87004b02b08f3b2459ee1cb4'
  from: 26353709
  to: 26353709
  count: 1
  says: in that block the permit approved holder 0x7bf7...10df's tokens for the sender 0x6f8f...1cb4
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4'
  is: empty
  says: the sender has no code and sets its own gas limit
  for:
  - action
  - justification
- id: r-today
  replay: '0x499a52792d8523acfb3a2e58ae2de9770343ba6fb5aa023b5cc4d83230d7b4ef'
  run: today
  ok: true
  says: replayed today the permit reproduces its receipt (88,546 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x499a52792d8523acfb3a2e58ae2de9770343ba6fb5aa023b5cc4d83230d7b4ef'
  run: eip8151
  ok: false
  says: under EIP-8151 the same permit fails at its 89,480 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566'
  file: 'project:/contracts/Tether/TetherToken.sol'
  line: 10
  has: 'Copyright Tether.to 2020'
  says: 'the token''s source is copyright Tether.to'
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68749665, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: drop ''users'' funds'' (leave whose unset). The $43 is 38.11 USDT, 3.73 USDC and 0.000366
    PAXG stuck at XAUt''s own address, which no function of TetherToken can move, and permit never touches them;
    the supply/permit-set/approval checks are about holders'' XAUt, not this $43. Same as the USDC and ENS sender-gas-limits
    cards, which leave whose unset. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (XAUt; the failing transaction''s contract): permit recovers the holder
    (cold, +3,100) with no fixed gas; permit 0x499a5279 had a limit 53 above the least that passes (author''s and
    refuter''s bisects) and reverts in the EIP-8151 replay. LOW PQ-18, liveness, candidate (no more-gas run). Refuter
    objected only to whose (stray tokens at the token address); the reader unset it and resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team tether: TetherToken.sol line 10 of the verified source reads \"Copyright Tether.to 2020\"; the card's other checks still hold on the node."
  claims: "838d1902b99c827c53abebe7be87a23ea1dcbf38127d177c1e4f1b0e7303904e"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tether: TetherToken.sol:10 reads \"Copyright Tether.to 2020\"; 10 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "37bcf797a9d402395e12b424e14d10704dd1355658179017b3f3c5931369ccce"
related: []
---

## What happens

XAUt's permit recovers a holder's signature with ecrecover, with no fixed gas amount, and sets that holder's allowance. A real permit sent on 2026-11-06 with a limit 53 gas above the least that passes succeeds today and fails replayed under EIP-8151.

## Evidence

- [permit](https://etherscan.io/address/0x4c0d2c74a8d26f1e4f5653021c521f5471f9e566#code) recovers the signer with a plain ecrecover, no gas amount set in code, and sets the holder's allowance.
- [A real permit](https://etherscan.io/tx/0x499a52792d8523acfb3a2e58ae2de9770343ba6fb5aa023b5cc4d83230d7b4ef) sent with an 89,480 limit, 53 above the least that passes, succeeds today and fails replayed under EIP-8151.

## Reviewer notes

### Mechanism

Transparent ERC-1967 proxy; its implementation slot holds TetherToken (0x4c0d...e566) at the block. permit (draft-ERC20PermitUpgradeable 47-66) recovers the signer with ECDSAUpgradeable.recover (62), whose tryRecover calls Solidity's plain ecrecover (ECDSAUpgradeable 107; no gas amount in code), requires the owner (63) and sets the allowance (65). One recovery per permit; the holder is not the sender, so the recovery is cold. 0x499a52792d8523acfb3a2e58ae2de9770343ba6fb5aa023b5cc4d83230d7b4ef (block 26,353,709, 2026-11-06) was sent here by 0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4 (no code) for holder 0x7bf738895366a726486e0c6daa5c53ec792010df: limit 89,480, used 88,546. eth_call bisect at block 26,353,708 from that sender, same calldata, value 0: 89,427 passes, 89,426 fails, so the limit is 53 above the least that passes. Replays (copied from the EURT row): today passes with 88,546; eip8151 reverts. No eip8151_more_gas run exists, so that more gas fixes it rests on the code setting no gas amount; no extra-gas figure is given.

### Checks

- Team: line 10 of contracts/Tether/TetherToken.sol in the verified source reads "Copyright Tether.to 2020".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: other tight permits from this sender: Approval logs of this address with spender 0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4, blocks 26,200,000 to 26,438,999 in 2,000-block windows (its nonce is 0 at 26,200,000 and 83 at 26,438,999), show two: this permit and a transferFrom at block 26,353,713 (selector 0x23b872dd, limit 72,121, no recovery). This sender sent one permit here; other permit senders were not surveyed (Approval logs do not tell a permit from an approve).
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's plain ecrecover (ECDSAUpgradeable line 107), which sets no fixed gas amount.
- Ruled out: a bundled step checking the same signer: the permit calls this address directly; its receipt logs only an Approval from this address.
- Ruled out: the family's other replay 0xf1e97fde5ef3629df7fb4cfb1f716079cc80768f6d01c519ae395c2d3dc81e87 is a Safe transaction to 0x2856b1a67d29680ba666ec17982f2ac623831427, not to this address; it passes under EIP-8151 alone and is not cited.
- Ruled out: a holder's migration notice for permit on this address is a separate issue, not folded here.

### Questions

- A replay of 0x499a52792d8523acfb3a2e58ae2de9770343ba6fb5aa023b5cc4d83230d7b4ef under eip8151_more_gas would show that the sender's limit alone decides and how much more gas it uses; the dossier holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
