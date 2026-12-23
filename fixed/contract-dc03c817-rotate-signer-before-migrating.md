---
id: contract-dc03c817-rotate-signer-before-migrating
format: 2
title: Trade executor stops accepting intents if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  code: bytecode
  code_url: https://etherscan.io/address/0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369#code
  proxy_of: '0xc4a89921dd236e51b07e6d87eabddf33e0e1e4a6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6cec18502844d73949bc98e518342add4f39cd6e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc4a89921dd236e51b07e6d87eabddf33e0e1e4a6'
  has: 60015afa
  says: the implementation calls the ecrecover precompile forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp-slot2
  bytecode: '0xc4a89921dd236e51b07e6d87eabddf33e0e1e4a6'
  has: 6002546001600160a01b0316
  says: the implementation reads the address in slot 2 to compare with the recovered signer
  for:
  - evidence-1
  - what
- id: sim-ok
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  data: '0x43ac6a3900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041f076ae6c050ff05e422669650a43b9d9b7081bea4ecc3e6b3a84f0b8cef65d1279498245c120b3696df68d19c319e52e12d4b11ada886bde64ac61abfebde5d31b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'with slot 2 set to a test key, the intent check accepts that key''s ECDSA signature: the recovered address
    is compared with slot 2'
  for:
  - evidence-1
  - justification
  - what
- id: sim-no
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  data: '0x43ac6a3900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041f076ae6c050ff05e422669650a43b9d9b7081bea4ecc3e6b3a84f0b8cef65d1279498245c120b3696df68d19c319e52e12d4b11ada886bde64ac61abfebde5d31b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: at the real state the same signed intent is refused, since the stored signer is another key
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  fn: signer()(address)
  is: '0x6cec18502844d73949bc98e518342add4f39cd6e'
  says: the stored signer key
  for:
  - action
  - evidence-2
- id: slot2
  storage: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  slot: 2
  is: '0x0000000000000000000000006cec18502844d73949bc98e518342add4f39cd6e'
  says: slot 2 holds the signer
  for:
  - notes
- id: owner
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  fn: owner()(address)
  is: '0x6cec18502844d73949bc98e518342add4f39cd6e'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
- id: signer-eoa
  code: '0x6cec18502844d73949bc98e518342add4f39cd6e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: setsigner-owner
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  fn: setSigner(address)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x6cec18502844d73949bc98e518342add4f39cd6e'
  is: []
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  fn: setSigner(address)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x71d78b12'
  says: anyone else is refused (NOT_OWNER)
  for:
  - action
  - evidence-2
  - what
- id: setter-sel
  selector: '0xc4a89921dd236e51b07e6d87eabddf33e0e1e4a6'
  fn: setSigner(address)
  says: the implementation has setSigner
  for:
  - notes
- id: paused
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  fn: paused()(bool)
  is: false
  says: the executor is not paused at the block
  for:
  - notes
- id: not-park
  call: '0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369'
  fn: name()(string)
  reverts_with: '0x9131f294'
  says: 'the proxy does not answer name(): the PARK token source is not the code that runs'
  for:
  - notes
- id: no-permit
  selector: '0xc4a89921dd236e51b07e6d87eabddf33e0e1e4a6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the implementation has no permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dc03c817, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running unverified intent-executor code: a signed intent is accepted only when ecrecover
    matches the signer in slot 2, with no ERC-1271 or code-size branch; the live owner (the same account as the
    signer) can replace it with setSigner. LOW to INFORMATIONAL: a migration notice, kept a candidate because the
    code is unverified. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks back the ecrecover call and the comparison with slot 2, simulated calls show acceptance with the stored signer and refusal when it changes, and setSigner succeeds only for the owner, a live account with no code. A candidate INFORMATIONAL notice fits unverified code."
  claims: "4f4794c3f274ef413b27a4251b0fa5a22e4654b223cb4546f62729cef3310458"
related: []
---

## What happens

This proxy runs unverified code that accepts trade intents signed by one stored signer key, recovered with ECDSA. If the signer's account takes real code, its intents stop being accepted; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- [The code behind the proxy](https://etherscan.io/address/0xc4a89921dd236e51b07e6d87eabddf33e0e1e4a6#code) recovers an intent's signer with ecrecover and compares it with the signer held in storage.
- [signer() and owner()](https://etherscan.io/address/0xdc03c8170a6ed7ccf11683936318bd9c8c8b3369#readProxyContract) both return one account with no code; setSigner succeeds only for the owner.

## Reviewer notes

### Mechanism

The proxy delegates to 0xc4a89921 (unverified, UUPS). An internal check (reached from the view 0x43ac6a39, from isValidSignature 0x1626ba7e and from the flash-loan callback) returns false when paused (slot 3 bit 160), when the intent's deadline (field 13) has passed, or when its nonce (field 12) is used; otherwise it builds the EIP-712 digest from INTENT_TYPEHASH and intentDomainSeparator(), recovers a 65-byte signature with OpenZeppelin's tryRecover (precompile 1, all gas forwarded) and compares the result with the address in slot 2, which signer() returns. A simulated call with slot 2 overridden to a test key accepts that key's signature over a built intent; the same call at the real state returns false. setSigner (0x6c19e783) writes the signer and reverts NOT_OWNER for anyone but owner(). At the block the owner, the signer and the treasury are the same account, which has no code and nonce 9. paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: the signature check runs tryRecover and compares with slot 2, with no call to the signer (bytecode read from 0x2596 to 0x25fc).
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards GAS (60 01 5a fa).
- Ruled out: The PARK token source in the proxy's verified bundle is not the code that runs: name() reverts with 0x9131f294 and the permit selector is absent from the implementation.
- Ruled out: Unused implementation: this address is the proxy in use, with signer, owner and quoter set in its own storage.
- Ruled out: A direct path for the same act: among the 33 selectors, the signer or owner can only approve a token to the vault relayer (0x0e0ab3a6), pause, and set addresses; cycles enter through the flash-loan callback, which checks the intent signature (decompiler reading, not a check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
