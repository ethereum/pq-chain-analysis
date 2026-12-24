---
id: contract-2538029d-own-signature-only-exit
format: 2
title: AcrossBridgeEscrow recovery key must act before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the committed recovery account moves to real code that answers no ERC-1271 first.
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2538029d7f24276682dab5ea1e540286b421a599"
  name: "AcrossBridgeEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x49e5a38c822e22222d1c7a7445e73b33b484eff6#code
  proxy_of: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  copies: 19
  family: "0x1ba716e574d89cb182a923d25e11f606022b3f8415d118003608ed8fc7f5415f"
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
action: Recover the escrow's balance with its recovery signature before the recovery account takes real code that
  answers no ERC-1271.
evidence_level: source
checks:
- id: clone
  bytecode: "0x2538029d7f24276682dab5ea1e540286b421a599"
  has: "7349e5a38c822e22222d1c7a7445e73b33b484eff65af4"
  says: the account is a clone with no stored implementation slot, delegating every call to the fixed
    AcrossBridgeEscrow address in its own code
  for: [proxy_of, name, what, upgradeable]
- id: name-src
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/bridge_on_withdraw_feature/AcrossBridgeEscrow.sol
  line: 11
  has: "contract AcrossBridgeEscrow is EscrowBase {"
  says: the implementation is AcrossBridgeEscrow
  for: [name]
- id: initialized
  call: "0x2538029d7f24276682dab5ea1e540286b421a599"
  fn: destinationChainId()(uint256)
  is: 56
  says: the clone is initialized, with immutable args decoded as a live bridge destination
  for: [what]
- id: recoverycommitment
  call: "0x2538029d7f24276682dab5ea1e540286b421a599"
  fn: recoveryCommitment()(bytes32)
  is: "0x000538c0c1285f67ea8fc0e186e3bb2598e5ee4f0c149f9f7005a2099bd08d2a"
  says: the escrow stores a commitment to the recovery account, fixed in the clone's immutable args
  for: [what, evidence-1]
- id: recover-fn
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/EscrowBase.sol
  line: 36
  has: "function recoverERC20("
  says: recoverERC20 lets anyone submit a recovery, naming the recovery account and its signature
  for: [what, evidence-1]
- id: recover-digest
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/EscrowBase.sol
  line: 88
  has: "RecoveryAuthLib.authorize(_recoveryCommitment(), _recoverySalt, _account, _digest, _signature, _deadline);"
  says: a recovery is authorized by RecoveryAuthLib against the stored commitment
  for: [what, evidence-1]
- id: commitment-check
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/RecoveryAuthLib.sol
  line: 24
  has: "RecoveryCommitmentLib.deriveRecoveryCommitment(_recoverySalt, _account) == _recoveryCommitment,"
  says: the named account must hash, with the salt, to the stored commitment
  for: [what, evidence-1]
- id: sig-check
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/RecoveryAuthLib.sol
  lines: [31, 36]
  has: "if (_account.code.length == 0) {"
  says: the named account's signature is checked by ECDSA if it has no code, else through ERC-1271
  for: [what, evidence-1, action, evidence-2]
- id: no-onlyfactory
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/EscrowBase.sol
  line: 25
  has: "modifier onlyFactory() {"
  says: only execute() is restricted to the factory; recovery has no such restriction and no admin
  for: [notes]
- id: usednonce
  call: "0x2538029d7f24276682dab5ea1e540286b421a599"
  fn: usedNonces(bytes32)(bool)
  args: ["0x18615a8affe9a584a845ae728d7e0724dd11b37f731f4f70d099f86624dc2abf"]
  is: false
  says: the clone's recovery nonce has not been used
  for: [notes]
- id: depositor-doc
  source: "0x49e5a38c822e22222d1c7a7445e73b33b484eff6"
  file: src/periphery/bridge_on_withdraw_feature/AcrossBridgeEscrow.sol
  lines: [99, 100]
  has: "and the user recovers it with recoverERC20."
  says: the implementation's own comment names the escrow's user, the depositor, as who calls recoverERC20
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: recoverERC20/ETH need the committed account's signature, ECDSA or ERC-1271 (RecoveryAuthLib 31-36); the source names the depositor (99-100); checks ok."
  claims: "5de70c0113936286de43101392e85d848860f9c78b10af701466e83657f9aa06"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x49e5a38c, verified on Sourcify or Blockscout (#1114)"
  claims: "578c1f00c182ff99358b07888cf392c1c5748eecced5705ee4ea8bc697090575"
- who: "skylenet:T-01a2a539-a197-7707-a85c-246592eaa32d, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: recoverERC20 and recoverETH check no caller (EscrowBase.sol l.36-70), and the source names the user as who recovers (AcrossBridgeEscrow.sol l.99-100), so the recovery account's holder sends the recovery itself; once that account has code the escrow asks it through ERC-1271 (RecoveryAuthLib.sol l.31-36), so the holder's own wallet code answers, as it would vouch."
related: []
---

## What happens

This AcrossBridgeEscrow clone holds a depositor's bridge funds. If the bridge deposit never executes, only a
signature from the escrow's committed recovery account releases them; nothing else reaches them. If that account
takes real code answering no ERC-1271, the funds stay locked.

## Evidence

- [recoverERC20 and recoverETH](https://sourcify.dev/#/lookup/0x49e5a38c822e22222d1c7a7445e73b33b484eff6) pay out only to a signature from the account committed to at deployment.
- [RecoveryAuthLib.isValidSignature](https://sourcify.dev/#/lookup/0x49e5a38c822e22222d1c7a7445e73b33b484eff6) checks that account by ECDSA if it has no code, else through ERC-1271.

## Reviewer notes

### Mechanism

The address is a 333-byte clone with immutable args that delegates to AcrossBridgeEscrow `0x49e5a38c`, verified on
Sourcify. Its clone args fix a recoveryCommitment, read back as `0x000538c0…`. recoverERC20 and recoverETH
(EscrowBase.sol lines 36 and 54, inherited unchanged from EscrowBase) take a caller-supplied `_recoverySalt` and
`_account`, derive a digest over the escrow, the target and the asset, and call `_authorizeRecovery`, which calls
RecoveryAuthLib.authorize (line 88). RecoveryAuthLib first checks that `_account` hashed with the salt reproduces
the stored commitment (RecoveryAuthLib.sol line 24), then checks the signature against that same `_account`: ECDSA
if it has no code, else ERC-1271 with the full digest and signature (lines 31-36). Under EIP-8151 an `_account`
with real code that answers no ERC-1271 can never pass this check again. Only `execute()` is restricted to the
escrow's factory (EscrowBase.sol line 25); recovery has no such restriction and no admin override, so once the
recovery account's signature stops working, nothing else in the contract reaches the balance.

### Checks

- Header facts at block 26,590,000; 19 clones of the post-snapshot proxy rows (#524) run this implementation, none
  holding priced value today; this is the family's first row (no account of the family holds value at the block).
  Its recovery account is never named in storage, only committed to by a salted hash, so no owner-code or owner-nonce
  check can read it before a recovery is invoked.
- The clone's recovery nonce is unused, consistent with a balance of zero (either never funded, or already swept by
  a successful execute()).
- Ruled out: a fixed gas: the recovery signature check runs with no gas limit set by the code.
- Ruled out: a direct call that gets the same funds out: execute() is restricted to the factory and pays a bridge
  recipient fixed at deployment, not the depositor; only recoverERC20/recoverETH release the balance to an address
  the caller names, and both need the recovery signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #555, family F23 of the post-snapshot proxy rows).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-23: #4943: covered by the amended EIP-8151, moved to fixed/.
