---
id: proxy-d54f502e-rotate-signer-before-migrating
format: 2
title: 'dYdX StarkEx: user admins must rotate before taking real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a user admin moves its account to real code; no live governor was found to add
  a replacement.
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
action: Keep each user admin's account an EOA, or behind an EIP-7702 delegation, instead of moving it to real code.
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

Linking a Stark key to an Ethereum address needs a user admin's ECDSA signature, even while frozen. A user admin with real code can no longer sign; an unregistered key can then never withdraw. Forced trades, needing party B's signature, already revert while frozen; no live governor was found.

## Evidence

- [registerUser](https://etherscan.io/address/0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545#code) recovers the signature with ecrecover and requires a user admin.
- [getEthKey](https://etherscan.io/address/0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545#code) reverts for a Stark key never registered, so withdraw needs registration first.

## Reviewer notes

### Mechanism

The proxy delegates to a dispatcher whose subcontract 2 (Users.sol) holds registerUser: it recovers a 65-byte signature over "UserRegistration:", ethKey, starkKey with ecrecover and requires isUserAdmin(signer) (lines 104-105); it has no notFrozen guard. withdraw calls getEthKey(starkKey), which reverts USER_UNREGISTERED if the key was never linked (KeyGetters.sol lines 26-30), so registration is the only route to a first withdrawal. Subcontract 4 (ForcedTrades.sol) checks party B's ECDSA signature against B's registered eth key (lines 192-194), but forcedTradeRequest is notFrozen (line 60) and the exchange is frozen at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user admin with code: registerUser has none (lines 83-105).
- Ruled out: Stark-curve signatures: not affected by the change.

### Questions

- Which addresses are user admins and governors at the block (LogUserAdminAdded/Removed, governance nomination logs), and is any a live key?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132: isUserAdmin/isGovernor are single-address queries, no enumeration; the
  holder question still needs a log scan. Holds.
