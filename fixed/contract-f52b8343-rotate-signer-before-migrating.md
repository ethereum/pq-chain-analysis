---
id: contract-f52b8343-rotate-signer-before-migrating
format: 2
title: Quote signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed quotes stop working if the signer takes real code; the live owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  code: bytecode
  code_url: https://etherscan.io/address/0xf52b83431edea3af4eaf3662d5c96834fb5f7748#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the quote signer with setQuoteSigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 60015afa
  says: the recovery is a call to precompile 1 forwarding all gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 5b6005546001600160a01b039081169116036114e957
  says: the recovered address is compared with storage slot 5 and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 638baa579f60e01b5f5260045ffd
  says: the mismatch target reverts with a custom error
  for:
  - what
- id: zero
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 5f516001600160a01b038116156125f7
  says: a zero recovered address is flagged as an error
  for:
  - what
- id: invalid
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 63f645eedf60e01b5f5260045ffd
  says: the flagged error reverts with ECDSAInvalidSignature
  for:
  - what
- id: no1271
  selector: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: signer
  call: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  fn: quoteSigner()(address)
  is: '0xfe25736fff2f7a3202c0e607ed386841d9d152c3'
  says: the stored quote signer
  for:
  - evidence-1
- id: setter
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 5b5f546001600160a01b0316330361168157565b
  says: the owner-only check passes only for the caller equal to storage slot 0
  for:
  - action
  - justification
  - what
- id: setter2
  bytecode: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  has: 600580546001600160a01b031916821790557ff5550c5eea19b48ac6eb5f03abdc4f59c0a60697abb3d973cd68669703b5c8b95f80a2
  says: setQuoteSigner writes the new signer to storage slot 5 and logs it
  for:
  - notes
- id: owner
  call: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  fn: owner()(address)
  is: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
  says: the owner who can replace the signer
  for:
  - action
  - what
- id: owner-live
  nonce: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: use
  tx: '0x4fc86e40df1695b80f41485c057613be6c0e051fe44f25d1d718618fdf83dd08'
  to: '0xf52b83431edea3af4eaf3662d5c96834fb5f7748'
  ok: true
  says: a call to the quote function succeeded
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
- who: r-f52b8343, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Quote signer must be rotated before its account takes real code. The quote function recovers each
    quote''s signer with ECDSA and reverts unless it is the stored quote signer. If that signer''s account takes
    real code, EIP-8151 makes recovery fail and the call reverts; an EIP-7702 delegation keeps working. The owner
    can replace the signer. Replace the quote signer with setQuoteSigner before that signer''s account takes real
    code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The quote function recovers each quote's signer with ECDSA and reverts unless it is the stored quote signer. If that signer's account takes real code, EIP-8151 makes recovery fail and the call reverts; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [The contract's code](https://etherscan.io/address/0xf52b83431edea3af4eaf3662d5c96834fb5f7748#code) compares the ECDSA-recovered signer with the stored quote signer 0xFe25736fFF2F7A3202C0E607eD386841d9D152c3.
- [A call on 27 September 2026](https://etherscan.io/tx/0x4fc86e40df1695b80f41485c057613be6c0e051fe44f25d1d718618fdf83dd08) to the quote function succeeded.

## Reviewer notes

### Mechanism

Selector 0x82afc832 builds an EIP-712 hash from its calldata and calls an OpenZeppelin-style ECDSA.recover (65-byte signatures). The recovery is one STATICCALL to precompile 1 that forwards all gas. The result is compared with storage slot 5 (quoteSigner()); a mismatch reverts with 0x8baa579f. A zero result reverts with ECDSAInvalidSignature (0xf645eedf). setQuoteSigner(address) (0x56ce180a) is onlyOwner (slot 0, Ownable2Step) and writes slot 5. Under EIP-8151 an account with real code recovers nothing, so the call reverts until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with real code: the selector 0x1626ba7e is absent from the code.
- Ruled out: Fixed gas: the recovery call uses the GAS opcode, so it is not a constant below 6,100.
- Ruled out: Key state: the quote signer is a plain account (no code) that has sent no transaction; presumed live. The owner is a plain account that sent a transaction on 27 Sep 2026; the contract is not paused.
- Ruled out: Single deployment: the dossier lists no copies, proxies or dependents, and the scanner counts one recovery site.

### Questions

- Who holds the quote signer key, and is the key service-held? Not readable on chain.
- What the quote function does for its users (the code is unverified, so its purpose and any holdings of others are not established).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
