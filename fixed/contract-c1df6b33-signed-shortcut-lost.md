---
id: contract-c1df6b33-signed-shortcut-lost
format: 2
title: Smart account's signed requests stop if its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: the owner keeps the direct call, and an EIP-7702 delegation still
  signs.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  code: bytecode
  code_url: https://etherscan.io/address/0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60#code
  proxy_of: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  copies: 1
  upgradeable: 'yes'
  admin: '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Switch relayed and forwarded requests to direct calls from the owner before its account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 82805260015afa
  says: the recovery is a STATICCALL to the ecrecover precompile (address 1) with all remaining gas, not a fixed
    amount
  for:
  - evidence-1
  - justification
  - what
- id: tryrec
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b611d3b611d3082516115c0565b602083015190612734565b906004811015611e1f5780611df157
  says: the signed path hashes the request, recovers its signer from the 65-byte signature and reverts on any recovery
    error
  for:
  - evidence-1
  - what
- id: signedcheck
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b03821614908115611da957501590565b
  says: the recovered address is compared with the owner stored in OpenZeppelin's Ownable slot
  for:
  - evidence-1
  - justification
  - what
- id: authsig
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b6110329150611dea906001600160a01b03166000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f00602052604060002090565b5460ff169056
  says: failing the owner match, the recovered address is looked up in the authorized-address mapping
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code holds no ERC-1271 selector, plain or shifted, so no signer is asked through its code
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 20c13b0b
  says: the legacy ERC-1271 selector is absent too
  absent: true
  for:
  - evidence-1
  - what
- id: relay
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 63bfd5b31014610146
  says: selector 0xbfd5b310 (a request and a signature) is dispatched
  for:
  - what
- id: relaybody
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 610019926004610fa392369201016104ad565b6020820152611d1956
  says: 0xbfd5b310 decodes the request and signature and goes straight to the signed path, with no check on the
    caller
  for:
  - what
- id: fwdsel
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 63805f21321461015f
  says: onReport(bytes,bytes), selector 0x805f2132, is dispatched
  for:
  - what
- id: fwdonly
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f78159b6b7bbe5b8629f9ee63817cdf2a21df99db55ddaec4c93f2086f44b61005416330361097f57
  says: onReport reverts unless the caller is the stored forwarder
  for:
  - what
- id: fwdbody
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 81610b2191610019930190610e9a565b611d1956
  says: onReport then decodes a request and signature and runs the same signed path
  for:
  - what
- id: directsel
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 63a196439014610150
  says: selector 0xa1964390 (a request with no signature) is dispatched
  for:
  - evidence-2
  - what
- id: direct
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300541633148015610e04575b15610dd657
  says: 0xa1964390 runs only if the caller is the owner or, failing that, an authorized address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directexec
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: '6100199061246556'
  says: 0xa1964390 then runs the same execution routine as the signed path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guards
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b60208101516001600160a01b0316308103612419575060608101805151156123ea575151603281116123b357
  says: both paths require the request to name this account and to hold between 1 and 50 calls
  for:
  - evidence-2
  - what
- id: nonce
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 002090565b54612385576040810151908115158061237c575b61234657505056
  says: both paths refuse a used nonce and a deadline that has passed (a zero deadline never expires)
  for:
  - what
- id: onlyowner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054163303611a5a57
  says: the owner gate compares the caller with the stored owner
  for:
  - notes
- id: authset
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 63e62b774314610137
  says: selector 0xe62b7743 (address, bool) is dispatched
  for:
  - notes
- id: authsetowner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b611298565b
  says: 0xe62b7743 starts at 0x1298, which calls the owner gate before writing the authorized-address mapping
  for:
  - notes
- id: impl
  storage: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  says: the account's EIP-1967 implementation slot points at this code
  for:
  - what
- id: proxycode
  code: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  is: contract
  bytes: 145
  says: the account is a 145-byte EIP-1967 proxy
  for:
  - notes
- id: owner
  call: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  fn: owner()(address)
  is: '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
  says: the account's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
  is: empty
  says: 'the owner holds no code: a plain key that can sign today'
  for:
  - what
- id: ownerauth
  call: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  data: '0x114a8819000000000000000000000000477ecb7b245d45f904a15e6d4263b177bf2806d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner is also in the authorized-address mapping
  for:
  - what
- id: init
  storage: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x1'
  says: the account is initialized (version 1, not initializing), so it cannot be initialized again
  for:
  - what
- id: fwd
  call: '0xc1df6b3362b0540f42deb3df8894b4d9cca6fc60'
  data: '0x44ab613f'
  is: '0x0000000000000000000000007265cb8a99b8121ec916f03d93d4849cff6ec3cd'
  says: the forwarder allowed to call onReport
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c1df6b33, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Smart account proxy over unverified implementation 0xba53172b (bytecode evidence, candidate): signed
    requests recover the signer with ecrecover and accept only the owner or an allowed signer, no ERC-1271 path,
    while the same request runs for them by a direct call, so the issue is signed-shortcut-lost (PQ-19), INFORMATIONAL,
    not rotate-signer-before-migrating. Live at block 26438999: an allowed signer without code is set. whose left
    as a question. Corrections: claims of use and signer counts not backed by a check were dropped. Refuter agreed;
    card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover-only signed paths (0xbfd5b310, onReport) for owner/authorized, no ERC-1271, and a direct twin 0xa1964390; node shows owner is a plain key, live"
  claims: "f34823d8231af9012d56cd961b350032934fe0c6f15a91267a5b9a0139523841"
related: []
---

## What happens

This smart account runs batches of calls that its owner or an authorized address signs with ECDSA; anyone, or a set forwarder, relays them. It never asks a signer's code: an owner moving to real code loses signed requests but can still make the same calls directly. At the block its owner can sign.

## Evidence

- [The code](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) recovers the signer with ecrecover and accepts only the owner or an authorized address; no ERC-1271 call.
- [The same code](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) runs the same request with no signature when the owner or an authorized address calls it directly.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode of the implementation behind this EIP-1967 proxy. Signed path: 0xbfd5b310 (anyone may call) and onReport 0x805f2132 (only the stored forwarder) decode a request (nonce, account, deadline, calls) and a signature and reach 0x1d19: the request must name this account, hold 1 to 50 calls, carry an unused nonce and an unexpired or zero deadline; the EIP-712 hash is recovered by ecrecover (all gas forwarded, errors revert); the signer must equal owner() or be in the authorized mapping (getter 0x114a8819). The routine then marks the nonce and makes each call. Direct twin: 0xa1964390 takes the same request with no signature, requires msg.sender to be the owner or authorized, and runs the same checks and execution. The owner (Ownable, transferOwnership and renounceOwnership) sets the forwarder (0x584465f2), the authorized mapping (0xe62b7743) and upgrades (UUPS). No pause, phase or cap guards the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither the final nor the legacy selector is in the code, plain or shifted.
- Ruled out: A fixed gas amount on the recovery: the precompile call forwards all remaining gas.
- Ruled out: A stored key the wallet refuses until rotated: the owner and authorized addresses keep the same act by direct call, so the issue is a lost signed shortcut, not a rotation notice.
- Ruled out: A replay: none cited; the account's one known request is not tied to a path by any check.

### Questions

- Which addresses besides the owner are in the authorized mapping? Only its events list them.
- Whose money it is: no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
