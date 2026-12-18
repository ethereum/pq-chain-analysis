---
id: proxy-e53a6ed8-fixed-signer
format: 2
title: 'ApeX USDT StarkEx: party B''s registered key can never be replaced'
status: confirmed
severity: INFORMATIONAL
justification: Breaks once party B's account takes real code; B's registered Ethereum key can never be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b#code
  copies: 1
value:
  usd: 214432
  basis: held
activity: {}
impact: liveness
action: Keep this Stark key's registered account an EOA, or behind an EIP-7702 delegation, since it cannot register
  a replacement.
evidence_level: source
checks:
- id: ecdsa
  source: '0x229bbdf97ebc4993efe1433c0ae4a0be79a4fe21'
  file: ForcedTrades.sol
  lines:
  - 191
  - 195
  has: require(signer == starkKeyBOwner, "INVALID_SIGNATURE");
  says: a forced trade recovers party B's signature with ecrecover and requires B's registered Ethereum key
  for:
  - evidence-1
  - justification
  - what
- id: tradefrozen
  source: '0x229bbdf97ebc4993efe1433c0ae4a0be79a4fe21'
  file: ForcedTrades.sol
  line: 60
  has: external notFrozen onlyKeyOwner(starkKeyA)
  says: party A sends the request itself, and it reverts while frozen
  for:
  - what
- id: fw
  source: '0x229bbdf97ebc4993efe1433c0ae4a0be79a4fe21'
  file: ForcedWithdrawals.sol
  line: 37
  has: external notFrozen onlyKeyOwner(starkKey)
  says: a forced withdrawal is a direct call by the key owner, with no signature
  for:
  - notes
- id: withdraw
  source: '0x3f3a131cab7eb5b4eae9497bebb9e06be80f2809'
  file: Withdrawals.sol
  line: 123
  has: function withdraw(uint256 ownerKey, uint256 assetType) external {
  says: withdraw pays out pending funds with no signature
  for:
  - what
- id: sub4
  storage: '0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b'
  slot: '0x2eca6469c5988648711d819e241e59ec9e94a879e5d491ce337260f9e7541412'
  is: '0x000000000000000000000000229bbdf97ebc4993efe1433c0ae4a0be79a4fe21'
  says: the forced actions code runs in subcontract 4
  for:
  - what
- id: sub2
  storage: '0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b'
  slot: '0x8a1ea6ccfdf9f988bdc16303c81231f9b192785454b34880c28e5c30362354c5'
  is: '0x0000000000000000000000003f3a131cab7eb5b4eae9497bebb9e06be80f2809'
  says: the withdrawal code runs in subcontract 2
  for:
  - notes
- id: frozen
  call: '0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b'
  fn: isFrozen()(bool)
  is: true
  says: the exchange is frozen at the block
  for:
  - what
- id: escape
  call: '0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b'
  fn: escape(uint256,uint256,uint256)
  args:
  - 1
  - 1
  - 1
  reverts_with: ESCAPE_LACKS_PROOF
  says: escape is routed and needs only a proof, no signature, to move funds to pending
  for:
  - what
- id: noreplace
  source: '0x229bbdf97ebc4993efe1433c0ae4a0be79a4fe21'
  file: Users.sol
  line: 81
  has: require(ethKeys[starkKey] == ZERO_ADDRESS, "STARK_KEY_UNAVAILABLE");
  says: a Stark key's registered Ethereum address can only ever be set once
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e53a6ed8-4, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/dormancy: the ApeX USDT exchange is frozen at the block and forcedTradeRequest is notFrozen
    (line 60), so no forced trade can be made by anyone today; the path reopens only if governance unfreezes (unFreeze
    is governance-only), and the card must say the forced-trade path is dormant rather than imply it works until
    B migrates (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StarkEx StarkPerpetual (ApeX/edgeX): a forced trade needs party B''s ECDSA signature from the Ethereum
    key B registered once for its Stark key, which nothing can replace; if B''s account takes real code, A can no
    longer force a trade with B. The exchange is frozen at the block, so forced trades already revert (dormant);
    B exits by escape then withdraw. INFORMATIONAL PQ-17, fixed-signer (moved from PQ-16 after PR #117''s verifier).
    The reader corrected the last What sentence per the refuter''s latest objection (the dormant forced-trade path).'
related: []
---

## What happens

A forced trade needs party B's ECDSA signature from the Ethereum key B registered for its Stark key. That key can never be replaced; if B's account takes real code, A can no longer force a trade with B. The exchange is frozen, so forced trades revert today (dormant); B exits by escape then withdraw.

## Evidence

- [validatePartyBSignature](https://etherscan.io/address/0x229bbdf97ebc4993efe1433c0ae4a0be79a4fe21#code) recovers B's signature with ecrecover and compares it with B's registered key.

## Reviewer notes

### Mechanism

The proxy delegates to a dispatcher; subcontract 4 (ForcedTrades.sol) has forcedTradeRequest, sent by party A (notFrozen onlyKeyOwner(starkKeyA), line 60), which calls validatePartyBSignature: ecrecover over the action hash and expiry, compared with getEthKey(starkKeyB) (lines 191-195). registerEthAddress sets ethKeys[starkKey] only once (require ZERO_ADDRESS, line 81); no function overwrites it. The exchange is frozen at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: registration: registerEthAddress checks a Stark-curve signature, not ecrecover.
- Ruled out: an ERC-1271 path for party B: none.
- Ruled out: forced withdrawal as a current exit: notFrozen, reverts while frozen (fw check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
