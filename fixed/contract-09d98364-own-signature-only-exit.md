---
id: contract-09d98364-own-signature-only-exit
format: 2
title: SkyEscrow recovery locks if its recovery account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the recovery account moves to real code answering no ERC-1271; the route itself still runs.
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x09d983640f809382f6fa9025a18c15564306251e"
  name: "SkyEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b#code
  proxy_of: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  copies: 11
  family: "0x45f4c3d2642046d34b4e8b5ad88a7f0e9a700e691aefea097f1c639a2ead55b6"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Recover any token the route cannot move with the recovery signature before the recovery account takes real
  code that answers no ERC-1271.
evidence_level: source
checks:
- id: clone
  bytecode: "0x09d983640f809382f6fa9025a18c15564306251e"
  has: "73b61d97faf96ec8de617aaf54f4764d01cfd25b8b5af4"
  says: the account is a clone with no stored implementation slot, delegating every call to the fixed SkyEscrow
    address in its own code
  for: [proxy_of, name, what, upgradeable]
- id: name-src
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  line: 14
  has: "contract SkyEscrow is EscrowBase {"
  says: the implementation is SkyEscrow
  for: [name]
- id: route
  call: "0x09d983640f809382f6fa9025a18c15564306251e"
  fn: route()(uint8)
  is: 1
  says: the clone is initialized, with immutable args decoded as a live unstake route
  for: [what]
- id: execute-factory
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  line: 87
  has: "function execute(address _tipRecipient) external override onlyFactory {"
  says: the route runs through execute, which only the factory can call
  for: [what, evidence-2]
- id: execute-redeems
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  lines: [92, 94]
  has: "uint256 usdsAmount = SUSDS.redeem(shares, address(this), address(this));"
  says: on the unstake route, execute redeems every sUSDS share the escrow holds
  for: [what, evidence-2, notes]
- id: execute-pays
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  line: 118
  has: "DAI_PORTAL.deposit(args.recipientCommitment, daiAmount);"
  says: execute then deposits the DAI to the recipient's commitment in the portal
  for: [what, evidence-2]
- id: recover-erc20
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/EscrowBase.sol
  line: 50
  has: "IERC20(_token).safeTransfer(_target, balance);"
  says: recoverERC20 sends the escrow's whole balance of any token to the target the recovery signs for
  for: [what, evidence-1, action]
- id: recoverycommitment
  call: "0x09d983640f809382f6fa9025a18c15564306251e"
  fn: recoveryCommitment()(bytes32)
  is: "0x00366a3bc27cf4ab92a1639f903b5063c95ea70f7ed22f00375edfd30ce90d38"
  says: the escrow stores a commitment to the recovery account, fixed in the clone's immutable args
  for: [what, evidence-1]
- id: recipient-doc
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  lines: [125, 126]
  has: "withdrawal in shares instead. The escrow then holds the shares until the recipient recovers them, or a later run"
  says: the implementation's own comment names the recipient, the escrow's user, as who recovers the held shares
  for: [what, justification]
- id: recover-digest
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/EscrowBase.sol
  line: 88
  has: "RecoveryAuthLib.authorize(_recoveryCommitment(), _recoverySalt, _account, _digest, _signature, _deadline);"
  says: a recovery is authorized by RecoveryAuthLib against the stored commitment
  for: [what, evidence-1]
- id: commitment-check
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/RecoveryAuthLib.sol
  line: 24
  has: "RecoveryCommitmentLib.deriveRecoveryCommitment(_recoverySalt, _account) == _recoveryCommitment,"
  says: the named account must hash, with the salt, to the stored commitment
  for: [what, evidence-1]
- id: sig-check
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/RecoveryAuthLib.sol
  lines: [31, 36]
  has: "if (_account.code.length == 0) {"
  says: the named account's signature is checked by ECDSA if it has no code, else through ERC-1271
  for: [what, evidence-1, evidence-3, action]
- id: no-onlyfactory
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/EscrowBase.sol
  line: 25
  has: "modifier onlyFactory() {"
  says: only execute() is restricted to the factory; withdrawInShares has no such restriction and no admin
  for: [notes]
- id: usednonce
  call: "0x09d983640f809382f6fa9025a18c15564306251e"
  fn: usedNonces(bytes32)(bool)
  args: ["0x8071aa010a5c198adb897d68313fee631fdd93cea00f22fb0f74c5322d308d53"]
  is: false
  says: the clone's recovery nonce has not been used
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovery is authorized only by the committed account (RecoveryAuthLib 24, 31-36: ECDSA if no code, else ERC-1271); held shares are redeemed by the factory route."
  claims: "125a9a5ab3a1a174d0090e5d9fd8c423732855ecbf497e9896d4be9d420fb452"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xb61d97fa, verified on Sourcify or Blockscout (#1114)"
  claims: "1cac77518ddce9c239b25d50b66593e8441de4d79c0b9f4f49d3c735e2190369"
- who: "skylenet:T-01a2a539-a197-7707-a85c-246592eaa32d, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: recoverERC20 and recoverETH check no caller (EscrowBase.sol l.36-70), and the source names the recipient as who recovers (SkyEscrow.sol l.125-126), so the recovery account's holder sends the recovery itself; once that account has code the escrow asks it through ERC-1271 (RecoveryAuthLib.sol l.31-36), so the holder's own wallet code answers, as it would vouch."
related: []
---

## What happens

This SkyEscrow clone moves a recipient's withdrawal along a fixed route that its factory runs. What the route cannot
move, such as a wrong token sent here, leaves only by a recovery signed by a committed account. If that account takes
real code that answers no ERC-1271, it stays locked.

## Evidence

- [recoverERC20](https://sourcify.dev/#/lookup/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b) sends any token the escrow holds to a target the committed recovery account signs for.
- [execute](https://sourcify.dev/#/lookup/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b), run by the factory on the unstake route, redeems the sUSDS shares the escrow holds and pays the recipient's commitment.
- [RecoveryAuthLib](https://sourcify.dev/#/lookup/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b) checks the named account by ECDSA if it has no code, else through ERC-1271.

## Reviewer notes

### Mechanism

The address is a 205-byte clone with immutable args that delegates to SkyEscrow `0xb61d97fa`, verified on Sourcify,
which reuses the same EscrowBase recovery mechanism as the SwapEscrow and AcrossBridgeEscrow families. Its clone
args decode to the unstake route with a recoveryCommitment read back as `0x00366a3b…`. The implementation's own
comment on withdrawInShares (SkyEscrow.sol lines 125-126) says the escrow holds shares "until the recipient recovers
them, or a later run redeems them": a later execute() on the unstake route (line 87, factory only) redeems every share
the escrow holds (lines 92-94) and deposits the DAI to the recipient's commitment in the portal (line 118), so held
shares do not lock. Recovery (recoverERC20 and recoverETH, EscrowBase.sol lines 36 and 54, and withdrawInShares) calls
_authorizeRecovery (EscrowBase.sol line 88), which calls RecoveryAuthLib.authorize. RecoveryAuthLib first checks
that the caller-supplied `_account` hashed with a salt reproduces the stored commitment (RecoveryAuthLib.sol line
24), then checks the signature against that same `_account`: ECDSA if it has no code, else ERC-1271 with the full
digest and signature (lines 31-36). Under EIP-8151 an `_account` with real code that answers no ERC-1271 can never
pass this check again, and nothing else moves a token the route does not handle or settles a withdrawal in shares.

### Checks

- Header facts at block 26,590,000; 11 clones of the post-snapshot proxy rows (#524) run this implementation, none
  holding priced value today; this is the family's first row (no account of the family holds value at the block).
  Every clone shares the one SkyEscrow implementation and its EscrowBase recovery mechanism, so the family is
  uniform in how recovery works, though each clone's own commitment, route and nonce differ in its immutable args.
- The clone's recovery nonce is unused; it holds no DAI, consistent with either a normal stake/unstake already
  executed, or a deposit never made.
- Ruled out: a fixed gas: the recovery signature check runs with no gas limit set by the code.
- Ruled out: held shares locking: a later execute() on the unstake route redeems them for the recipient (lines
  92-94, 118). Ruled out: another way to move a token the route does not handle: only recoverERC20 and recoverETH
  send one, both need the recovery signature, and execute() is factory-only and moves only the route's assets.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #556, family F32 of the post-snapshot proxy rows).
- 2026-12-09: corrected on integration: a later run of the unstake route redeems held shares, so only what the route
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
  cannot move locks; title, justification, What happens and Evidence rewritten.
- 2026-12-23: #4943: covered by the amended EIP-8151, moved to fixed/.
