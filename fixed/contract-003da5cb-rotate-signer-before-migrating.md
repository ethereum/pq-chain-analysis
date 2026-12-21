---
id: contract-003da5cb-rotate-signer-before-migrating
format: 2
title: 'Smart wallet: add a new key before its only key''s account takes real code'
status: candidate
severity: INFORMATIONAL
justification: Works until its one key's account takes real code; that key can still add a new key by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  code: bytecode
  code_url: https://etherscan.io/address/0x003da5cb2859f8f461af6119a4b53e8fb5dee742#code
  proxy_of: '0x9f25c07dbe1700b45283b67a48e84ec0fb430e36'
  copies: 58
  family: c0c07f363ed7f59107f1db94cf461c3d
  admin: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new plain-address key with addKey and remove the old one before moving the current key's account to
  real code.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  slot: '0x0'
  is: '0x0000000000000000000000019f25c07dbe1700b45283b67a48e84ec0fb430e36'
  says: slot 0 holds the implementation 0x9f25c07d... (low 20 bytes) and the initialized flag
  for:
  - proxy_of
- id: proxy-code
  bytecode: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  has: 6000541660405136600082376000803683855af4
  says: the proxy delegate-calls the address it reads from slot 0
  for:
  - proxy_of
- id: master
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: master()(address)
  is: '0x9f25c07dbe1700b45283b67a48e84ec0fb430e36'
  says: the wallet names 0x9f25c07d... as its master code
  for:
  - proxy_of
- id: exec-sel
  selector: '0x9f25c07dbe1700b45283b67a48e84ec0fb430e36'
  fn: executeSigned(address,uint256,bytes,uint256,uint256,address,uint256,uint8,bytes)
  says: the wallet code has executeSigned
  for:
  - evidence-1
  - what
- id: exec-refuses
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  data: '0x6d6330640000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: with the right nonce and a valid-curve signature from no stored key, executeSigned reverts 'Invalid signature'
  for:
  - evidence-1
  - what
- id: zero-not-key
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: keyExist(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero, what a recovery of an account with real code gives, is not a key
  for:
  - evidence-1
  - what
- id: key
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: keyExist(address)(bool)
  args:
  - '0x216acc7ea37953ca503323f0c33981737843ce85'
  is: true
  says: 0x216a...ce85 is a stored key
  for:
  - evidence-2
  - justification
- id: purpose
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: getKeyPurpose(address)(uint256)
  args:
  - '0x216acc7ea37953ca503323f0c33981737843ce85'
  is: 1
  says: the key has purpose 1, a management key
  for:
  - action
  - evidence-3
- id: keycount
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: keyCount()(uint256)
  is: 1
  says: the wallet has one key
  for:
  - evidence-2
  - justification
  - what
- id: reqsig
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - evidence-2
  - what
- id: key-code
  code: '0x216acc7ea37953ca503323f0c33981737843ce85'
  is: empty
  says: the key's account has no code
  for:
  - evidence-2
- id: key-nonce
  nonce: '0x216acc7ea37953ca503323f0c33981737843ce85'
  is: 0
  says: the key's account has never sent a transaction
  for:
  - evidence-2
- id: addkey-direct
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: addKey(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x216acc7ea37953ca503323f0c33981737843ce85'
  is: true
  says: called directly by the stored key, addKey succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addkey-other
  call: '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  fn: addKey(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Sender not permissioned
  says: addKey from an account that is not a management key reverts
  for:
  - evidence-3
  - what
- id: removekey-sel
  selector: '0x9f25c07dbe1700b45283b67a48e84ec0fb430e36'
  fn: removeKey(address,uint256)
  says: the wallet code has removeKey
  for:
  - action
- id: no-legacy-1271
  bytecode: '0x9f25c07dbe1700b45283b67a48e84ec0fb430e36'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x003da5cb2859f8f461af6119a4b53e8fb5dee742'
  is: 26290495291304
  says: the wallet holds 26,290,495,291,304 wei
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-003da5cb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A smart wallet proxy (implementation 0x9f25c07d, unverified; function names match UniLogin''s
    early wallet, so no project is named): executeSigned runs a transaction only on an ECDSA signature recovering
    one of its stored keys, and it has one key (an account with no code and no transactions, presumed live). No
    selector forwards a call directly: executeSigned sent by the key itself still reverts ''Invalid signature'',
    so it is not PQ-19. If the key takes real code its signatures stop counting, but it can still call addKey and
    removeKey directly: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness.
    It holds nothing. 58 addresses run this code; the richest, 0x39617bda, gets a row added from this one. A candidate:
    unverified code. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSigned reverts 'Invalid signature' for a non-key and keyExist(0) is false; the one key (purpose 1, no code) can call addKey directly; no direct execute is in the selector table"
  claims: "605743d34a3660154f90e0030044668df523bc5c38b675fa89d99e4583b258c2"
related: []
---

## What happens

This wallet runs transactions on ECDSA signatures that must recover one of its stored keys; it has one key. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The key can add another key by calling the wallet directly.

## Evidence

- [executeSigned](https://etherscan.io/address/0x9f25c07dbe1700b45283b67a48e84ec0fb430e36#code) refuses a request whose signature does not recover one of the wallet's stored keys.
- [The wallet](https://etherscan.io/address/0x003da5cb2859f8f461af6119a4b53e8fb5dee742#readContract) has one key, an account without code that has never sent a transaction; one signature is required.
- [addKey](https://etherscan.io/address/0x9f25c07dbe1700b45283b67a48e84ec0fb430e36#code) adds a key when a management key calls it; the wallet's key is one.

## Reviewer notes

### Mechanism

The address is a 206-byte proxy that delegate-calls the address in the low 20 bytes of storage slot 0 (0x9f25c07d...; the byte above it is the initialized flag); master() returns the same. The implementation is unverified; its selectors match UniLogin's early wallet (executeSigned, canExecute, getSigner, addKey, removeKey, setRequiredSignatures, keyExist, isValidSignature). executeSigned checks the nonce and the signature length against requiredSignatures, recovers each 65-byte signature with ecrecover and reverts 'Invalid signature' unless the recovered address is a stored key: a call with nonce 1 and a valid-curve signature from no key reverts so at the block. Under EIP-8151 a key whose account has real code recovers nothing (address zero), and keyExist(0) is false. addKey and removeKey revert 'Sender not permissioned' unless msg.sender is a management key (purpose 1); the one key 0x216a...ce85 has purpose 1, and a simulated addKey from it returns true. isValidSignature (ERC-1271 of the wallet itself) also recovers and checks the key map, so the wallet's off-chain signatures stop counting too.

### Checks

- Header facts: this address alone, at block 26,438,999; 58 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: the decompiled reading shows the recovered address only looked up in the key map, with no call to the key; the legacy isValidSignature selector 0x20c13b0b is absent, and 0x1626ba7e is the wallet's own function.
- Ruled out: a direct call that moves the wallet's funds: no execute function other than executeSigned is in the selector table; addKey, removeKey and setRequiredSignatures are the only state-changing calls open to a management key.
- Ruled out: key-state: the stored key has no code and nonce 0 (never sent a transaction, presumed live); keyCount is 1.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas for the two recoveries (ec_gas_const null), and the dossier lists no replays.
- Ruled out: unused implementation: this address is an initialized proxy with its own key and a small ETH balance (26,290,495,291,304 wei), not the implementation.
- Ruled out: the 2019 transaction in the dossier (0x19ab...ea32) failed, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
