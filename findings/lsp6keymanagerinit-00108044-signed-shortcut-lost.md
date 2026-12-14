---
id: lsp6keymanagerinit-00108044-signed-shortcut-lost
format: 2
title: Profile controllers lose signed relayed calls if they move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a controller moves its account to real code; direct calls stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00108044e705e2e33d89de3d4487b473582b8537'
  name: LSP6KeyManagerInit
  code: verified
  code_url: https://etherscan.io/address/0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4#code
  proxy_of: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  copies: 20
  family: 41a16ad8332d026819f35ba4e752ac2a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a controller moves its account to real code, switch it from relayed calls and signatures to direct
  execute calls.
evidence_level: source
checks:
- id: target
  call: '0x00108044e705e2e33d89de3d4487b473582b8537'
  fn: target()(address)
  is: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  says: the clone is initialized and controls this profile
  for:
  - what
- id: owner
  call: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  fn: owner()(address)
  is: '0x00108044e705e2e33d89de3d4487b473582b8537'
  says: the profile's owner is this Key Manager, so it is in use
  for:
  - what
- id: count
  call: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  fn: getData(bytes32)(bytes)
  args:
  - '0xdf30dba06db6a30e65354d9a64c609861f089545ca58c6b4dbe31a5f338cb0e3'
  is: '0x00000000000000000000000000000002'
  says: the profile's AddressPermissions[] list has two controllers
  for:
  - what
- id: relay
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP6KeyManager/LSP6KeyManagerCore.sol
  line: 459
  has: ._recoverSignerFromLSP25Signature(
  says: the relayed call takes its signer from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP25ExecuteRelayCall/LSP25MultiChannelNonce.sol
  line: 94
  has: return eip191Hash.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: relayperm
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP6KeyManager/LSP6KeyManagerCore.sol
  line: 485
  has: _verifyPermissions(targetContract, signer, true, payload);
  says: the recovered signer must hold the relay and payload permissions on the profile
  for:
  - evidence-1
  - what
- id: sig1271
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP6KeyManager/LSP6KeyManagerCore.sol
  line: 165
  has: .tryRecover(dataHash, signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - what
- id: signperm
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP6KeyManager/LSP6KeyManagerCore.sol
  line: 174
  has: _PERMISSION_SIGN
  says: the recovered address must hold the SIGN permission
  for:
  - evidence-2
  - what
- id: execute
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP6KeyManager/LSP6KeyManagerCore.sol
  line: 186
  has: function execute(
  says: a direct execute entry point exists
  for:
  - action
- id: direct
  source: '0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4'
  file: contracts/LSP6KeyManager/LSP6KeyManagerCore.sol
  line: 414
  has: _verifyPermissions(targetContract, msg.sender, false, payload);
  says: execute checks the same permissions for the caller, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctrl-0
  call: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  fn: getData(bytes32)(bytes)
  args:
  - '0xdf30dba06db6a30e65354d9a64c6098600000000000000000000000000000000'
  is: '0x7870c5b8bc9572a8001c3f96f7ff59961b23500d'
  says: controller 0 is 0x7870…500d
  for:
  - what
- id: ctrl-1
  call: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  fn: getData(bytes32)(bytes)
  args:
  - '0xdf30dba06db6a30e65354d9a64c6098600000000000000000000000000000001'
  is: '0xfcff175513c4d4cb80e265f67792a6f75d72cc5d'
  says: controller 1 is 0xfcff…cc5d
  for:
  - what
- id: perm-a
  call: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  fn: getData(bytes32)(bytes)
  args:
  - '0x4b80742de2bf82acb36300007870c5b8bc9572a8001c3f96f7ff59961b23500d'
  is: '0x0000000000000000000000000000000000000000000000000000000000060080'
  says: controller 0 holds SETDATA, SUPER_SETDATA and REENTRANCY, and neither SIGN nor EXECUTE_RELAY_CALL
  for:
  - what
- id: perm-b
  call: '0x54aa791d7865d5c16c349f4b2d8f066fadb17546'
  fn: getData(bytes32)(bytes)
  args:
  - '0x4b80742de2bf82acb3630000fcff175513c4d4cb80e265f67792a6f75d72cc5d'
  is: '0x00000000000000000000000000000000000000000000000000000000007f3f06'
  says: controller 1 holds SIGN, EXECUTE_RELAY_CALL, ADDCONTROLLER and EDITPERMISSIONS
  for:
  - what
- id: b-eoa
  code: '0xfcff175513c4d4cb80e265f67792a6f75d72cc5d'
  is: empty
  says: the signing controller has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00108044, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: only one of the two controllers (0xfcff…cc5d, an EOA with SIGN and EXECUTE_RELAY_CALL)
    can sign relayed calls or ERC-1271 signatures; the other (0x7870…500d) holds only SETDATA, SUPER_SETDATA and
    REENTRANCY. The card should say the profile lists two controllers, one of which signs relayed calls. (the card
    was edited after this answer)'
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Key Manager in use: owns profile 0x54aa791d, which lists two controllers. Relayed calls and ERC-1271
    signatures recover by ECDSA; direct execute stays open, so moved to signed-shortcut-lost, PQ-19. Refuter objected
    that only one controller (an account without code) holds SIGN and EXECUTE_RELAY_CALL; reader added the controller
    and permission checks, reworded what-1 and stated the path live.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeRelayCall recovers by ECDSA (LSP25MultiChannelNonce.sol:94) beside execute's direct check (Core:414); code-less controller 0xfcff holds SIGN and EXECUTE_RELAY_CALL (0x7f3f06): live"
  claims: "f4803997ecb09e4450d6f959fe2f7fbe286d1618da60ed851135b5e1065bddba"
related: []
---

## What happens

This Key Manager owns a Universal Profile and runs calls signed with ECDSA and sent by a relayer. One of its two controllers, an account without code, may sign them: live. A controller whose account takes real code loses relayed calls and signatures; direct calls and EIP-7702 delegations still work.

## Evidence

- [executeRelayCall](https://etherscan.io/address/0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4#code) recovers the signer with ECDSA and checks its permissions; execute checks the same ones for a direct caller.
- [isValidSignature](https://etherscan.io/address/0x2fe3aed98684e7351ad2d408a43ce09a738bf8a4#code) accepts a signature only when ECDSA recovers a controller with the SIGN permission.

## Reviewer notes

### Mechanism

The address is a minimal clone of LSP6KeyManagerInit; its target() is a profile whose owner() is this clone, and the profile's AddressPermissions[] length is 2 at the block. executeRelayCall -> _executeRelayCall (LSP6KeyManagerCore.sol 445-490) recovers the signer with ECDSA (LSP25MultiChannelNonce.sol 94), checks its channel nonce and validity window, then _verifyPermissions(target, signer, true, payload) (485), which needs non-zero permissions on the profile and EXECUTE_RELAY_CALL (538-545). isValidSignature (159-180) uses ECDSA.tryRecover and answers success only if the recovered address has SIGN on the profile. execute (186) -> _execute (395-420) runs the same permission check for msg.sender without a signature, and lsp20VerifyCall does so for a controller calling the profile directly. Controllers and their permissions live in the profile's ERC725Y data, editable through this Key Manager by controllers with ADDCONTROLLER or EDITPERMISSIONS.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a controller with code: neither the relay path nor isValidSignature has one; OpenZeppelin ECDSA only recovers.
- Ruled out: an uninitialized clone: target() is set and that profile's owner() is this address, so the Key Manager is in use.
- Ruled out: a stored-key notice (rotate-signer-before-migrating): the controller keeps the same act by a direct execute call, so the signed shortcut pattern applies.
- Ruled out: something failing with nobody migrating: the recovery is not given a fixed gas amount, and the dossier lists no replays or recent calls.

### Questions

- What does the profile 0x54aa791d7865d5c16c349f4b2d8f066fadb17546 hold, and is it one person's or several parties' money? Not read, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
