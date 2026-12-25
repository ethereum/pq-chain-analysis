---
id: contract-266aa08e-7702-own-key-only
format: 2
title: Opcode approve account loses signed approvals if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x266aa08eccc42395c67137c61d2d6d4728dd0e96'
  code: verified
  code_url: https://etherscan.io/address/0xd35405b811ed9df42de0ef843eda1da8eb26edce#code
  copies: 12
  family: '0x28bc973adcb810ecd53639ce2a04650464fba556b76d56b1ea1e1c9ca9e08c5c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x266aa08eccc42395c67137c61d2d6d4728dd0e96'
  is: delegation
  target: '0xd35405b811ed9df42de0ef843eda1da8eb26edce'
  says: the account's code is an EIP-7702 delegation to the verified OpcodeApproveDelegate logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: anon
  nonce: '0x266aa08eccc42395c67137c61d2d6d4728dd0e96'
  is: 1
  says: 'the account has sent one transaction: a user''s EOA'
  for:
  - whose
- id: used
  call: '0x266aa08eccc42395c67137c61d2d6d4728dd0e96'
  fn: nonce()(uint256)
  args: []
  is: '3'
  says: three signed approvals have run through the logic on this account
  for:
  - evidence-2
- id: gw
  call: '0x266aa08eccc42395c67137c61d2d6d4728dd0e96'
  fn: GATEWAY()(address)
  args: []
  is: '0x0001337c0DEE3eeC8AcAf93959e7e1f655cd8cc4'
  says: the only spender the logic approves
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x266aa08eccc42395c67137c61d2d6d4728dd0e96'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: own1
  source: '0xd35405b811ed9df42de0ef843eda1da8eb26edce'
  file: src/OpcodeApproveDelegate.sol
  line: 201
  has: if (signer != address(this)) {
  says: approveForGateway accepts only a signature that recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  source: '0xd35405b811ed9df42de0ef843eda1da8eb26edce'
  file: src/OpcodeApproveDelegate.sol
  line: 246
  has: if (signer != address(this)) {
  says: approveManyForGateway accepts only a signature that recovers to the account itself
  for:
  - action
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-266aa08e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to the verified Opcode Gateway approval logic (OpcodeApproveDelegate.sol).
    Both approval functions need a signature that recovers to address(this) (lines 201 and 246), and the logic never
    checks msg.sender. Re-rated LOW -> INFORMATIONAL PQ-20, liveness. Holds $0. Its own nonce is 1, but the logic''s
    counter reads 3, so three signed approvals have run here. 12 other addresses run the same logic; this card describes
    this one only. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: approveForGateway/approveManyForGateway accept only a signature recovering to address(this) (OpcodeApproveDelegate.sol:201,246); account is a 7702 delegation to it; fits PQ-20"
  claims: "d839d28a50999eef1bf1a66c654a033f54fe60daff325b85c27c6e7f25d79023"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 12, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "7fc8c6a3c77cb6cc9556986347303926a74905a3558d580659fc84449638c7f6"
related: []
---

## What happens

This account runs Opcode logic that approves the Opcode Gateway to spend its tokens when a signature recovers to the account's own address. If it takes this logic as real code, those signatures stop counting and no approval can be granted; the EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [The logic](https://etherscan.io/address/0xd35405b811ed9df42de0ef843eda1da8eb26edce#code) approves only when the signature recovers to the account itself.
- [The account](https://etherscan.io/address/0x266aa08eccc42395c67137c61d2d6d4728dd0e96) delegates to it and has used 3 signed approvals.

## Reviewer notes

### Mechanism

approveForGateway (lines 184-209) and approveManyForGateway (lines 221-256) are callable by anyone; each recovers an EIP-712 signature with ecrecover (line 295) and reverts unless the recovered address equals address(this) (lines 201, 246), then calls token.approve(GATEWAY, amount). GATEWAY is immutable. The logic has no owner, no other key and no other mutating function apart from a no-op receive. Once the account has real code, EIP-8151 makes the recovery of its own address return nothing, and EIP-3607 stops it sending a direct approve itself. While it stays an EIP-7702 delegation, recovery still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 accounts delegate to this code.
- Ruled out: a second key or ERC-1271 path: the logic has none; the only accepted signer is address(this) (lines 201, 246).
- Ruled out: the address not in use: its delegate nonce is 3 at the block, so three signed approvals ran; it holds no ETH and the tool found no tokens.
- Ruled out: the 12 other addresses running this logic are their own rows; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 13 -> 12, every account on the delegate at block 26,438,999 (#3670).
