---
id: pokeraidhookv2-b1160236-signed-shortcut-lost
format: 2
title: PokeRaid players can get raid credit by a direct call, no signature needed
status: confirmed
severity: INFORMATIONAL
justification: A player can skip the signed proof entirely by calling PokeRouter.attackWithETH directly for the
  same credit.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  name: PokeRaidHookV2
  code: verified
  code_url: https://etherscan.io/address/0xb1160236017bbc3fe961957a785e24efd808c0cc#code
  copies: 2
  family: 50ec7f1f4326388a5710eb1c24f7366e
  upgradeable: 'no'
  admin: '0x4ff8a2b91be16b6f6217eb2931124747b770fa0a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
evidence_level: source
checks:
- id: own-sig
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/MonsterRaidV4HookV2.sol
  lines:
  - 999
  - 1002
  has: if (recovered != proof.user) {
  says: the generic router's path requires the recovered address to equal the proof's own user field
  for:
  - justification
  - what
- id: router-gate
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/MonsterRaidV4HookV2.sol
  lines:
  - 491
  - 492
  has: if (_isAuthorizedRouteSender(sender) && routerAssistedPrototypeEnabled) {
  says: the authorized router's swaps run the signed attribution path
  for:
  - what
- id: direct-call
  source: '0xb467cecfde94b40106c326f3bc6931c4d4dbf05d'
  file: contracts/PokeRouter.sol
  line: 166
  has: function attackWithETH(uint256 minPonkOut, uint256 deadline) external payable nonReentrant returns (BalanceDelta
    delta) {
  says: attackWithETH is a plain external function, open to any caller
  for:
  - evidence-1
  - justification
  - what
- id: prep-call
  source: '0xb467cecfde94b40106c326f3bc6931c4d4dbf05d'
  file: contracts/PokeRouter.sol
  lines:
  - 196
  - 197
  has: hook.prepareAttackContext(
  says: PokeRouter credits msg.sender directly, with no signature
  for:
  - evidence-1
  - justification
  - what
- id: trusted-match
  call: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  fn: trustedAttackRouter()(address)
  is: '0xb467cecfde94b40106c326f3bc6931c4d4dbf05d'
  says: PokeRouter is the configured trusted attack router
  for:
  - justification
  - what
- id: credit
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/PokeRaidCore.sol
  lines:
  - 540
  - 541
  has: userDamage[raidId][user] += creditedDamage;
  says: the credited damage is recorded against the attributed user either way
  for:
  - whose
- id: trophy
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/PokeRaidCore.sol
  line: 280
  has: function getTopWarriors(uint256 raidId) external view returns (TopWarrior[3] memory) {
  says: credited damage ranks players toward a trophy
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1160236-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PokeRaidHookV2: the signed hookData path (through the generic authorized router) checks the proof''s
    user, but the trusted PokeRouter''s unrestricted attack and sell functions credit msg.sender with the same damage
    write and no signature, for contract callers too, so a migrated player loses only the signed path. Moved to
    signed-shortcut-lost (PQ-19), INFORMATIONAL, after PR #108''s verifier showed the router credit (superseding
    the PQ-16 reading). A second refuter round agreed.'
related: []
---

## What happens

Swapping through the generic authorized router only credits raid damage if hookData carries a proof signed by that same player. PokeRouter, the trusted attack router, lets any account call attackWithETH directly for the same credit, no signature at all.

## Evidence

- [attackWithETH](https://repo.sourcify.dev/contracts/full_match/1/0xb467ceCFdE94b40106c326f3bc6931c4D4dBF05d/) calls prepareAttackContext(msg.sender) with no signature before swapping.

## Reviewer notes

### Mechanism

_resolveAuthenticatedUser (MonsterRaidV4HookV2.sol lines 965-1006) credits raid damage for a swap routed through the generic authorizedRouter only if an attribution proof's ECDSA recovery equals the proof's own user field (lines 999-1002); this is the path my earlier draft on this row described as locked once a player's account takes real code. PokeRouter (the trustedAttackRouter configured on the hook) exposes attackWithETH, attackWithWETH and sellPokeForETH as plain external functions with no access control (attackWithETH signature at line 166). Each calls hook.prepareAttackContext(msg.sender, expectedPoolId, SwapKind, flag) directly (lines 196-197, mirrored at 269-270 and 341-342) when the raid is active, then performs the Uniswap v4 swap itself; prepareAttackContext (MonsterRaidV4HookV2.sol line 373) only requires msg.sender == trustedAttackRouter, which PokeRouter is (hook.trustedAttackRouter() reads PokeRouter's own address; _validatePublicAttackRoute, line 425, checks the reverse). No ECDSA recovery, and so no real-code check, happens on this path: any account, with or without real code, gets the same userDamage credit (PokeRaidCore.sol line 540) by calling PokeRouter directly. Both paths are gated the same way by hook.routerAssistedPrototypeEnabled() (true at the block) and core.isRaidActive() (false at the block, dormant; the owner, a live EIP-7702 account, can restart a raid).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed signer (PQ-17) or a locked right (PQ-16): a player who loses the signed hookData path still gets the identical credit through PokeRouter's direct call, so nothing locks (patterns.md step 3, PQ-19).
- Ruled out: a restriction on PokeRouter's direct call: attackWithETH/attackWithWETH/sellPokeForETH have no onlyOwner, no role check and no tx.origin comparison in the bytecode (no ORIGIN opcode in the runtime); a contract account can call them like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
