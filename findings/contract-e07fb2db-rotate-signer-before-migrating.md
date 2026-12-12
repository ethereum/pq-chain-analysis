---
id: contract-e07fb2db-rotate-signer-before-migrating
format: 2
title: SeaMutants signed transfers stop if its verifier key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe07fb2dbe2f4866f837f6a9886ee16adc377fc82'
  code: bytecode
  code_url: https://etherscan.io/address/0xe07fb2dbe2f4866f837f6a9886ee16adc377fc82#code
  proxy_of: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x368e1b2065ff99b4ca481a958a668d5681dbccb2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new verifier key with setVerifier before the current verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  has: 60c95461010090046001600160a01b039081169116146110a05760405162461bcd60e51b815260206004820152601760248201527f424150433a20696e76616c6964207369676e617475726500000000000000000060448201526064016106fc565b6110ab828787611ac156
  says: 'the recovered signer must equal the verifier in slot 0xc9, else ''BAPC: invalid signature''; a match goes
    to the transfer'
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile at address 1, forwarding all gas
  for:
  - evidence-1
- id: signed-sel
  selector: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  fn: transfer(address,uint256,uint256,bytes)
  says: the signed transfer function is in the implementation's code
  for:
  - what
- id: lock
  bytecode: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  has: 5b60ce54604051630948930360e41b81526001600160a01b038581166004830152848116602483015290911690639489303090
  says: ordinary transfers call isTransferUnlocked on the contract stored in slot 0xce
  for:
  - what
- id: lock-target
  storage: '0xe07fb2dbe2f4866f837f6a9886ee16adc377fc82'
  slot: '0xce'
  is: '0x0000000000000000000000003b9edbc42ba4acedb4f2aa290aefbb40cd10fcac'
  says: slot 0xce of the proxy names the lock contract 0x3b9edbc4
  for:
  - what
- id: lock-name
  call: '0x3b9edbc42ba4acedb4f2aa290aefbb40cd10fcac'
  fn: name()(string)
  is: PirateApes
  says: the lock contract is PirateApes
  for:
  - what
- id: verifier
  storage: '0xe07fb2dbe2f4866f837f6a9886ee16adc377fc82'
  slot: '0xc9'
  is: '0x00000000000000000000003ad97de69b7242f9e378f874625190680c2805700b'
  says: the proxy's verifier is 0x3ad97de69b7242f9e378f874625190680c280570, set and non-zero
  for:
  - evidence-1
  - justification
  - what
- id: verifier-code
  code: '0x3ad97de69b7242f9e378f874625190680c280570'
  is: empty
  says: the verifier account has no code at the block
  for:
  - justification
- id: setter
  bytecode: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  has: 5b6109606113bb565b60c980546001600160a01b0390921661010002610100600160a81b031990921691909117
  says: setVerifier runs the onlyOwner check and writes the new verifier into slot 0xc9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  fn: setVerifier(address)
  says: setVerifier is in the implementation's code
  for:
  - evidence-2
- id: owner
  call: '0xe07fb2dbe2f4866f837f6a9886ee16adc377fc82'
  fn: owner()(address)
  is: '0xe23159ea1f120449f07c4ab27e5ef1a820d1eb44'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0xe23159ea1f120449f07c4ab27e5ef1a820d1eb44'
  min: 1202
  says: the owner is an account that has sent 1,202 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: holder
  call: '0xe07fb2dbe2f4866f837f6a9886ee16adc377fc82'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x31bfae194be986bb67c2e712d564eab60bc1083b'
  says: tokens belong to holders other than the owner
  for:
  - whose
- id: no1271
  selector: '0xaeb60740bac57e2fb2702dae081c79cd4dba694d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e07fb2db, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the SeaMutants proxy accepts
    a signed transfer only from the verifier key in slot 0xc9 (no code, nonce 0); the live owner (1,202 transactions)
    replaces it with setVerifier. Plain transfers by unlocked holders remain a direct path. No ERC-1271 path in
    the bytecode. Refuter agreed; no corrections. Open: whether the signed transfer is still used and who holds
    the verifier key.'
- who: "reader-78"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing bytecode, storage or call check: the signed transfer requires the signer to equal the verifier in slot 0xc9 (no code), recovery goes through the precompile with no ERC-1271 selector, and the live owner can replace the verifier with setVerifier. A PQ-17 notice at INFORMATIONAL; a candidate because the evidence is bytecode only."
  claims: "5af016a4aa8637a8029ba43977fa19d4d39df0afda14fb539ee5268dfc8504c9"
related: []
---

## What happens

SeaMutants lets a holder move a token with a signature from its stored verifier key, which skips the PirateApes lock check that ordinary transfers make. If the verifier's account takes real code, signed transfers fail until the owner sets a new verifier.

## Evidence

- The [contract code](https://etherscan.io/address/0xaeb60740bac57e2fb2702dae081c79cd4dba694d#code) recovers the signer with ECDSA and requires it to equal the stored verifier, else it reverts.
- setVerifier, callable only by the [owner](https://etherscan.io/address/0xe23159ea1f120449f07c4ab27e5ef1a820d1eb44), replaces the verifier key.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xaeb60740. transfer(address,uint256,uint256,bytes) (selector 0xdabd76e9, body at 0x0f87) checks the deadline, hashes the caller, recipient, token id and deadline with the Ethereum signed-message prefix, recovers the signer through the precompile (STATICCALL to 0x01 with all gas) and compares it with the address packed above the low byte of slot 0xc9 (bytes at 0x103f); on a mismatch it reverts 'BAPC: invalid signature', on a match it jumps straight to the internal transfer at 0x1ac1. transferFrom and safeTransferFrom reach 0x1ac1 only after calling isTransferUnlocked (0x94893030) on the contract in slot 0xce, PirateApes, and revert 'MUT: owner is locked for transfer' when it says no; 0x1ac1 itself does not make that call (the only callers of 0x12e3 are at 0x0891 and 0x1921). setVerifier (0x5437988d, body at 0x0958) runs the onlyOwner check at 0x13bb (slot 0x33) and writes the new address into slot 0xc9. At block 26,438,999 slot 0xc9 holds verifier 0x3ad97de6...0570, an address with no code and nonce 0; the owner 0xe23159ea...eb44 has no code and nonce 1,202.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the selector 0x1626ba7e is absent from the implementation and the recovered address is compared directly with the stored verifier.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (bytes at 0x21f0), so nothing breaks under the change with nobody migrating.
- Ruled out: an unset or contract key: slot 0xc9 holds a non-zero verifier address with no code at the block.
- Ruled out: a direct path: holders whose transfers PirateApes reports unlocked can still use transferFrom without a signature (a transferFrom by the holder of token 2 succeeds in a call at the block); the signed transfer is the only route that skips the lock check.
- Ruled out: the proxy admin 0x368e1b20 can also upgrade the code, a second way to replace the verifier check.

### Questions

- Is the signed transfer still used, and which holders does PirateApes report as locked? Reading this needs the proxy's Transfer logs and the transactions that called selector 0xdabd76e9.
- Who holds the verifier key 0x3ad97de69b7242f9e378f874625190680c280570 (the team or a signing service)? It has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
