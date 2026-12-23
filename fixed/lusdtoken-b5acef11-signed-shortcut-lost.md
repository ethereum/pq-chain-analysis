---
id: lusdtoken-b5acef11-signed-shortcut-lost
format: 2
title: LendrUSRE holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; they still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  name: LUSDToken
  project: lendr-network
  code: verified
  code_url: https://etherscan.io/address/0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve with a direct call, not permit, once their accounts take real code; delegated accounts
  keep permit.
evidence_level: source
checks:
- id: recover
  source: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  file: contracts/LUSDToken.sol
  lines:
  - 209
  - 210
  has: 'require(recoveredAddress == owner, ''USDL: invalid signature'');'
  says: permit recovers the signer with ecrecover and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  file: contracts/LUSDToken.sol
  lines:
  - 159
  - 162
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-live
  call: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'USDL: invalid signature'
  says: permit passes its deadline check and reaches the signature check at the block
  for:
  - what
- id: name
  call: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  fn: name()(string)
  is: LendrUSRE
  says: the token's name is LendrUSRE
  for:
  - what
- id: supply
  call: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  fn: totalSupply()(uint256)
  is: 4166360000000000000003
  says: the token has a supply of about 4,166 USRE at the block
  for:
  - notes
- id: team
  source: '0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307'
  file: contracts/LUSDToken.sol
  line: 10
  has: Lendr Network is a decentralized governance-free lending protocol
  says: the verified source names Lendr Network as its protocol
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b5acef11, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1a9c326aed2049537380362f41b4ef1ea12999207acfb47ce5c756ceeb502340"
related: []
---

## What happens

The LendrUSRE token lets a holder grant an allowance with a permit signed by ECDSA, checked against the holder named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve by direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0xb5acef11b4530a0dfe1b5c53d0e3aeac23e6f307#code) requires the ecrecover result to equal the owner named in the call; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (LUSDToken.sol, lines 191-212) requires deadline >= now, builds the EIP-712 digest with the owner's nonce, calls ecrecover and requires the result to equal owner, then calls _approve(owner, spender, amount). There is no ERC-1271 path and no other signature recovery in the contract. approve (lines 159-162) and increaseAllowance/decreaseAllowance set the caller's own allowance with no signature. Guards on the signed path: only the deadline, the nonce and the recovered-address check; there is no pause flag, owner or role. A call to permit with a deadline in the future and a bad signature reaches the recovery and reverts with 'USDL: invalid signature' at the block, so the path is live. The core addresses (trove manager, stability pool, borrower operations) are immutable, and the contract has no owner or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares ecrecover with owner only (line 209-210).
- Ruled out: a closed path: permit with a future deadline reaches the recovery at the block and reverts only on the signature.
- Ruled out: a missing direct path: approve called from an arbitrary address returns true at the block.
- Ruled out: unused code: totalSupply is 4,166.36 USRE at the block, so the token has holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
