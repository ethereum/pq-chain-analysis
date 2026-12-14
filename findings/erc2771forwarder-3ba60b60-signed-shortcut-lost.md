---
id: erc2771forwarder-3ba60b60-signed-shortcut-lost
format: 2
title: Relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost; the user still calls the target contract directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  name: ERC2771Forwarder
  code: verified
  code_url: https://etherscan.io/address/0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users to call Juicebox contracts directly, not through signed relayed requests, before moving their
  accounts to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  file: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol
  line: 235
  has: ).tryRecoverCalldata(request.signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  file: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol
  line: 208
  has: isValid && recovered == request.from,
  says: the recovered address must equal the request's from
  for:
  - evidence-1
  - what
- id: revert
  source: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  file: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol
  lines:
  - 272
  - 274
  has: revert ERC2771ForwarderInvalidSigner(signer, request.from);
  says: execute reverts when the signer does not match
  for:
  - evidence-1
  - what
- id: ecr0
  source: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: an empty recovery is reported as an invalid signature
  for:
  - what
- id: noadmin
  source: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  file: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol
  line: 51
  has: contract ERC2771Forwarder is EIP712, Nonces {
  says: the forwarder inherits only EIP712 and Nonces, with no owner or pause
  for:
  - what
- id: noproxy
  storage: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: domain
  call: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Juicebox
  - '1'
  - 1
  - '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the forwarder's signing domain is named Juicebox
  for:
  - action
  - what
- id: lastuse
  tx: '0x63cf351ff284fca148d0d691b8080c2860dbf5366b0d47b627be446b07bb99b9'
  to: '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  ok: true
  says: a relayed request through the forwarder succeeded at block 26,078,669
  for:
  - evidence-2
  - what
- id: launched
  logs: '0x19ce092bc3f9662e40c4670c68ff03c8322d0e76'
  topic: '0x86a73979b8f80940790e7d278e62a58d0a3e2ae039f0abfea3429204ada79f9b'
  from: 26078669
  to: 26078669
  count: 1
  has: 795287b5e75b3ce7d7d2da334bf9557137d5569b
  says: the target logged one fund launch naming the request's signer in that block
  for:
  - evidence-2
- id: trusted
  call: '0x19ce092bc3f9662e40c4670c68ff03c8322d0e76'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2'
  is: true
  says: the target trusts this forwarder
  for:
  - action
  - evidence-2
- id: direct
  source: '0x19ce092bc3f9662e40c4670c68ff03c8322d0e76'
  file: ../../nana-core-v6/node_modules/@openzeppelin/contracts/metatx/ERC2771Context.sol
  lines:
  - 58
  - 63
  has: return super._msgSender();
  says: the target takes any caller other than the forwarder as the sender itself
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ba60b60, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: empty on a confirmed card with no check behind it; it should be users (the forwarder holds
    nothing and relays only the signer''s own act), backed by a check such as the 0 ETH balance and the execute
    source'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ERC2771Forwarder relays only ECDSA-signed requests (no ERC-1271);
    the same sender keeps the direct call. The refuter''s one objection (whose empty) is resolved by the rule of
    #2573: at value.usd 0 whose may stay empty.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8a21e9442d7b4d5c5085ce539e3e8445c2ba09b46e44203559cfcda9164a36b6"
related: []
---

## What happens

This Juicebox forwarder relays a call when the user signs it with ECDSA. It has no owner or pause, and was used in the last 90 days. A user whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the user can still call the target directly.

## Evidence

- [The forwarder](https://etherscan.io/address/0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2#code) recovers the signer with ECDSA only and reverts unless it equals the request's sender.
- [A relayed request](https://etherscan.io/tx/0x63cf351ff284fca148d0d691b8080c2860dbf5366b0d47b627be446b07bb99b9) launched a fund through a contract that trusts this forwarder and also takes direct calls.

## Reviewer notes

### Mechanism

execute and executeBatch call _execute, which calls _validate: _recoverForwardRequestSigner hashes the EIP-712 request and recovers it with ECDSA.tryRecoverCalldata (line 235); signerMatch requires no error and recovered == request.from (line 208); execute reverts with ERC2771ForwarderInvalidSigner otherwise (lines 272-274), and executeBatch skips the request. ECDSA.tryRecover returns an error when ecrecover gives the zero address (ECDSA.sol lines 190-192), which is what EIP-8151 returns for a signer with real code. There is no ERC-1271 branch. The target appends request.from to the calldata and reads it through ERC2771Context._msgSender only when msg.sender is the trusted forwarder; any other caller is taken as msg.sender (lines 58-63 of the target's ERC2771Context), so the user keeps the same act by calling the target directly. The forwarder has no owner, pause or upgrade path (contract line 51 inherits only EIP712 and Nonces; EIP-1967 slot empty).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _recoverForwardRequestSigner and _validate have none (lines 200-238).
- Ruled out: a dormant or closed path: the forwarder has no owner or pause, and transaction 0x63cf351ff284fca148d0d691b8080c2860dbf5366b0d47b627be446b07bb99b9 relayed a request at block 26,078,669.
- Ruled out: a fixed gas amount for the recovery: the gas is the request's own (request.gas forwarded to the target), not a constant passed to the precompile; no replay is recorded for this family.
- Ruled out: funds held: the dossier reads no ETH or priced tokens; executeBatch refunds the value of failed requests to the refund receiver, so the forwarder keeps no value by design.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
