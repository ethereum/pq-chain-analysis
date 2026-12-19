---
id: contract-37e9710c-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop when the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x37e9710cb7417d631ccdca3f6aaa342275c022d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6316fadede138d8f7a3030592cd2e8cf7d0901c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner from the owner account to replace the signer key before that key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  has: 60019060a0016020604051602081039080840390855afa15
  says: one call to precompile 1 (ecrecover) that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  has: 5b6001600160a01b031614155b15610a50576040517f8baa579f
  says: the claim reverts with 0x8baa579f unless the recovered address equals the one compared
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  bytecode: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  has: 6004546001600160a01b0316610a0d
  says: the address compared is read from storage slot 4
  for:
  - evidence-1
  - what
- id: payout
  bytecode: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  has: 600a602052604081208054849290610d479084906113ed565b90915550506040515f906001600160a01b038b16908490838181818587
  says: a claim entry records paidTo and then sends value with a call
  for:
  - what
- id: no-1271
  selector: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - what
- id: no-1271-legacy
  selector: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: set-selector
  selector: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  fn: setSigner(address)
  says: the code has a setSigner(address) function
  for:
  - action
  - justification
  - what
- id: owner-only
  call: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  data: '0x6c19e783000000000000000000000000b3498bc9c6ba2b29f56475e69292e942aa093d19'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: setSigner called by an account that is not the owner reverts
  for:
  - action
  - justification
  - what
- id: owner-can
  call: '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  data: '0x6c19e783000000000000000000000000b3498bc9c6ba2b29f56475e69292e942aa093d19'
  from: '0xf6316fadede138d8f7a3030592cd2e8cf7d0901c'
  is: 0x
  says: setSigner called by the owner succeeds
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xf6316fadede138d8f7a3030592cd2e8cf7d0901c'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xb3498bc9c6ba2b29f56475e69292e942aa093d19'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xb3498bc9c6ba2b29f56475e69292e942aa093d19'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x37e9710cb7417d631ccdca3f6aaa342275c022d6'
  is: 0
  says: the contract holds no ETH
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
- who: r-37e9710c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signer key must be replaced before its account takes real code. A claim pays ETH out of this contract
    only if its signature recovers to the stored signer key. If that key''s account takes real code, claims stop
    being accepted; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace the key; the
    contract holds no ETH now. Call setSigner from the owner account to replace the signer key before that key''s
    account moves to real INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

A claim pays ETH out of this contract only if its signature recovers to the stored signer key. If that key's account takes real code, claims stop being accepted; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace the key; the contract holds no ETH now.

## Evidence

- [Bytecode](https://etherscan.io/address/0x37e9710cb7417d631ccdca3f6aaa342275c022d6#code) recovers the claim signature with ecrecover and compares it with the stored signer.

## Reviewer notes

### Mechanism

The code is unverified; this is read from its bytecode and a decompiler's output. The claim function (selector 0x61ed5503) requires enabled, a deadline within 900 seconds and the current signerEpoch, then recovers the signer of a hash of the claim with OpenZeppelin-style ECDSA (one ecrecover staticcall forwarding all gas) and reverts with error 0x8baa579f unless it equals the address in storage slot 4. Only then does it loop over the claim's entries and send ETH with a call, recording paidTo and paid. setSigner(address) (0x6c19e783) is owner-only, rejects the zero address, writes slot 4 and increases signerEpoch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither final nor legacy isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards all gas, so no PQ-14 fault.
- Ruled out: an unreachable owner: the owner is an ordinary account (no code) with 20 transactions sent; the signer key is an ordinary account that has sent none, so it is presumed live.
- Ruled out: a direct path that pays without a signature: the only other ETH exit is the owner's withdraw(uint256).
- Ruled out: the one call in the last 90 days: the owner's switch call (selector 0x328d8f72) at block 26171088; it recovered no signature.

### Questions

- Who holds the signer key (the owner or another party) is not shown by chain reads; the action is addressed to the owner, who holds setSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
