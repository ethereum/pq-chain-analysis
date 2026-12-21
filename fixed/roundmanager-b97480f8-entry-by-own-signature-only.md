---
id: roundmanager-b97480f8-entry-by-own-signature-only
format: 2
title: Authority officers whose accounts take real code cannot create rounds here
status: confirmed
severity: INFORMATIONAL
justification: Works until an officer moves to real code; the one officer holds the owner role and can send createRound itself.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  name: RoundManager
  code: verified
  code_url: https://etherscan.io/address/0xf13bf61388ad507cc31c0165cb26e7dbbf84041d#code
  proxy_of: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  copies: 3
  family: '0x34b742de9f46169ea0668553c564f5d9b159937a1342246f58b53bd1428e69ac'
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an officer with real code send createRound from a wallet that vouches for its signature; give new officers the owner role.
evidence_level: source
checks:
- id: impl
  storage: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f13bf61388ad507cc31c0165cb26e7dbbf84041d'
  says: the proxy stores the RoundManager implementation in the EIP-1967 slot
  for:
  - notes
- id: code
  code: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  is: contract
  bytes: 21977
  says: the implementation behind the proxy is a verified contract
  for:
  - notes
- id: create-round
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/RoundManager.sol
  lines:
  - 199
  - 202
  has: ) external onlyOwner returns (bytes32) {
  says: createRound can be called only by the owner role
  for:
  - evidence-2
  - justification
  - what
- id: owner-mod
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/auth.sol
  lines:
  - 190
  - 193
  has: AUTH.onlyRole(AUTH.OWNER_ROLE(), msg.sender);
  says: onlyOwner checks the caller holds the AUTH owner role
  for:
  - evidence-2
  - justification
  - what
- id: auth-addr
  call: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  fn: AUTH()(address)
  is: '0xce263cd944f9235cf3f23ece1833b62f7d982463'
  says: the contract's AUTH is BorgAuth 0xce263cd944f9235cf3f23ece1833b62f7d982463
  for:
  - evidence-2
- id: escrow-verify
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/EIP712Lib.sol
  lines:
  - 122
  - 131
  has: address recoveredSigner = digest.recover(signature);
  says: verifyEscrowedSignature recovers the signer and compares it with the authority officer
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: recover
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: revert
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-3
- id: no-1271
  selector: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: rounds
  logs: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  topic: '0xbfd483d2d37e99be2cf44b6f1f45898c140983b1515ed1e08909df9ab28073b1'
  from: 25852557
  count: 2
  says: two rounds have been created here since the proxy was deployed
  for:
  - what
  - evidence-3
  - notes
- id: officer-1
  storage: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  slot: '0xdc72a210bd3b28e1e1a35d89ca090f8bce8d7e3d0728374a286120eb222fd3fc'
  is: '0x0000000000000000002102202e25c69f14e0e1a2915cfd5b74db30594a010012'
  says: round 1 stores 0x2102202e25c69f14e0e1a2915cfd5b74db30594a as its authority officer
  for:
  - what
  - evidence-3
  - notes
- id: officer-2
  storage: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  slot: '0x8ff12a063637b53b797cd9253957ad67a34c683edf8aec4b081dc104ecbefbad'
  is: '0x0000000000000000002102202e25c69f14e0e1a2915cfd5b74db30594a010012'
  says: round 2 stores 0x2102202e25c69f14e0e1a2915cfd5b74db30594a as its authority officer
  for:
  - what
  - evidence-3
  - notes
- id: company
  storage: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  slot: '0xfd22fa7b1ddc4a3e53f4cb43fdc8ec8d214e5c8819e06125aecd5bc36cd665f1'
  is: '0x000000000000000000000000425cc1be0df8298ceae19c61ee7921ffd4826be8'
  says: the company contract of this RoundManager is 0x425cc1be0df8298ceae19c61ee7921ffd4826be8
  for:
  - evidence-3
  - notes
- id: company-officers
  storage: '0x425cc1be0df8298ceae19c61ee7921ffd4826be8'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the company contract registers one officer
  for:
  - evidence-3
  - notes
- id: company-officer
  storage: '0x425cc1be0df8298ceae19c61ee7921ffd4826be8'
  slot: '0x0175b7a638427703f0dbe7bb9bbf987a2551717b34e79f33b5b1008d1fa01db9'
  is: '0x0000000000000000000000002102202e25c69f14e0e1a2915cfd5b74db30594a'
  says: that officer is 0x2102202e25c69f14e0e1a2915cfd5b74db30594a
  for:
  - evidence-3
  - notes
- id: empty-reverts
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts when the recovery is empty
  for:
  - what
  - notes
- id: officer-role
  call: '0xce263cd944f9235cf3f23ece1833b62f7d982463'
  fn: userRoles(address)(uint256)
  args: ['0x2102202e25c69f14e0e1a2915cfd5b74db30594a']
  is: 200
  says: that officer holds role 200, above the 99 the owner role needs
  for:
  - what
  - justification
  - evidence-3
  - action
  - notes
- id: officer-code
  code: '0x2102202e25c69f14e0e1a2915cfd5b74db30594a'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: role-rule
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/auth.sol
  line: 129
  has: if (authorized < role) {
  says: a caller whose role is at least the required one passes
  for:
  - evidence-2
  - notes
- id: owner-role
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/auth.sol
  line: 52
  has: uint256 public constant OWNER_ROLE = 99;
  says: the owner role is 99
  for:
  - evidence-2
  - notes
- id: own-call-first
  tx: '0xf4f5e22574d162e4a3cb7de8e75a0c9288fc15c31b50f102227e21d4e55f59a6'
  to: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  ok: true
  says: the officer sent the first createRound itself in block 26,233,938
  for:
  - what
  - evidence-3
  - notes
- id: own-call
  tx: '0xdadb73def9e03f9852cf4223ad77d5d82b1808e73ecfa9fab7b1eeecbebdb4e1'
  to: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  ok: true
  says: the officer sent this createRound itself in block 26,333,190
  for:
  - what
  - evidence-3
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b97480f8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RoundManager 0xb97480f8: an EIP-1967 proxy whose implementation slot holds 0xf13bf61388ad507cc31c0165cb26e7dbbf84041d
    (21,977 bytes, verified). createRound (src/RoundManager.sol 199-265) is external onlyOwner (202); onlyOwner
    (src/libs/auth.sol 190-193) requires the caller to hold the AUTH owner role (AUTH() = 0xcE263Cd944F9235Cf3F23eCE1833B62f7D982463).
    It verifies the escrowed signature with EIP712Lib.verifyEscrowedSignature (230-249, 122-131), which recovers
    with ECDSA.recover (ECDSA.sol 148, ecrecover) and requires recoveredSigner == roundDraft.authorityOfficer; an
    empty answer is InvalidSignature (149-151). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL,
    liveness: an authority officer whose account takes real code cannot create a round; the owner role sends createRound
    and the officer''s account is never called before the check, so the officer cannot vouch; unfixed: no-vouch
    (lead ruling #4197). No ERC-1271 path; the proxy holds 0 ETH. Refuter r-b97480f8 agreed; draft and refute written
    in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: the proxy implementation slot, createRound onlyOwner through the AUTH owner role, verifyEscrowedSignature recovering the authority officer with ECDSA, the empty-recovery rejection, no ERC-1271 path, and 0 ETH held."
  claims: "f9651c3f3597d4e814e3e944d955a8ab1d79e5d325a2f2f37e447d655549f2c3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: \"The one officer here holds the owner role and sends the call itself\": both rounds and the company contract's one-entry officer list name 0x2102202e, which has role 200 and sent both calls"
  claims: "5c6b79b269bfdbdeb7c67132d71c6fa800899500469191a72f7b1183cf21cb5c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the authority officer holds the owner role and sends createRound itself, so its own wallet runs first and can vouch for its signature."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: \"sent both createRound calls\": both cited transactions succeeded, sent to this proxy by 0x2102202e, the officer both rounds name and the only one its company contract registers; it has role 200"
  claims: "ab16132281587790b94a07114451c9aaa8d458c2e9334a167f3c6b859519babb"
related:
- roundmanager-19a3d6e1-entry-by-own-signature-only
- roundmanager-8e2e02e7-entry-by-own-signature-only
---

## What happens

createRound needs the authority officer's own signature, and only the owner role can send it. An officer whose account takes real code can no longer sign for a call someone else sends. The one officer here holds the owner role and sends the call itself.

## Evidence

- [RoundManager.sol](https://etherscan.io/address/0xb97480f846a7cafa356ae4d967474f5a172a51db#code) recovers the escrowed signature with ECDSA and requires it to equal roundDraft.authorityOfficer; no ERC-1271 path.
- [createRound](https://etherscan.io/address/0xb97480f846a7cafa356ae4d967474f5a172a51db#code) is onlyOwner: the caller needs role 99 or higher in the BorgAuth.
- Both rounds name one officer, 0x2102202e, which holds the owner role and [sent createRound itself](https://etherscan.io/tx/0xdadb73def9e03f9852cf4223ad77d5d82b1808e73ecfa9fab7b1eeecbebdb4e1).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0xf13bf61388ad507cc31c0165cb26e7dbbf84041d). In RoundManager (src/RoundManager.sol 199-265), createRound is external onlyOwner (202); onlyOwner (src/libs/auth.sol 190-193) calls AUTH.onlyRole(AUTH.OWNER_ROLE(), msg.sender) on the BorgAuth at AUTH() = 0xce263cd944f9235cf3f23ece1833b62f7d982463. It builds the round id and calls EIP712Lib.verifyEscrowedSignature(address(this), roundDraft.authorityOfficer, data, signature) (230-249), which hashes the typed data, recovers with ECDSA.recover (src/libs/EIP712Lib.sol 122-131) and returns recoveredSigner == signer. recover calls ecrecover (dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol 148) and an empty answer makes recover itself revert with ECDSAInvalidSignature (93, 173), so createRound reverts. Neither ERC-1271 selector is in the runtime code. createRound never calls the officer's account before the check, so an officer whose account has real code cannot vouch when someone else sends the call. An officer that sends it from its own account runs its code first and can vouch. The proxy holds 0 ETH at the block.

Officer by officer: blocks 26,233,938 and 26,333,190 created the only two rounds, and both store 0x2102202e25c69f14e0e1a2915cfd5b74db30594a as authorityOfficer (slot 16 of the round: keccak256(id, keccak256('cybercorp.round.manager.storage.v1') + 5) + 16). That account has no code, holds role 200 in the BorgAuth (the owner role needs 99) and sent both createRound calls. It is also the only officer the company contract 0x425cc1be0df8298ceae19c61ee7921ffd4826be8 registers (its array at slot 11). createRound does not require an officer to hold the role, so a later officer without it would need another account to send the call and could not vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for officers with real code: the runtime code has neither isValidSignature selector and verifyEscrowedSignature recovers with ECDSA only.
- Covered by the amended EIP-8151: the only officer holds the owner role and can send createRound itself, so its own wallet vouches.
- Ruled out: a closed path: a round was created here in block 26,333,190.
- Copies: three proxies in use run this implementation (0xb97480f8, 0x19a3d6e1, 0x8e2e02e7); each has its own BorgAuth, officers and card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #4277: the lead ruled that coverage holds officer by officer (21:51 UTC). The only officer holds the owner role and sends createRound itself: `unfixed` dropped, moved to fixed/.
