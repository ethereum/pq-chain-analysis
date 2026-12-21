---
id: tevaucollectorsourceregistry-0955b2d5-entry-by-own-signature-only
format: 2
title: Tevau source accounts that take real code can no longer register
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a source that moves its account to real code; nothing it already holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  name: TevauCollectorSourceRegistry
  project: tevau
  code: bytecode
  code_url: https://etherscan.io/address/0x0955b2d53413edf0ba9180377d5ab34430f460d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab32dc8261a845642ec32a5ec025ce610af98fa7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 70
impact: liveness
action: Tell users to get their source registered through the gateway before their accounts take real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000955b2d53413edf0ba9180377d5ab34430f460d200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001c5465766175436f6c6c6563746f72536f75726365526567697374727900000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-712 domain names the contract TevauCollectorSourceRegistry, version 1, chain 1
  for:
  - name
  - project
- id: gateway
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x0941b097bf08f2c49d004c4874a8a7f5f4bee157262fc1b9c74031e9eded067d8330c1d9'
  is: '0x000000000000000000000000d5cae9d2783dd3bba1f3c4320331b489a3b20635'
  says: the gateway configured for the environment is 0xd5ca...0635
  for:
  - evidence-2
  - what
- id: scope
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x7abf6a6ebf08f2c49d004c4874a8a7f5f4bee157262fc1b9c74031e9eded067d8330c1d97465766175706179000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b55ed44e3f998872afc3dcd84aabe5f19c075e2c000000000000000000000000d8d472f6394c6b4a3b417d56db7af536b77d2c8f000000000000000000000000000000000000000000000000000221b262dd8000'
  says: the tevaupay scope is enabled at the block, its flag word being 1
  for:
  - evidence-2
  - what
- id: reg-ok
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x7a807712bf08f2c49d004c4874a8a7f5f4bee157262fc1b9c74031e9eded067d8330c1d974657661757061790000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416141016cbaaabe2c5298409558bd29007b01c77a9fbf9bee2c2c93d8b542703e6a9e3470827a724f68b3489150aa1df0c220aec1ae43aaf8361e50a06b8316181c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd5cae9d2783dd3bba1f3c4320331b489a3b20635'
  is: 0x
  says: a registration signed by the source itself, sent by the gateway, succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: reg-wrong
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x7a807712bf08f2c49d004c4874a8a7f5f4bee157262fc1b9c74031e9eded067d8330c1d974657661757061790000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416141016cbaaabe2c5298409558bd29007b01c77a9fbf9bee2c2c93d8b542703e6a9e3470827a724f68b3489150aa1df0c220aec1ae43aaf8361e50a06b8316181c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd5cae9d2783dd3bba1f3c4320331b489a3b20635'
  reverts_with: Invalid ownership signature
  says: a signature that does not recover to the named source is rejected
  for:
  - evidence-1
  - justification
  - what
- id: reg-nongw
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x7a807712bf08f2c49d004c4874a8a7f5f4bee157262fc1b9c74031e9eded067d8330c1d974657661757061790000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416141016cbaaabe2c5298409558bd29007b01c77a9fbf9bee2c2c93d8b542703e6a9e3470827a724f68b3489150aa1df0c220aec1ae43aaf8361e50a06b8316181c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: Only configured gateway
  says: a caller other than the configured gateway is rejected
  for:
  - evidence-1
  - justification
  - what
- id: reg-legacy
  call: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  data: '0x7a807712bf08f2c49d004c4874a8a7f5f4bee157262fc1b9c74031e9eded067d8330c1d974657661757061790000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd5cae9d2783dd3bba1f3c4320331b489a3b20635'
  reverts_with: Unapproved legacy root
  says: with no signature the call falls to a proof branch that needs an approved legacy root
  for:
  - notes
- id: b-owner
  bytecode: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  has: 496e76616c6964206f776e657273686970207369676e6174757265
  says: the code carries the Invalid ownership signature revert of the failed recovery
  for:
  - evidence-1
  - what
- id: b-gateway
  bytecode: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  has: 4f6e6c7920636f6e666967757265642067617465776179
  says: the code carries the Only configured gateway revert
  for:
  - evidence-1
  - what
- id: b-legacy
  bytecode: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  has: 496e76616c6964206c6567616379206f776e6572736869702070726f6f66
  says: the code carries the legacy ownership proof branch's revert
  for:
  - notes
- id: b-1271
  bytecode: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - justification
- id: b-1271l
  bytecode: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the code
  for:
  - justification
- id: replay-today
  replay: '0xdca8dfc8856bd6525292acf13b3127b1133c275816e3b5ebe7ca046fd44e9771'
  run: today
  ok: true
  says: the payment transaction reproduces today
  for:
  - evidence-3
- id: replay-code
  replay: '0xdca8dfc8856bd6525292acf13b3127b1133c275816e3b5ebe7ca046fd44e9771'
  run: eip8151_signer_code
  ok: false
  says: with real code at the source the payment transaction reverts
  for:
  - action
  - evidence-3
  - what
- id: replay-deleg
  replay: '0xdca8dfc8856bd6525292acf13b3127b1133c275816e3b5ebe7ca046fd44e9771'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the source the same transaction succeeds
  for:
  - evidence-3
  - what
- id: log-reg
  logs: '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  topic: '0x3c94c71c3e146bdf19756590ee688aa2b940629ae8048b07374ff1405aeba781'
  topics:
  - '0x00000000000000000000000011da83b5913d8d3a3e25677724d06cf18a6c16f0'
  from: 26433879
  to: 26433879
  count: 1
  says: this registry logged the registration of that source in that block
  for:
  - action
  - evidence-3
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0955b2d53413edf0ba9180377d5ab34430f460d2'
  is: '0'
  says: the registry holds no ETH
  for:
  - justification
  - whose
- id: src-eoa
  code: '0x11da83b5913d8d3a3e25677724d06cf18a6c16f0'
  is: empty
  says: the registered source is a plain account, not a contract
  for:
  - whose
- id: gw-live
  call: '0xd5cae9d2783dd3bba1f3c4320331b489a3b20635'
  fn: paused()(bool)
  is: 'false'
  says: the gateway that calls this registry is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0955b2d5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TevauCollectorSourceRegistry 0x0955b2d5, unverified code read at the block: registration (selector
    0x7a807712) requires the configured gateway (a chain read, 0xd5cae9d2783dd3bba1f3c4320331b489a3b20635) and the
    registering source''s own ECDSA signature; the tevaupay scope flag is 1 and the gateway is not paused, and a
    registration signed by a fresh key succeeds at the block, so the path is live. The card''s replay 0xdca8dfc8
    (signer run) fails when the signer''s account has code and succeeds when it delegates, which is the EIP-8151
    mechanism. PQ-21 migration notice, INFORMATIONAL rather than the study''s LOW: only the signed entry stops,
    by the account''s own move to real code, and an EIP-7702 delegation keeps working. The refuter re-read the guards,
    the recovery and the replay runs and agreed with no objection, noting the legacy-root branch exists only for
    the test environment. The code is unverified, so the card stays a candidate at bytecode evidence. Card checked
    with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registration requires the configured gateway and the source's own ecrecover signature with no ERC-1271 branch, the scope is on and a fresh signed registration succeeds at the block, and the replay shows the code-at-signer failure."
  claims: "8f83034fa4cf43a7677ef3ff4f9c96e5c001b9c4dda382cc3f675d9c156ad971"
related: []
---

## What happens

This registry records a source account for a scope. Only the configured gateway may add one; the source signs an ECDSA message, unless the owner approved a legacy root. An account with real code can no longer register; an EIP-7702 delegation still works. The path is live at the block.

## Evidence

- [The registry](https://etherscan.io/address/0x0955b2d53413edf0ba9180377d5ab34430f460d2#code) rejects a signature that does not recover to the named source, and any caller but the configured gateway.
- [At the block](https://etherscan.io/address/0x0955b2d53413edf0ba9180377d5ab34430f460d2#code) the gateway and the tevaupay scope are set, and a registration signed by a new account succeeds.
- [A real transaction](https://etherscan.io/tx/0xdca8dfc8856bd6525292acf13b3127b1133c275816e3b5ebe7ca046fd44e9771) registered source 0x11da83b5913d8d3a3e25677724d06cf18a6c16f0; it reverts under EIP-8151 once that source has real code, and passes with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The registration (selector 0x7a807712, offsets 0x0a2d-0x0df8) takes environment, scope, source, root, proof and signature. It requires msg.sender == the gateway stored for the environment (slot 4; 'Only configured gateway'), a non-zero source and a set scope flag (slot 5; 'Invalid source scope'). A source already in storage_map_h (slot 9) returns when its environment and scope match ('Source belongs to another scope'). Otherwise, with a signature, it requires an empty proof and a zero root ('Ambiguous source proof'), builds the EIP-712 digest over REGISTRATION_TYPEHASH (0xf4d51f9c...), environment, scope and source (domain 'TevauCollectorSourceRegistry' v1, chain 1, this address), recovers with ECDSA.tryRecover (one STATICCALL, all gas), and requires the recovered address to equal the source ('Invalid ownership signature'). On success it stores (environment, scope) under the source and logs SourceRegistered. With an empty signature it takes a proof instead, which needs an approved legacy root (slot 8; 'Unapproved legacy root') and is verified ('Invalid legacy ownership proof'). At the block: gateway(environment) is 0xd5ca...0635, the tevaupay scope flag is 1, the gateway is not paused, and a new key registers. The owner 0xab32dc82... (no code, nonce 104) can rewrite a scope's settings; setGateway refuses a second gateway for the environment ('Invalid gateway').

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: both isValidSignature selectors are absent from the 8,136 bytes, and a signature that does not recover to the source reverts.
- Ruled out: a direct call by the source: the registration function requires msg.sender == the configured gateway, and a call from another address reverts 'Only configured gateway'.
- Ruled out: a fixed gas budget: the single STATICCALL to the precompile is preceded by GAS in the disassembly, and the study's scan records no constant gas for this code.
- Ruled out: the legacy-proof branch as a way in: it needs a legacy root the owner approved (an arbitrary root reverts 'Unapproved legacy root'), so it is not a direct call and does not admit a source the owner has not listed.
- Ruled out: a closed or dormant path: the gateway and the scope are set at the block, the gateway is not paused, and a registration with a new key succeeds.
- Ruled out: another contract's check in the replay: the gateway's five STATICCALLs all target this registry, the third contract makes none, and the delegation run succeeds, so no code-size gate rejects the source.
- Ruled out: a second path for an already registered source: it returns without a write when the environment matches.
- Ruled out: that the replay belongs to another contract: the receipt holds this registry's SourceRegistered log for 0x11da83... in block 26,433,879.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
