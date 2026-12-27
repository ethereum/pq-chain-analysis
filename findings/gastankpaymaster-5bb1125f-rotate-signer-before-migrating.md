---
id: gastankpaymaster-5bb1125f-rotate-signer-before-migrating
format: 2
title: 'GasTankPaymaster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  name: GasTankPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x5bb1125f293de98927aef30a6c8726b98c07cbdd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
value:
  usd: 288
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  file: src/paymaster/GasTankPaymaster.sol
  line: 555
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: _validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  file: src/paymaster/GasTankPaymaster.sol
  line: 336
  has: function setVerifyingSigner
  says: setVerifyingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  fn: verifyingSigner()(address)
  is: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  says: The signer it keeps in storage is 0x09fd4f6088f2025427ab1e89257a44747081ed59 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  is: delegation
  target: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: withdraw-owner
  source: '0x5bb1125f293de98927aef30a6c8726b98c07cbdd'
  file: dependencies/eth-infinitism-account-abstraction-0.7/contracts/core/BasePaymaster.sol
  lines:
  - 105
  - 108
  has: 'public onlyOwner'
  says: the paymaster's deposit and balance leave only by the owner's withdrawTo
  for:
  - whose
- id: setter-ok
  call: "0x5bb1125f293de98927aef30a6c8726b98c07cbdd"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x09fd4f6088f2025427ab1e89257a44747081ed59"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x5bb1125f293de98927aef30a6c8726b98c07cbdd"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "79b0e4ccc2dc45b7dc1c2343174e000a62797324800102d8fc8bdad4e522de74"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the paymaster's deposit and balance leave only by the owner's withdrawTo, so whose is operator; the recovery runs before any code of the signer, so unfixed no-vouch holds"
  claims: "cdfa90fa2c2e0c733f1e388af7495b60fcc8bb5a1586eb4e7c28a1bf8f8c9414"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "bf225be764eef3e66e62f36b09cce7056debf07bb2174ee33c680bd9dfd651b6"
related: []
---

## What happens

GasTankPaymaster accepts only the signer it keeps in storage. If that account takes real code, sponsorship stops: the recovery runs before any code of the signer. setVerifyingSigner changes the signer, and an EIP-7702 delegation keeps working.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x5bb1125f293de98927aef30a6c8726b98c07cbdd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifyingSigner](https://etherscan.io/address/0x5bb1125f293de98927aef30a6c8726b98c07cbdd#code) changes the signer; only the owner can call it.
- The signer at the block is [0x09fd…ed59](https://etherscan.io/address/0x09fd4f6088f2025427ab1e89257a44747081ed59), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (src/paymaster/GasTankPaymaster.sol, line 540) recovers a signer on line 555 and tests it on line 555 against the signer it keeps in storage (verifyingSigner() returns 0x09fd4f6088f2025427ab1e89257a44747081ed59). Neither isValidSignature selector is in the code, so that account is never asked. setVerifyingSigner (src/paymaster/GasTankPaymaster.sol, line 336) writes it. The signer's account holds an EIP-7702 delegation to 0xb15bed8fc30d3e82672bf7cd75417b414983934b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-01-24, recovering 0x09fd…ed59; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.
- Covered: the owner 0x09fd…ed59 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
