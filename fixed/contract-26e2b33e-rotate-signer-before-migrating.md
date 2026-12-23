---
id: contract-26e2b33e-rotate-signer-before-migrating
format: 2
title: Name resolver stops answering if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x26e2b33ed616fb9a486884348553a8aff93141e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x570fa9e8d080aa3ebef850f4698302de865fada8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer key with setSigner (owner only) before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  has: 60015afa
  says: the signature is recovered with a staticcall to the precompile at address 1, forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  has: 01546001600160a01b03166001600160a01b0390911603610817
  says: the recovered address is compared with the address stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  has: 638baa579f60e01b
  says: a mismatch ends in a revert with a custom error
  for:
  - evidence-1
  - what
- id: signer-now
  call: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  fn: signer()(address)
  is: '0x1b71dfa2b68bf74640b2f8d5ce2728d86b2a7f56'
  says: the stored signer at the block is this address
  for:
  - what
- id: set-signer
  bytecode: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  has: 02546001600160a01b0391908216330361029557816001549116809282167f2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb5f80a36001600160a01b0319161760015500
  says: setSigner writes slot 1 only when the caller is the address in slot 2
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  fn: owner()(address)
  is: '0x570fa9e8d080aa3ebef850f4698302de865fada8'
  says: the owner is this address
  for:
  - notes
- id: owner-eoa
  code: '0x570fa9e8d080aa3ebef850f4698302de865fada8'
  is: empty
  says: the owner account has no code, so a key can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-tx
  tx: '0x4ccb0c68bdde6b1a8b4c7f33eac70400692874e0baba4c4317028eb8fd03632f'
  to: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  ok: true
  says: the owner's call to this contract succeeded
  for:
  - evidence-2
- id: gateway-fn
  selector: '0x26e2b33ed616fb9a486884348553a8aff93141e8'
  fn: setGatewayUrl(string)
  says: the function that call used sets the gateway URL
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-26e2b33e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Name resolver stops answering if its signer key''s account takes real code. This resolver answers
    name lookups with a reply signed off chain by one stored key, recovered with ECDSA. If that key''s account takes
    real code, lookups revert until the owner replaces it; an EIP-7702 delegation keeps working. Replace the signer
    key with setSigner (owner only) before the signer''s account takes real code. INFORMATIONAL PQ-17 (candidate),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

This resolver answers name lookups with a reply signed off chain by one stored key, recovered with ECDSA. If that key's account takes real code, lookups revert until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [The contract](https://etherscan.io/address/0x26e2b33ed616fb9a486884348553a8aff93141e8#code) compares the address recovered from the signature with the stored signer and reverts if they differ.
- [A transaction from its owner](https://etherscan.io/tx/0x4ccb0c68bdde6b1a8b4c7f33eac70400692874e0baba4c4317028eb8fd03632f) sets the gateway URL; the owner's account has no real code.

## Reviewer notes

### Mechanism

Unverified, 3,380 bytes; judged from bytecode (selectors resolved with cast 4byte). resolveWithProof(bytes,bytes) (0xf4d4d2f8) decodes the signed reply, requires its expiry not passed, hashes it with the Ethereum signed-message prefix, recovers with the precompile at 0x01 (the only call opcode in the code, all remaining gas forwarded) and compares the result with storage slot 1; a mismatch reverts with a custom error. setSigner(address) (0x6c19e783) writes slot 1 and is gated on the caller equalling slot 2 (the owner). The owner is an account with no code that has sent 8 transactions; the signer has no code and has sent none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with real code: the code has one call opcode, the 0x01 staticcall; no other call.
- Ruled out: A direct path without the signature: only setSigner changes the key and it needs the owner.
- Ruled out: Fixed gas: the staticcall forwards all remaining gas, so no gas fault.
- Ruled out: The only transaction in the 90 days to the block is the owner's setGatewayUrl; name lookups are read calls and leave no transactions, so how much the resolver is used is not shown. The card states only what the code does.
- Ruled out: Who holds the signer key is not shown by the chain; the gateway URL points to a service, which is a lead only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
