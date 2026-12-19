---
id: contract-1f545252-rotate-signer-before-migrating
format: 2
title: Swap referral signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f545252303ce403588162b41478fb6642cb05bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f545252303ce403588162b41478fb6642cb05bc#code
  copies: 2
  family: 7db8e9551fbe7425674407f8307c4010
  upgradeable: 'no'
  admin: '0xe57dafc1364757f2e9d9a5cc3362d43157fb6130'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setDAppSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 82805260015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 5b6004546001600160a01b03908116911603610de257
  says: the recovered address is compared with storage slot 4 and a mismatch jumps to the 'Invalid signature' revert
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 70496e76616c6964207369676e6174757265
  says: the revert reason 'Invalid signature' is in the code
  for:
  - evidence-1
- id: referrer-branch
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 610120516001600160a01b0316610c94575b
  says: the signature block is entered only when the referrer argument is non-zero; otherwise the swap continues
  for:
  - what
- id: no-1271
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 61132f61157f565b6001600160a01b0316801561135a576bffffffffffffffffffffffff60a01b6004541617600455
  says: setDAppSigner runs the owner check, requires a non-zero address and writes it to storage slot 4
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  bytecode: '0x1f545252303ce403588162b41478fb6642cb05bc'
  has: 5b5f546001600160a01b0316330361159257565b63118cdaa760e01b
  says: the owner check compares the caller with storage slot 0 and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
- id: selector-setter
  selector: '0x1f545252303ce403588162b41478fb6642cb05bc'
  fn: setDAppSigner(address)
  says: setDAppSigner is in the dispatcher
  for:
  - evidence-2
- id: owner
  call: '0x1f545252303ce403588162b41478fb6642cb05bc'
  fn: owner()(address)
  is: '0xe57dafc1364757f2e9d9a5cc3362d43157fb6130'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x1f545252303ce403588162b41478fb6642cb05bc'
  slot: '0x4'
  is: '0x000000000000000000000000e57dafc1364757f2e9d9a5cc3362d43157fb6130'
  says: the stored signer is the owner's address
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xe57dafc1364757f2e9d9a5cc3362d43157fb6130'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xe57dafc1364757f2e9d9a5cc3362d43157fb6130'
  min: 513
  says: 'the owner and signer account has sent 513 transactions: it is live'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1f545252, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the swap contract checks the
    ECDSA signer in slot 4 only on swaps that name a referrer (no ERC-1271 path, 300-second expiry); the signer
    is the owner, a live account, which can replace it with setDAppSigner by a direct call. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: swaps naming a referrer need an ECDSA signature equal to the signer in slot 4, others need none, and the live owner replaces the signer with setDAppSigner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "fc7fe6061c2539b60d5283793f6a0beb4924ef0ef62db7d4c092d4f527f66062"
related: []
---

## What happens

This swap contract checks an ECDSA signature from one stored signer key only on swaps that name a referrer; swaps without a referrer need no signature. If the signer's account takes real code, swaps with a referrer revert; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1f545252303ce403588162b41478fb6642cb05bc#code) recovers the signer with ecrecover and compares it with the stored signer; it has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xe57dafc1364757f2e9d9a5cc3362d43157fb6130), an account without code that is also the signer, can replace the signer with setDAppSigner.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (decompiler output used as a lead). The swap function (selector 0x7c452d5c, last argument bytes) loads the referrer argument; when it is non-zero it requires referrer != caller, hashes (caller, referrer, a timestamp argument), wraps it with the Ethereum Signed Message prefix, recovers the signer through OpenZeppelin ECDSA (STATICCALL to address 1 with all remaining gas) and compares the result with storage slot 4, reverting with 'Invalid signature' on a mismatch; the timestamp must be within 300 seconds ('Token expired'). With a zero referrer the signature block is skipped. setDAppSigner (0x4143c1aa) is guarded by the Ownable check on slot 0 and writes a non-zero address into slot 4. At block 26,438,999 slot 4 and owner() are the same address, 0xe57d...6130, which has no code and nonce 513. The owner check uses the caller, so the owner can still call setDAppSigner after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the call to address 1 passes GAS (all remaining gas), so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: a proxy or implementation-only address: the code has no DELEGATECALL and no upgrade selector, and owner and signer are set in this address's own storage.
- Ruled out: a lost setter: setDAppSigner writes slot 4 behind the owner check, and the owner is a live account with nonce 513.
- Ruled out: activity and use: the dossier holds no leads on calls or recoveries for this address, so the card says nothing about its use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
