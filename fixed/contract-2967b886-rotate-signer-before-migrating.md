---
id: contract-2967b886-rotate-signer-before-migrating
format: 2
title: Signer key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting once the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  code: bytecode
  code_url: https://etherscan.io/address/0x2967b886286ec681ca67b1117c5cff83af7bdaff#code
  proxy_of: '0xde70edd0ddb17cc3a61e3be124c06461f954ad77'
  copies: 2
  family: bcf409f3aaa0b6e0b61c8298e7ac1522
  upgradeable: 'yes'
  admin: '0x666d052324d195906bbdbdc4af8ee9c64a48e33e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setTrustedSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: tsigner
  call: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  fn: trustedSigner()(address)
  is: '0x4f4e40360B7bdCC6920538b574794507d9CE7D59'
  says: the stored trusted signer is this address
  for:
  - what
- id: badsig
  call: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  data: '0x1a8359f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000036000000000000000000000000000000000000000000000000000000000000003a08bfe510742e2d3a2324a31224aa2d6a92a307dc175183e88dd387cf093fe08b60000000000000000000000000000000000000000000000000068ce17fcdfc000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000003e00000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000750414d50696e6700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000450414d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005268747470733a2f2f696d672e70616d702e696e672f75706c6f6164732f312f3078666538326345343931663635393665463944384335353430313531433533323362384465343736302f6c6f676f2e6a70670000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005468747470733a2f2f696d672e70616d702e696e672f75706c6f6164732f312f3078666538326345343931663635393665463944384335353430313531433533323362384465343736302f62616e6e65722e6a7067000000000000000000000000000000000000000000000000000000000000000000000000000000000000001868747470733a2f2f782e636f6d2f50414d50646f74494e470000000000000000000000000000000000000000000000000000000000000000000000000000001768747470733a2f2f742e6d652f70616d70646f74696e67000000000000000000000000000000000000000000000000000000000000000000000000000000001168747470733a2f2f70616d702e696e672f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc65a84b56dbb2c4c2882c625bb3d9bd7daf1d015316b1bb8a7d556e0bb5a29318ab8dae2d0f8d152373664b4f546a2c198a2837ba8c739cbcece9ea75eac2d01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'E53: Invalid signature'
  says: a real launch call with a changed expiry, so its signature is not the signer's, reverts as an invalid signature
  for:
  - what
- id: signer-eoa
  code: '0x4f4e40360b7bdcc6920538b574794507d9ce7d59'
  is: empty
  says: the signer is a plain account with no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x4f4e40360b7bdcc6920538b574794507d9ce7d59'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: ecrec
  bytecode: '0xde70edd0ddb17cc3a61e3be124c06461f954ad77'
  has: 60015afa15
  says: the implementation calls address 1 (ecrecover) with all gas
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xde70edd0ddb17cc3a61e3be124c06461f954ad77'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0xde70edd0ddb17cc3a61e3be124c06461f954ad77'
  fn: setTrustedSigner(address)
  says: the implementation has setTrustedSigner
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  data: '0x56a1c70100000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x666d052324D195906BbDbdc4AF8eE9C64A48E33e'
  is: 0x
  says: the owner can call setTrustedSigner
  for:
  - action
  - justification
  - what
- id: setter-stranger
  call: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  data: '0x56a1c70100000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: another account is refused with OwnableUnauthorizedAccount
  for:
  - action
  - what
- id: owner
  call: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  fn: owner()(address)
  is: '0x666d052324D195906BbDbdc4AF8eE9C64A48E33e'
  says: the owner is this address
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x666d052324d195906bbdbdc4af8ee9c64a48e33e'
  min: 14
  says: the owner has sent transactions
  for:
  - what
- id: tx-use
  tx: '0x6bc7dbb5d32d1265e270c713a8ed2d37e9cee069dce2cfb894337e8fee9386fa'
  to: '0x2967b886286ec681ca67b1117c5cff83af7bdaff'
  ok: true
  says: a call to the signed function succeeded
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
- who: r-2967b886, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signer key must be rotated before its account moves to real code. Its signed function checks that
    an ECDSA signature recovers to the stored trusted signer, an address that has sent no transaction. A signer
    account that takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the
    signer with setTrustedSigner. Replace the signer with setTrustedSigner before that key''s account takes real
    code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its signed function checks that an ECDSA signature recovers to the stored trusted signer, an address that has sent no transaction. A signer account that takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setTrustedSigner.

## Evidence

- [This transaction](https://etherscan.io/tx/0x6bc7dbb5d32d1265e270c713a8ed2d37e9cee069dce2cfb894337e8fee9386fa) called the signed function and succeeded.
- The [implementation's bytecode](https://etherscan.io/address/0xde70edd0ddb17cc3a61e3be124c06461f954ad77#code) recovers signatures with the ecrecover precompile and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation (read from its bytecode). The external function 0x1a8359f0 takes a struct with a nonce and an expiry, reads storage slot 0x10 (trustedSigner), and when it is non-zero requires block.timestamp <= expiry (E50), the caller's nonce (E51), then recovers the signer of an EIP-712 digest (which includes the caller) through OpenZeppelin-style ECDSA (STATICCALL to address 1 forwarding all gas) and requires it equals slot 0x10 (E53 if not, E54 if recovery fails). That verification routine has one caller. setTrustedSigner(0x56a1c701) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7), refuses zero (E32) and writes slot 0x10. With a zero signer the check is skipped, but the setter cannot set zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent, and the only EXTCODESIZE in the signature path's neighbourhood belongs to the proxy upgrade code.
- Ruled out: A zero signer (check skipped): slot 0x10 holds the signer, and the setter reverts with E32 for zero.
- Ruled out: Fixed gas to the precompile: the call forwards all gas (GAS opcode), so nothing fails under the change by itself.
- Ruled out: The owner is out of reach: it has sent transactions (nonce 14) and carries an EIP-7702 delegation, which EIP-8151 still recovers; the setter checks msg.sender, not a signature.
- Ruled out: Other copy: the study lists one more address with the same code; its state is not read here.

### Questions

- What act does 0x1a8359f0 perform, and is there another function that does the same without a signature? The implementation is unverified; only the signed path was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
