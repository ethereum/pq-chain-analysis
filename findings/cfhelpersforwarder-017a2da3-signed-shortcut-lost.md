---
id: cfhelpersforwarder-017a2da3-signed-shortcut-lost
format: 2
title: Cofund relay stops accepting users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; that user can still call the user contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  name: CFHelpersForwarder
  project: cofund
  code: verified
  code_url: https://etherscan.io/address/0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc#code
  copies: 3
  family: 40699ef1fa4f6344fcf3a9db19a91e88
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have users whose accounts take real code call Cofund's user contract directly; this relay stops accepting
  their signatures.
evidence_level: source
checks:
- id: recover
  source: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  file: contracts/CFHelpersForwarder.sol
  line: 63
  has: _hash(req).recover(sig) == req.from
  says: a request counts only if its ECDSA signature recovers to the sender it names
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: admin
  source: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  file: contracts/CFHelpersForwarder.sol
  line: 73
  has: if (!state.isCofundAdmin(msg.sender)) revert UnauthorizedCaller();
  says: only a Cofund admin can submit a relayed request
  for:
  - evidence-1
  - what
- id: forward
  source: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  file: contracts/CFHelpersForwarder.sol
  lines:
  - 78
  - 79
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder calls the target with the signer appended, as ERC-2771
  for:
  - what
- id: zero-revert
  source: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an invalid signature, and recover reverts
  for:
  - justification
  - what
- id: team
  source: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  file: contracts/CFHelpersForwarder.sol
  line: 37
  has: EIP712("Cofund Forwarder", "1")
  says: the verified source names the forwarder Cofund's
  for:
  - project
  - what
- id: trusted
  call: '0xf3426a59bc1ed385421046719ccb52c435fb1447'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  is: true
  says: Cofund's user contract trusts this forwarder at the block
  for:
  - action
  - evidence-3
  - what
- id: direct
  source: '0xf3426a59bc1ed385421046719ccb52c435fb1447'
  file: contracts/CFHelpersUsersv0.sol
  line: 84
  has: if (!isTrustedForwarder(msg.sender) && msg.sender != tx.origin) {
  says: the user contract accepts a call from the forwarder or one the user sends in its own transaction
  for:
  - action
  - evidence-3
  - justification
  - what
- id: fallback
  source: '0xf3426a59bc1ed385421046719ccb52c435fb1447'
  file: '@openzeppelin/contracts/metatx/ERC2771Context.sol'
  line: 61
  has: return super._msgSender();
  says: for a direct call the user contract takes msg.sender as the user
  for:
  - evidence-3
  - justification
  - what
- id: relayed
  tx: '0xac59579c44e0323cb13d8ca31ace5f94383f8e8cf625f972e6d0a1d062a96a28'
  to: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  ok: true
  says: a relayed request through this forwarder succeeded
  for:
  - evidence-2
- id: relayer-admin
  call: '0x82f6d1d8eb17199aa8be0b4a487b741ae5a57196'
  fn: isCofundAdmin(address)(bool)
  args:
  - '0x03b8b84fab041f3086ead24d48727082475ccb73'
  is: true
  says: the account that relayed that transaction is still a Cofund admin at the block
  for:
  - notes
- id: state
  call: '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  fn: state()(address)
  is: '0x82f6d1d8eb17199aa8be0b4a487b741ae5a57196'
  says: the forwarder asks this state contract who is a Cofund admin
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc'
  is: 0
  says: the forwarder holds no ETH; what it moves is the users' own calls
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-017a2da3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cofund forwarder (verified): relays a user''s call only on the user''s ECDSA signature (no ERC-1271),
    submitted by an admin; a user with real code can still call the user contract 0xf3426a59 directly in its own
    transaction (msg.sender == tx.origin). PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (line 73) admin-gated and verify (line 63) ECDSA-only; target CFHelpersUsersv0 trusts it and _enforceEOA (line 84) lets msg.sender == tx.origin call directly"
  claims: "fdc9da549a06f4fc190fc089fe87630078a4e3fafc206f69bd3fe63afa563238"
related: []
---

## What happens

This forwarder relays a user's ECDSA-signed call when a Cofund admin submits it. A user whose account takes real code loses this relay; an EIP-7702 delegation keeps working. The user contract it serves still accepts the same call sent directly by the user.

## Evidence

- [execute](https://etherscan.io/address/0x017a2da3b0a10cdc0c9c0bb3bf55ee3f6e4cd0bc#code) lets only Cofund admins relay, and requires the signature to recover by ECDSA to the request's sender.
- [A user's signed request](https://etherscan.io/tx/0xac59579c44e0323cb13d8ca31ace5f94383f8e8cf625f972e6d0a1d062a96a28) was relayed through this forwarder successfully.
- [The user contract](https://etherscan.io/address/0xf3426a59bc1ed385421046719ccb52c435fb1447#code) trusts this forwarder and also accepts a call sent by the user's own transaction.

## Reviewer notes

### Mechanism

execute (CFHelpersForwarder.sol, lines 68-90) first requires state.isCofundAdmin(msg.sender) (line 73), then verify (lines 57-64): the request's nonce string is unused for req.from and the EIP-712 hash recovers with OpenZeppelin ECDSA.recover to req.from. ECDSA.recover reverts when ecrecover yields address(0) (ECDSA.sol lines 148-150, 173), which is what EIP-8151 returns for a signer with real code. On success it calls req.to with req.from appended (ERC-2771, line 79). The one target seen in use, CFHelpersUsersv0 at 0xf3426a59..., names this forwarder as trusted at the block; its wrappers pass _enforceEOA (line 84) for the forwarder or for msg.sender == tx.origin, and ERC2771Context._msgSender falls back to msg.sender for direct calls (line 61), so a user can send the same call itself. The relayer of the cited transaction is still a Cofund admin at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify (lines 57-64) only recovers with ECDSA.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards the gas it needs; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: an upgrade or setter: the contract has no owner and its state contract is immutable (line 35); nothing in it can be changed.
- Ruled out: the user contract's own admin-signature check (CFHelpersUsersv0.verifyAdminSignatures) is a separate contract's issue, not this forwarder's.
- Ruled out: two more addresses run this code (row lead); this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
