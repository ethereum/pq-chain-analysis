---
id: contract-c4606116-rotate-signer-before-migrating
format: 2
title: Prover keys enabled here later stop signing for it once they take real code
status: candidate
severity: INFORMATIONAL
justification: Accepts no signature today; once the admin enables a prover, that key stops counting if it moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4606116ded3867b69e039ff55d263f18a668cbb'
  name: "ProverSet"
  code: verified
  code_url: https://etherscan.io/address/0x07619b491c9132c1e20127c2527f02c002c8a406#code
  proxy_of: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7c806427c329c0b52012649ae92d312d34c6de88'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable only prover keys that will not move to real code; this contract does not ask a prover with code through
  ERC-1271.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isvalid
  bytecode: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  has: 801561084457506001600160a01b0382165f90815260fb602052604090205460ff165b1561085457630b135d3f60e1
  says: isValidSignature returns 0x1626ba7e only when recovery succeeds and the recovered address is set in the
    prover mapping at slot 0xfb
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-1271
  selector: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has the ERC-1271 function
  for:
  - evidence-1
  - what
- id: sel-enable
  selector: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  fn: enableProver(address,bool)
  says: the implementation has the function that enables or disables a prover
  for:
  - action
  - evidence-2
  - what
- id: guard
  bytecode: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  has: 60fc546001600160a01b031633148015906114dd57
  says: enableProver passes when the caller is the address stored in slot 0xfc
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  bytecode: '0x07619b491c9132c1e20127c2527f02c002c8a406'
  has: 335f90815260fb602052604090205460ff16
  says: functions check the caller itself against the prover mapping, without a signature
  for:
  - notes
- id: admin-slot
  storage: '0xc4606116ded3867b69e039ff55d263f18a668cbb'
  slot: '0xfc'
  is: '0x439199c09270981a0163926f9366bebbed32e083'
  says: slot 0xfc of the proxy holds the admin
  for:
  - evidence-2
  - justification
  - what
- id: admin-call
  call: '0xc4606116ded3867b69e039ff55d263f18a668cbb'
  fn: admin()(address)
  is: '0x439199c09270981A0163926F9366bEBBed32E083'
  says: admin() returns the same address
  for:
  - evidence-2
  - what
- id: admin-code
  code: '0x439199c09270981a0163926f9366bebbed32e083'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x439199c09270981a0163926f9366bebbed32e083'
  is: 811
  says: the admin has sent 811 transactions by the block
  for:
  - evidence-2
- id: admin-prover
  call: '0xc4606116ded3867b69e039ff55d263f18a668cbb'
  fn: isProver(address)(bool)
  args:
  - '0x439199c09270981a0163926f9366bebbed32e083'
  is: false
  says: the admin is not an enabled prover
  for:
  - justification
  - what
- id: owner-prover
  call: '0xc4606116ded3867b69e039ff55d263f18a668cbb'
  fn: isProver(address)(bool)
  args:
  - '0x7c806427c329c0b52012649ae92d312d34c6de88'
  is: false
  says: the owner is not an enabled prover
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c4606116, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProverSet proxy (unverified implementation 0x07619b49): isValidSignature recovers with ECDSA
    and accepts only an enabled prover, no ERC-1271; no prover is enabled (only the deployment logs), so the path
    is dormant, and the live admin can enable provers with enableProver. PQ-17, candidate on bytecode. Redrafted
    as dormant after the first refuter; second refuter agrees. INFORMATIONAL (re-rated from LOW).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature bytecode returns the magic value only when ecrecover gives an isProver address (slot 0xfb); enableProver is gated by admin slot 0xfc, an EOA with nonce 811"
  claims: "47f8226201f72edba6ed1509412ffedf68df301256bb9ca8bb1b50672239c417"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the prover-mapped ERC-1271 check with all-gas recovery, the admin-gated enabler and the code-less live admin are checked at the block"
  claims: "9ce01adddedfce884f1bb929052905f489559ca7ea4d7b3b53a3b704d0df26e1"
related: []
---

## What happens

This ProverSet answers ERC-1271 checks: a signature counts only if it recovers to an enabled prover. Neither the admin nor the owner is one, so it accepts no signature today. The admin can enable provers. A prover key that later takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x07619b491c9132c1e20127c2527f02c002c8a406#code) recovers the signer with ECDSA and returns the magic value only for an enabled prover.
- [enableProver](https://etherscan.io/address/0xc4606116ded3867b69e039ff55d263f18a668cbb#code) accepts the admin as caller; the admin is an account without code that has sent 811 transactions.

## Reviewer notes

### Mechanism

The proxy delegates to 0x07619b49 (EIP-1967). isValidSignature(bytes32,bytes) (selector 0x1626ba7e, dispatch to 0x07c6) runs an OpenZeppelin-style tryRecover (65-byte signature, low-s bound, ecrecover precompile called with all remaining gas at 0x1b20-0x1b36), then at 0x0822-0x084f returns 0x1626ba7e only if the recovery error is NoError and isProver[recovered] (mapping at slot 0xfb) is true; otherwise it returns zero. There is no code-size or ERC-1271 branch for a prover that has real code. enableProver(address,bool) (0xcb4cd0a4, body at 0x143d) passes when msg.sender equals slot 0xfc (admin(), 0x4391...e083 at the block, an EOA with nonce 811) or equals admin.recipient(); it then flips isProver[addr] (slot 0xfb), reverting if unchanged. Five functions check isProver[msg.sender] directly, so a prover's own calls do not depend on ECDSA. The owner (0x7c80...de88, an EOA) can upgrade the implementation. paused() is false at the block. isProver is false for the admin and the owner at the block; the explorer shows only the proxy's creation transaction and its three deployment logs, with no ProverEnabled event (a lead, not re-read here), so the signed path is dormant: the admin can open it with enableProver.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a prover with real code: isValidSignature only recovers and looks up the prover mapping (bytecode 0x0822-0x084f); the implementation has a single ecrecover call.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unset or unreachable admin: slot 0xfc holds an EOA with 811 transactions at the block, so enableProver can still be called.
- Ruled out: the implementation 0x07619b49 as the card's address: it is code behind this proxy; this card reads the proxy's own state.
- Ruled out: a path closed for good: no prover is enabled, but enableProver lets the live admin enable one, so the path is dormant, not closed.

### Questions

- Which contract asks this ProverSet's isValidSignature (for example a rollup inbox checking a prover's signed authorisation), and is that path in use at the block?
- Which team runs this ProverSet? No public record found names the owner or the admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
