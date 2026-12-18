---
id: contract-0970f44d-wallets-fixed-signers
format: 2
title: Ownbit wallet locks its ETH only once all three owners take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once all three owners take real code; one owner's signature already suffices now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  code: decompiled
  code_url: code/0x9d979363b27d96bd9e6bf0ce1269e2db5181a86d0dd0fd7df25e84ed01374639.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before all three owners take real code, spend the ETH to an address that accepts a plain 2,300-gas transfer,
  like an EOA.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  has: 63ffffffff168063011736721461012657806302fb0c5e146101db5780631398a5f6146101e55780635f43e63f146102105780636ad688261461023b57806385b2566a14610292578063a0e67e2b14610327578063b7d5e56414610393578063c6a2a9f114610440578063d74f8edd1461046b578063f3acb25814
  says: the dispatcher lists eleven selectors; none sets or replaces an owner or the threshold
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  has: 60206040516020810390808403906000865af115
  says: spend recovers each signature with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: transfer2300
  bytecode: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  has: 6108fc889081150290604051600060405180830381858888f1
  says: the ETH payout forwards a fixed 2,300 gas (0x08fc), the .transfer() stipend
  for:
  - action
  - what
- id: no1271
  bytecode: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: owners
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: getOwners()(address[])
  is:
  - '0x0d4814854c3168ad0a7af740d3c07fc71afd9c75'
  - '0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07'
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  says: the wallet has three owners
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
  - whose
- id: req
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: getRequired()(uint256)
  is: 3
  says: the nominal threshold is three
  for:
  - what
- id: reqinactive
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: getRequiredWithoutInactive()(uint256)
  is: 1
  says: with inactive owners dropped, one signature is needed
  for:
  - action
  - justification
  - what
- id: maxinactive
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: MAX_INACTIVE_BLOCKNUMBER()(uint256)
  is: 300
  says: an owner drops out of the count after 300 inactive blocks
  for:
  - justification
  - what
- id: blk0
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0x0d4814854c3168ad0a7af740d3c07fc71afd9c75'
  is: 11547927
  says: owner 1 last active at block 11,547,927
  for:
  - justification
  - what
- id: blk1
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07'
  is: 11547927
  says: owner 2 last active at block 11,547,927
  for:
  - justification
  - what
- id: blk2
  call: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: 13285062
  says: owner 3 last active at block 13,285,062
  for:
  - justification
  - what
- id: c0
  code: '0x0d4814854c3168ad0a7af740d3c07fc71afd9c75'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: c1
  code: '0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: c2
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: pastspend
  tx: '0x1f0975529f11804858f3120f990fb022ce69c3d58c495db33e2edfbe5c05b93e'
  to: '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  ok: true
  says: a signed spend on this wallet succeeded in the past
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab'
  is: '660000000000000'
  says: the wallet holds 0.00066 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0970f44d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit wallet with an inactivity rule: all three spend variants share one ecrecover
    site; none of 11 selectors sets owners or threshold; active() moves no funds; the ETH exit is a 2,300-gas transfer,
    as the action says. Locks only once all three owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17.
    Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend or spendAny after calling each signing owner''s account first, whose code vouches for that signature; the 2,300-gas transfer pays the destination the owners name in what they sign, and spendAny is a second signed exit, so nothing else locks'
related: []
---

## What happens

This wallet holds 0.00066 ETH and spends only on ECDSA signatures of its three fixed owners; anyone can relay them. No owner has been active for 300 blocks, so one signature suffices now; it locks once all three take real code, paid by a 2,300-gas transfer.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab#code) recovers each signature with the ecrecover precompile and accepts only the three owners fixed at deployment.
- [A past signed spend](https://etherscan.io/tx/0x1f0975529f11804858f3120f990fb022ce69c3d58c495db33e2edfbe5c05b93e) recovered one of the three stored owners.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompiled.sol, used as a lead, backed by the raw bytecode). The dispatcher has 11 selectors: getOwnerBlock, getRequired, spendERC20, active, MAX_INACTIVE_BLOCKNUMBER, getOwnerBlock, spend, getOwners, spendAny, an unidentified view, MAX_OWNER_COUNT and getRequiredWithoutInactive; none adds, removes or replaces an owner, and none changes the threshold. spend (selector 0x85b2566a) loops over the signature arrays, recovers each with the standard ecrecover precompile call (bytecode '60206040516020810390808403906000865af115', matching the classic Solidity ecrecover sequence), and pays the recipient through a fixed 2,300-gas transfer (bytecode contains PUSH2 0x08fc, the .transfer() gas stipend). The number of signatures needed is getRequiredWithoutInactive: owners not active for MAX_INACTIVE_BLOCKNUMBER (300) blocks drop out of the count, down to a minimum of one. getOwners() returns three owners; getRequired() is 3 but getRequiredWithoutInactive() is 1 at the block, since all three owners were last active (via getOwnerBlock) more than 13,000,000 blocks before 26,438,999, well past the 300-block window. All three owners are empty accounts today. The wallet also holds 394 units (0.000394) of USDT, moved through spendERC20 by the same signature check, forwarding full gas to the token's transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (the same act open by a direct call): spend has no caller restriction, but every payout still needs a recovered owner signature, so the wallet locks once all three owners have real code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the runtime.
- Ruled out: a way to replace an owner or the threshold: the full 11-selector dispatcher has no addOwner, removeOwner, replaceOwner or changeRequirement selector; owners are set only at deployment.
- Ruled out: breaks by itself today: the signature check still recovers valid ECDSA signatures; the dossier lists no replays for this address.
- Ruled out: the four addresses recovered in past transactions beyond the three current owners: the extra address (0x1294ed4398d4ea69aa3cdb02a81a3e1dabca426f, one historical recovery) is not returned by getOwners() today and is not relied on for this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
