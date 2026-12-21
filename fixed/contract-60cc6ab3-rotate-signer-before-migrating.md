---
id: contract-60cc6ab3-rotate-signer-before-migrating
format: 2
title: Vault factory refuses its signer keys once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key holder moves its account to real code, and each key can be replaced by its own
  signature first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  code: bytecode
  code_url: https://etherscan.io/address/0x60cc6ab378949475a3bc8fe463682d458c0bfe59#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the main or rescue key before moving that key's account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: mainverify
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b6130af60075f9054906101000a90046001600160a01b0316600954600b54868686604051806040016040528060118152602001701cda59db985d1d5c9948195e1c1a5c9959607a1b81525061343056
  says: the main check loads the key in slot 7 (mainSigner), its nonce and timeline, and runs the signature check
  for:
  - evidence-1
  - what
- id: rescueverify
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b6131be60085f9054906101000a90046001600160a01b0316600a54600c54868686604051806040016040528060128152602001711c995cd8dd59481cda59c8195e1c1a5c995960721b81525061343056
  says: the rescue check loads the key in slot 8 (rescueSigner), its nonce and timeline, and runs the signature
    check
  for:
  - evidence-1
  - what
- id: authfail
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 613910909392919063ffffffff16565b90508a6001600160a01b0316816001600160a01b0316146136645760405162461bcd60e51b8152602060048201526009602482015268185d5d1a0819985a5b60ba
  says: the recovered address must equal the expected stored key, else the call reverts with 'auth fail'
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - what
- id: no1271
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: pmcheck
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b6006546001600160a01b03163314610c8b57
  says: a signed function requires the caller to be the operator stored in slot 6 (PM)
  for:
  - what
- id: setsec
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 6d29a2aa2fa9a2a1afa9a4a3a722a960911b602083015291506129809082610935368890038801886140a256
  says: SET_SEC_SIGNER runs the main key's signature check before it stores a new main key
  for:
  - action
  - evidence-2
  - justification
- id: setsecstore
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b600780546001600160a01b0319166001600160a01b038616179055
  says: SET_SEC_SIGNER writes the new main key into slot 7
  for:
  - action
  - evidence-2
  - justification
- id: ownerzero
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 7f6f776e6572206f6e6c792064697361626c65206d61696e207369676e00000000
  says: the owner can only clear the main key, not set a new one ('owner only disable main sign')
  for:
  - notes
- id: rescuesetmain
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 742922a9a1aaa2afa9a2aa2fa9a2a1afa9a4a3a722a960591b60208301529150610cf79082610cf2368690038601866140a2565b61316d56
  says: RESCUE_SET_SEC_SIGNER runs the rescue key's signature check
  for:
  - action
  - evidence-2
  - justification
- id: rescuesetmainstore
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b600780546001600160a01b038681166001600160a01b0319831617909255
  says: RESCUE_SET_SEC_SIGNER then writes a new main key into slot 7
  for:
  - action
  - evidence-2
- id: setrescueowner
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b60085433906001600160a01b031673034a935e37e5c50feb1f1d61d21a341a205d27eb1982011561188d57
  says: a call from the fixed owner 0x034a935e...27ec jumps straight to storing the new rescue key, with no signature
  for:
  - notes
- id: setrescuesig
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 7029a2aa2fa922a9a1aaa2afa9a4a3a722a960791b602083015291506117fe9082610cf2368890038801886140a256
  says: SET_RESCUE_SIGNER from the operator runs the rescue key's signature check before it stores a new rescue
    key
  for:
  - action
  - evidence-2
  - justification
- id: setrescuestore
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b600880546001600160a01b0319166001600160a01b038616179055
  says: the new rescue key is written into slot 8
  for:
  - action
  - evidence-2
  - justification
- id: setpm
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 5b3373034a935e37e5c50feb1f1d61d21a341a205d27ec1461273257
  says: setPrimeMinister may be called only by the fixed owner
  for:
  - notes
- id: setpmstore
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 600680546001600160a01b0319166001600160a01b0392909216919091179055
  says: setPrimeMinister writes the new operator into slot 6
  for:
  - notes
- id: mainsigner
  call: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  fn: mainSigner()(address)
  is: '0xee1d1a3bf7baca3b4ff897115091eceb350eebcf'
  says: the main key stored at the block
  for:
  - evidence-3
- id: rescuesigner
  call: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  fn: rescueSigner()(address)
  is: '0x63f7943753fa80783015f88872e3afd5a647a278'
  says: the rescue key stored at the block
  for:
  - evidence-3
- id: pm
  call: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  fn: PM()(address)
  is: '0x6b99a3735995c8de05239e83a3b2eab8e80d4066'
  says: the operator allowed to send the signed operations at the block
  for:
  - what
- id: mainsignercode
  code: '0xee1d1a3bf7baca3b4ff897115091eceb350eebcf'
  is: empty
  says: the main key's account has no code at the block
  for:
  - evidence-3
- id: rescuecode
  code: '0x63f7943753fa80783015f88872e3afd5a647a278'
  is: empty
  says: the rescue key's account has no code at the block
  for:
  - evidence-3
- id: ownercode
  code: '0x034a935e37e5c50feb1f1d61d21a341a205d27ec'
  is: contract
  says: the fixed owner's account is a contract at the block
  bytes: 16126
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60cc6ab3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: the vault factory accepts operations only with an ECDSA
    signature of its stored main key or rescue key, both accounts without code, and each key can be replaced by
    its own signature. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; a candidate at bytecode level.
    The refuter first disagreed over the real call that fails under EIP-8151, which this address''s gas row carries,
    and then agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the code recovers and requires the stored main or rescue key, no ERC-1271 (mainverify, rescueverify, authfail, no1271); each key can be replaced by signature (setsec, rescuesetmain, setrescuesig)"
  claims: "4aa6045945ab8089654321c498a29bcef40f72cf2a23b80a1af64588b00d435d"
related: []
---

## What happens

This vault factory carries out operations its operator sends with an ECDSA signature of a stored main key or, for rescue steps, of a stored rescue key. If a key holder moves that account to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x60cc6ab378949475a3bc8fe463682d458c0bfe59#code) recovers each signature and requires the stored main or rescue key; it has no ERC-1271 path.
- The [code](https://etherscan.io/address/0x60cc6ab378949475a3bc8fe463682d458c0bfe59#code) lets the main key replace itself, and the rescue key set a new main key or replace itself, each by its signature.
- At the block the main key [0xee1d…ebcf](https://etherscan.io/address/0xee1d1a3bf7baca3b4ff897115091eceb350eebcf) and the rescue key [0x63f7…a278](https://etherscan.io/address/0x63f7943753fa80783015f88872e3afd5a647a278) have no code.

## Reviewer notes

### Mechanism

Unverified; read from the runtime code. A shared check (0x3430) takes an EIP-712 struct (nonce, deadline, timeline, derived key, v, r, s): the deadline must be in the future and at most 1,800 s ahead, the nonce and timeline must match the stored ones, the digest is recovered with OpenZeppelin's ECDSA (precompile 0x01 with all remaining gas, 0x3b02) and the result must equal the expected key, else 'auth fail'. The main wrapper (0x305f) passes mainSigner (slot 7) with nonce slot 9 and timeline slot 0xb; the rescue wrapper (0x316d) passes rescueSigner (slot 8) with slots 0xa and 0xc. Thirteen operations (vault creation, template binding, PM_WITHDRAW_NATIVE/ERC20/ERC223, CALL_EXTERNAL, SET_SEC_SIGNER and others) use the main wrapper; RESCUE_SET_SEC_SIGNER (0x4c4c92fb), SET_RESCUE_SIGNER (0x7c78947d) and TOGGLE_SET_PASSWORD_NONCE_SWITCH use the rescue wrapper. These functions are sent by PM (slot 6), which only OWNER (constant 0x034a935e…27ec, setPrimeMinister 0xe83d5ea5) sets. Rotation: 0xf2737a6e sets slot 7 from PM with the main key's signature, or from OWNER to zero only; 0x4c4c92fb sets slot 7 with the rescue key's signature; 0x7c78947d sets slot 8 from PM with the rescue key's signature (none needed while both keys are zero), or from OWNER with no signature; OWNER is a contract whose code was not read. When the main password switch (slot 0xf, low byte) is on, each main operation also replaces slot 7 with the derived key it carries (0x3677).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the code holds neither 0x1626ba7e nor 0x20c13b0b; its two EXTCODESIZE reads (0x2515, 0x25f1) belong to template binding, not to the signature check.
- Ruled out: a gas amount fixed in the code: the precompile call passes GAS (all remaining gas).
- Ruled out: a fault with nobody migrating: the study's replay of 0x842db3a8…a92a fails under EIP-8151 alone, using 177,092 gas against 168,024 today; that is the sender's gas limit, filed as this address's sender-gas-limits row, not this notice.
- Ruled out: a lost key with no way back: the main key is replaced by its own signature or the rescue key's, and the rescue key by its own; the fixed owner can also set a rescue key directly, but it is a contract whose code was not read, so the card does not rely on it.
- Ruled out: the vaults this factory deploys (ERC-1167 clones by CREATE2) are separate addresses and were not read; this card speaks only of the factory.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
