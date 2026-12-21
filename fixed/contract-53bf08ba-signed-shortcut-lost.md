---
id: contract-53bf08ba-signed-shortcut-lost
format: 2
title: Lowkey token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve spenders by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  code: bytecode
  code_url: https://etherscan.io/address/0x53bf08babec58850db9fd1afbe5e6e4226846dea#code
  copies: 2
  family: a2287adc11d560500c01cf5151f7dfdc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders with a direct approve call instead of permit once a holder account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  is: contract
  bytes: 4573
  says: the address runs 4,573 bytes of code, the code the dossier hashes
  for:
  - notes
- id: name
  call: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: name()(string)
  is: Lowkey
  says: the token calls itself Lowkey
  for:
  - what
- id: permit-sel
  selector: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash before its ecrecover call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  bytecode: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: approve(address,uint256)
  says: the code dispatches approve, which a holder calls directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-tx
  tx: '0xda1846701b8b787c24a8179a67803a88f831cd50d0ab1abfd9aabf82b99de3c4'
  to: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  ok: true
  says: a holder set an allowance by a direct approve call that succeeded
  for:
  - action
  - evidence-2
- id: holder-balance
  call: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4feae9b9539d9834778a3d18c3635a8fe7f4ecb4'
  is: '59999999999999999999999'
  says: the deployer holds all but one wei of the 60,000-token supply
  for:
  - what
- id: holder-permit-nonce
  call: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: nonces(address)(uint256)
  args:
  - '0x4feae9b9539d9834778a3d18c3635a8fe7f4ecb4'
  is: '0'
  says: the largest holder has never used permit
  for:
  - what
- id: no-owner
  selector: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x53bf08babec58850db9fd1afbe5e6e4226846dea'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-53bf08ba, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c5c1a23e80350bc67141b7d43bec02927f7dfe8fffd7712e63cfe6084d47968b"
related: []
---

## What happens

The Lowkey token grants an allowance by an ECDSA-signed permit or a direct approve call. Permit never asks an account with real code, so such a holder loses it; an EIP-7702 delegation keeps working. Permit is live, with no owner or pause; its largest holder has never used it.

## Evidence

- [Bytecode](https://etherscan.io/address/0x53bf08babec58850db9fd1afbe5e6e4226846dea#code): permit hashes the EIP-2612 typed data, recovers the signer with ecrecover and has no ERC-1271 call.
- [A direct approve](https://etherscan.io/tx/0xda1846701b8b787c24a8179a67803a88f831cd50d0ab1abfd9aabf82b99de3c4) by the largest holder sets an allowance without any signature.

## Reviewer notes

### Mechanism

Unverified, non-upgradeable token (4,573 bytes, no proxy, no owner function). permit(0xd505accf) reverts past its deadline, increments nonces[owner] (slot 5), builds the EIP-2612 struct hash with the Permit typehash and an EIP-712 domain, calls the ecrecover precompile with all remaining gas, and reverts unless the recovered address is nonzero and equal to owner; it then writes allowance[owner][spender] (slot 4) and emits Approval. There is no EXTCODESIZE branch and no isValidSignature call. approve(0x095ea7b3) writes allowance[msg.sender][spender] directly. Read from the disassembly of the code at the block, whose keccak equals the dossier's code hash.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code, and permit has no other branch after the recovery.
- Ruled out: a fixed gas amount on the recovery: the call to the precompile passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: the other external calls: transfer and transferFrom ask a fixed contract (0xe9ff79ad...) whether the sender is barred, and afterwards call a second fixed contract (0x5bb1af9c...) with 42,000 gas whose failure is tolerated; neither calls the recovery precompile, so EIP-8151 does not touch them.
- Ruled out: a copy of this code exists at one more address (the dossier names none); this card covers this address only.

### Questions

- Whose money is at stake: the address holds nothing itself, and the largest holder, which deployed the token and holds all but a fraction of the supply, may be its operator; whether other holders exist needs the Transfer logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
