---
id: contract-079e4c98-rotate-signer-before-migrating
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
  address: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  code: bytecode
  code_url: https://etherscan.io/address/0x079e4c98902cf68c0cbacaaebcc6f257abf768cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2091
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new key with addKey and remove the old one before moving the current key's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  has: '6001868285856040516000815260200160405260405180858152602001'
  says: the recovery builds a call to precompile 1 (ecrecover) with hash, v, r and s
  for:
  - evidence-1
  - what
- id: ecrec-gas
  bytecode: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  has: 5afa1580156123c4573d6000803e3d6000fd5b
  says: the recovery static-calls the precompile with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - what
- id: exec-refuses
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  data: '0x6c62e580000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016aa51d92a80000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041da405c12752c73d20901cb6e45e34234a5ea8ee5d1d2de24ac3f4da8e4fbb5b44b54969915061d20f50ff4bc5217a6ff6d07970faaf868a40b6c1d2300c04e7b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  reverts_with: Invalid signature
  says: executeSigned with the current nonce and a signature that recovers no stored key reverts 'Invalid signature',
    even sent by the key
  for:
  - evidence-1
  - justification
  - what
- id: zero-not-key
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: keyExist(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero is not a key
  for:
  - evidence-1
  - justification
  - what
- id: key
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: keyExist(address)(bool)
  args:
  - '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: true
  says: 0x218b...361a is a stored key
  for:
  - evidence-2
  - whose
- id: purpose
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: getKeyPurpose(address)(uint256)
  args:
  - '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: 1
  says: the key has purpose 1, a management key
  for:
  - action
  - evidence-3
- id: keycount
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: keyCount()(uint256)
  is: 1
  says: the wallet has one key
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: reqsig
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - evidence-2
  - what
- id: key-code
  code: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: empty
  says: the key's account has no code
  for:
  - evidence-2
- id: key-nonce
  nonce: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: 0
  says: the key's account has never sent a transaction
  for:
  - evidence-2
- id: addkey-direct
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: addKey(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: true
  says: called directly by the stored key, addKey succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addkey-other
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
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
- id: removekey-direct
  call: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  fn: removeKey(address,uint256)(bool)
  args:
  - '0x218b30e09a5df3133eda175294f8c1baf534361a'
  - 1
  from: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: true
  says: called directly by the stored key, removeKey succeeds
  for:
  - action
- id: no-legacy-1271
  bytecode: '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x079e4c98902cf68c0cbacaaebcc6f257abf768cd'
  is: 400000000000000000000
  says: the wallet holds 400 UNI
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-079e4c98, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified early smart wallet: executeSigned accepts only ECDSA signatures from its one stored
    key, which can still addKey/removeKey directly after migrating. INFORMATIONAL PQ-17 notice (rotate the key first),
    impact liveness. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSigned reverts 'Invalid signature' for a signature recovering no stored key; keyCount 1 with purpose 1; addKey and removeKey succeed from the key and revert for others; 400 UNI re-read."
  claims: "c1e60c416f38768e960c8f411536fe4afa6580ede9e322471fafc800a4428d65"
related: []
---

## What happens

This wallet runs transactions on ECDSA signatures that must recover one of its stored keys; it has one key and holds 400 UNI. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The key can add another key by calling the wallet directly.

## Evidence

- The [wallet code](https://etherscan.io/address/0x079e4c98902cf68c0cbacaaebcc6f257abf768cd#code) recovers each signature with ecrecover and refuses one that does not recover a stored key.
- [The wallet](https://etherscan.io/address/0x079e4c98902cf68c0cbacaaebcc6f257abf768cd#readContract) has one key, an account without code that has never sent a transaction; one signature is required.
- In the [wallet code](https://etherscan.io/address/0x079e4c98902cf68c0cbacaaebcc6f257abf768cd#code), addKey works when a management key calls it directly; the wallet's key is one.

## Reviewer notes

### Mechanism

The address is not a proxy; its code is unverified. Its selectors match an early UniLogin-style identity wallet (executeSigned 0x6c62e580, addKey, addKeys, removeKey, setRequiredSignatures, keyExist, getKeyPurpose, isValidSignature). executeSigned checks the nonce (lastNonce, 4 at the block), builds the hash under the signed-message prefix and recovers each signature through the ecrecover precompile with all remaining gas; a recovered address that is not a stored key makes it revert 'Invalid signature': the 2019 relayed call re-sent with nonce 4 and its old signature reverts so at the block. Under EIP-8151 a key whose account has real code recovers nothing, and keyExist(0) is false. addKey reverts 'Sender not permissioned' for a caller that is not a management key, and succeeds for the wallet itself; the one key 0x218b...361a has purpose 1, and simulated addKey and removeKey from it return true. A key that takes real code can therefore still add a new plain key and remove itself by direct calls. The wallet holds 400 UNI and dust ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: the legacy selector 0x20c13b0b is absent, 0x1626ba7e appears once, in the dispatcher (the wallet's own isValidSignature), so the code never asks a key through ERC-1271.
- Ruled out: a direct call that moves the wallet's funds without a signature: executeSigned is the only state-changing entry point besides addKey, addKeys, removeKey and setRequiredSignatures; executeSigned sent by the key itself with a stale signature still reverts 'Invalid signature'.
- Ruled out: a fixed gas amount for the recovery: both ecrecover static calls forward all remaining gas (GAS before STATICCALL); the dossier lists no replays.
- Ruled out: key-state: the stored key 0x218b30e09a5df3133eda175294f8c1baf534361a has no code and nonce 0 (never sent a transaction, presumed live); it is the address the dossier's 2019 recoveries returned.
- Ruled out: unused implementation: the address is not a proxy and has its own key, nonce 4 and holdings; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
