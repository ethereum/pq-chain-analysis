---
id: proxy-d54f502e-rotate-signer-before-migrating
format: 2
title: 'dYdX StarkEx: user admins must rotate before taking real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a user admin moves its account to real code; the governance vote that would add
  a replacement hasn't run in three years.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xd54f502e184b6b739d7d27a6410a67dc462d69c8#code
  copies: 1
value:
  usd: 453743
  basis: held
activity: {}
impact: liveness
action: Keep the user admin's account an EOA, or behind an EIP-7702 delegation, or have dYdX governance vote in a
  replacement first.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: Users.sol
  lines:
  - 104
  - 105
  has: isUserAdmin(signer), "INVALID_SIGNATURE");
  says: registerUser recovers the signature with ecrecover and requires a user admin as signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nofreeze
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: Users.sol
  line: 83
  has: function registerUser(address ethKey, uint256 starkKey, bytes calldata signature) public override {
  says: registerUser has no notFrozen guard, so it works while frozen
  for:
  - what
- id: tradeb
  source: '0xc43f5526124877f9125e3b48101dca6d7c6b4ea3'
  file: ForcedTrades.sol
  lines:
  - 192
  - 194
  has: require(signer == getEthKey(starkKeyB), "INVALID_SIGNATURE");
  says: a forced trade needs party B's own ECDSA signature
  for:
  - what
- id: tradefrozen
  source: '0xc43f5526124877f9125e3b48101dca6d7c6b4ea3'
  file: ForcedTrades.sol
  line: 60
  has: external notFrozen()
  says: forced trades revert while frozen
  for:
  - what
- id: sub2
  storage: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  slot: '0x8a1ea6ccfdf9f988bdc16303c81231f9b192785454b34880c28e5c30362354c5'
  is: '0x0000000000000000000000003fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  says: the user registration code runs in subcontract 2
  for:
  - what
- id: sub4
  storage: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  slot: '0x2eca6469c5988648711d819e241e59ec9e94a879e5d491ce337260f9e7541412'
  is: '0x000000000000000000000000c43f5526124877f9125e3b48101dca6d7c6b4ea3'
  says: the forced actions code runs in subcontract 4
  for:
  - what
- id: frozen
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: isFrozen()(bool)
  is: true
  says: the exchange is frozen at the block
  for:
  - what
- id: unregistered
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: KeyGetters.sol
  lines:
  - 26
  - 30
  has: require(ethKey != address(0x0), "USER_UNREGISTERED");
  says: withdraw calls getEthKey, which reverts for a Stark key never registered
  for:
  - evidence-2
  - what
- id: useradmin-live
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: isUserAdmin(address)(bool)
  args:
  - "0xa061d096f156ceff748a55e28b317bd26cd0a2a5"
  is: true
  says: the one user admin at the block
  for:
  - what
  - justification
  - notes
- id: useradmin-code
  code: "0xa061d096f156ceff748a55e28b317bd26cd0a2a5"
  is: empty
  says: the user admin's account has no code
  for:
  - what
  - justification
  - notes
- id: useradmin-nonce
  nonce: "0xa061d096f156ceff748a55e28b317bd26cd0a2a5"
  is: 0
  says: that account has never sent a transaction
  for:
  - notes
- id: registeruseradmin
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: Users.sol
  line: 69
  has: function registerUserAdmin(address newAdmin) external onlyGovernance() {
  says: adding a user admin needs the main contract's governance, onlyGovernance
  for:
  - action
  - justification
  - notes
- id: governor-1
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: mainIsGovernor(address)(bool)
  args:
  - "0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae"
  is: true
  says: dYdX's PriorityExecutor holds the main governance role
  for:
  - justification
  - notes
- id: governor-2
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: mainIsGovernor(address)(bool)
  args:
  - "0x0db9b3f7dd83e29c9bece8e5e1089ba4369e694a"
  is: true
  says: a contract PriorityExecutor owns also holds it
  for:
  - notes
- id: governor-3
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: mainIsGovernor(address)(bool)
  args:
  - "0xfcaac0f14dea11ede11afcb875f29130e1ad5ec0"
  is: true
  says: and a second one PriorityExecutor owns
  for:
  - notes
- id: helper-1-owner
  call: "0x0db9b3f7dd83e29c9bece8e5e1089ba4369e694a"
  fn: owner()(address)
  is: "0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae"
  says: PriorityExecutor owns the first helper
  for:
  - notes
- id: helper-2-owner
  call: "0xfcaac0f14dea11ede11afcb875f29130e1ad5ec0"
  fn: owner()(address)
  is: "0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae"
  says: and the second
  for:
  - notes
- id: executor-admin
  call: "0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae"
  fn: getAdmin()(address)
  is: "0x7e9b1672616ff6d6629ef2879419aae79a9018d2"
  says: dYdX's DydxGovernor is PriorityExecutor's admin
  for:
  - justification
  - notes
- id: proposal-count
  call: "0x7e9b1672616ff6d6629ef2879419aae79a9018d2"
  fn: getProposalsCount()(uint256)
  is: 17
  says: DydxGovernor has had 17 proposals, numbered 0 to 16
  for:
  - what
  - justification
  - notes
- id: last-proposal
  call: "0x7e9b1672616ff6d6629ef2879419aae79a9018d2"
  fn: getProposalState(uint256)(uint8)
  args:
  - 16
  is: 7
  says: the last of them was executed
  for:
  - what
  - justification
  - notes
- id: last-proposal-tx
  tx: "0x311ad16a59e2d62bc8c610bd8c2d47d3f26e552c5bab68838b7486698f9a137b"
  to: "0x7e9b1672616ff6d6629ef2879419aae79a9018d2"
  ok: true
  says: it was executed in block 18,613,180, in November 2023
  for:
  - what
  - justification
  - notes
- id: add-admin
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  data: '0xf3e0c3fb00000000000000000000000000000000000000000000000000000000000000bb'
  from: '0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae'
  is: "0x"
  says: dYdX's PriorityExecutor can add a user admin on the frozen exchange
  for:
  - what
  - justification
  - action
  - notes
- id: add-admin-other
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  data: '0xf3e0c3fb00000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x9999999999999999999999999999999999999999'
  reverts_with: ONLY_GOVERNANCE
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d54f502e-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dYdX StarkPerpetual (frozen at the block): linking a Stark key to an Ethereum address needs a user
    admin''s ECDSA signature (registerUser), and withdraw needs that link, so a user never registered depends on
    a user admin whose account has no code. INFORMATIONAL PQ-17 (candidate: whether a live governor can add a user
    admin is open). Corrected per the refuter (frozen state; registration); a second round agreed.'
related: []
---

## What happens

Linking a Stark key to an Ethereum address needs a user admin's ECDSA signature, even while frozen. A user admin with real code can no longer sign; an unregistered key can then never withdraw. Forced trades already revert while frozen. Governance can add a replacement, but hasn't voted since 2023.

## Evidence

- [registerUser](https://etherscan.io/address/0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545#code) recovers the signature with ecrecover and requires a user admin.
- [getEthKey](https://etherscan.io/address/0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545#code) reverts for a Stark key never registered, so withdraw needs registration first.

## Reviewer notes

### Mechanism

The proxy delegates to a dispatcher whose subcontract 2 (Users.sol) holds registerUser: it recovers a 65-byte signature over "UserRegistration:", ethKey, starkKey with ecrecover and requires isUserAdmin(signer) (lines 104-105); it has no notFrozen guard. withdraw calls getEthKey(starkKey), which reverts USER_UNREGISTERED if the key was never linked (KeyGetters.sol lines 26-30), so registration is the only route to a first withdrawal. Subcontract 4 (ForcedTrades.sol) checks party B's ECDSA signature against B's registered eth key (lines 192-194), but forcedTradeRequest is notFrozen (line 60) and the exchange is frozen at the block. registerUserAdmin (Users.sol, line 69) is onlyGovernance, the main contract's role (mainIsGovernor): three addresses hold it, dYdX's PriorityExecutor and two contracts it owns, all driven by DydxGovernor (PriorityExecutor's admin), where token holders propose and vote directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user admin with code: registerUser has none (lines 83-105).
- Ruled out: Stark-curve signatures: not affected by the change.
- The replacement path: DydxGovernor's 17 proposals are all settled (2 of 17 not executed: one canceled, one failed); the last executed one ran in block 18,613,180, November 2023, three years before the block.
- PriorityExecutor adds a user admin on the frozen exchange at the block; a stranger is refused ONLY_GOVERNANCE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132: isUserAdmin/isGovernor are single-address queries, no enumeration; the
  holder question still needs a log scan. Holds.
- 2026-12-29: parithosh's reading on pr://6273 (`What happens` and the justification said "no live governor was
  found"; wrong): the log scan the question asked for is done. One user admin, added at deployment, no code, never
  sent a transaction. Three addresses hold the main contract's governance role (`registerUserAdmin`'s gate): dYdX's
  PriorityExecutor and two contracts it owns, driven by DydxGovernor; token holders propose and vote there directly.
  DydxGovernor's last executed proposal (of 17) ran in block 18,613,180, November 2023 — a replacement needs a vote
  nobody has run since. Question closed.
- 2026-12-29: parithosh's second reading on pr://6273: the text held, but `useradmin-live` asked the subcontract
  instead of the exchange, and `last-proposal` didn't decode. Fixed both, and added the check his third point asked
  for (PriorityExecutor adds a user admin on the frozen exchange; a stranger is refused).
