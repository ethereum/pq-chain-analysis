---
id: contract-2546ae31-rotate-signer-before-migrating
format: 2
title: Wallet locks if its one key's account takes real code before rotating
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; the key can add a replacement by a signed call
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2546ae31228f58190483d4da05eed57a618570cd'
  code: bytecode
  code_url: https://etherscan.io/address/0x2546ae31228f58190483d4da05eed57a618570cd#code
  proxy_of: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  copies: 5
  family: ffacebcf70062fea121fa973385bfa4b
  upgradeable: 'yes'
  admin: '0x2546ae31228f58190483d4da05eed57a618570cd'
value:
  usd: 89
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Add a replacement key with addKey, in an executeSigned call the current key signs, before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: sel-exec
  selector: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  fn: executeSigned(address,uint256,bytes,uint256,address,uint256,uint256,bytes)
  says: the wallet code has executeSigned
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-addkey
  selector: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  fn: addKey(address)
  says: the wallet code has addKey
  for:
  - action
  - evidence-2
  - justification
- id: sel-removekey
  selector: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  fn: removeKey(address)
  says: the wallet code has removeKey
  for:
  - evidence-2
- id: ecrec
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5afa158015612935573d6000803e3d6000fd5b50505060206040510351945061294a85611ee8565b
  says: each signature goes to the precompile with all remaining gas and the recovered address goes to the key lookup
  for:
  - evidence-1
  - justification
  - what
- id: keyslot
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b6000600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054
  says: the key lookup reads the keys mapping at storage slot 2 for the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: enough
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b604160015402835110156119cd57
  says: executeSigned requires 65 bytes of signatures times requiredSignatures (slot 1)
  for:
  - evidence-1
- id: verify
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b90506119f6846119f183612833565b61288b565b
  says: executeSigned prefixes the call hash and passes it with the signatures to the recovery loop
  for:
  - evidence-1
- id: nonce-inc
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b600080815480929190600101
  says: after the signatures pass, executeSigned increments the nonce in slot 0
  for:
  - what
- id: guard-add
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461106657
  says: addKey continues only when msg.sender is the wallet itself, else reverts 'Sender not permissioned'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-rem
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461165457
  says: removeKey continues only when msg.sender is the wallet itself
  for:
  - evidence-2
- id: guard-req
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146117ac57
  says: setRequiredSignatures continues only when msg.sender is the wallet itself
  for:
  - evidence-2
- id: proxy-guard
  bytecode: '0x2546ae31228f58190483d4da05eed57a618570cd'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461019657
  says: the proxy's upgradeTo continues only when msg.sender is the proxy itself, else reverts 'Unauthorized'
  for:
  - admin
  - upgradeable
- id: impl-slot
  storage: '0x2546ae31228f58190483d4da05eed57a618570cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  says: the proxy runs the wallet code at 0x5f93…1be8
  for:
  - upgradeable
- id: owner
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: owner()(address)
  is: '0x2546ae31228f58190483d4da05eed57a618570cd'
  says: the wallet names itself as owner
  for:
  - admin
  - whose
- id: req1
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - action
  - what
- id: keycount
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: keyCount()(uint256)
  is: 1
  says: the wallet has one key
  for:
  - what
  - whose
- id: keyexist
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: keyExist(address)(bool)
  args:
  - '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  is: true
  says: 0x34a5…5eb4 is a key of the wallet
  for:
  - evidence-3
  - whose
- id: keylog
  logs: '0x2546ae31228f58190483d4da05eed57a618570cd'
  topic: '0x654abba5d3170185ed25c9b41f7d2094db3643986b05e9e9cab37028b800ad7e'
  from: 8696735
  to: 8696735
  has: 34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4
  says: KeyAdded(0x34a5…5eb4) was emitted in the deployment block
  for:
  - evidence-3
- id: keycode
  code: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  is: empty
  says: the key's account has no code
  for:
  - evidence-3
- id: keynonce
  nonce: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  is: 0
  says: the key's account has sent no transaction
  for:
  - evidence-3
- id: lastnonce
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: lastNonce()(uint256)
  is: 0
  says: 'the wallet''s nonce is 0: no executeSigned call has succeeded'
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2546ae31228f58190483d4da05eed57a618570cd'
  is: 49316000000000000
  says: the wallet holds 0.049316 ETH
  for:
  - what
- id: ecrec-addr
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: '600189858585604051'
  says: the call in the signature loop is to precompile 1 (ecrecover), with the hash, v, r and s
  for:
  - evidence-1
  - what
- id: born-before
  code: '0x2546ae31228f58190483d4da05eed57a618570cd'
  is: empty
  at: 8696734
  says: the wallet had no code one block before deployment
  for:
  - evidence-3
- id: born
  code: '0x2546ae31228f58190483d4da05eed57a618570cd'
  is: contract
  at: 8696735
  says: the wallet has code from block 8,696,735, its deployment block
  for:
  - evidence-3
- id: dispatch
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 6080604052600436106101405760003560e01c80638d068043116100b6578063c4d66de81161006f578063c4d66de814610bd5578063cd79bc7514610c26578063d9d6298f14610d95578063ec9074dd14610dfe578063f76f950e14610e67578063fac750e014610f1b57610140565b80638d068043146108ae5780638da5cb5b146108d9578063922d34bb14610930578063a9cf197e1461097f578063ad45d98e14610b5b578063af08fee214610b8657610140565b80635f7b68be116101085780635f7b68be14610516578063608e18181461057f5780636137df4b146106c4578063670d14b2146107a157806369e784991461080a5780637d2b9cc01461087357610140565b8063150b7a02146101425780631ab7c343146102a657806320c13b0b146102d1578063458a97231461048257806352631ab4146104eb575b00
  says: the wallet code has 24 entry points; other call data stops at once and changes nothing
  for:
  - what
- id: proxy-dispatch
  bytecode: '0x2546ae31228f58190483d4da05eed57a618570cd'
  has: 6080604052600436106100295760003560e01c80633659cfe6146100335780635c60da1b14610084575b
  says: the proxy itself has only upgradeTo and implementation; other calls go to the wallet code
  for:
  - notes
- id: no-1271
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 1626ba7e
  absent: true
  says: the wallet code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: legacy-own
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b60006320c13b0b60e01b905090565b
  says: the legacy 0x20c13b0b value appears as a constant the wallet returns, beside its own dispatcher entry
  for:
  - notes
- id: add-out
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: addKey(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Sender not permissioned
  says: addKey called by the key's own address reverts
  for:
  - action
  - evidence-2
  - what
- id: add-self
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: addKey(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x2546ae31228f58190483d4da05eed57a618570cd'
  is: true
  says: addKey called by the wallet itself adds the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addkeys-out
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: addKeys(address[])(bool)
  args:
  - - '0x000000000000000000000000000000000000dead'
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Sender not permissioned
  says: addKeys called by an outside address reverts
  for:
  - evidence-2
- id: rem-out
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: removeKey(address)(bool)
  args:
  - '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Sender not permissioned
  says: removeKey called by an outside address reverts
  for:
  - evidence-2
- id: req-out
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: setRequiredSignatures(uint256)()
  args:
  - 2
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Sender not permissioned
  says: setRequiredSignatures called by an outside address reverts
  for:
  - evidence-2
- id: up-out
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: upgradeTo(address)()
  args:
  - '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Unauthorized
  says: upgradeTo called by an outside address reverts
  for:
  - admin
  - upgradeable
- id: up-self
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: upgradeTo(address)()
  args:
  - '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  from: '0x2546ae31228f58190483d4da05eed57a618570cd'
  is: []
  says: upgradeTo called by the proxy itself succeeds
  for:
  - admin
  - upgradeable
- id: init-out
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: already been initialized
  says: the wallet cannot be initialized again
  for:
  - notes
- id: exec-nosig
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: executeSigned(address,uint256,bytes,uint256,address,uint256,uint256,bytes)(bytes32)
  args:
  - '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  - 1
  - 0x
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0x
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Invalid signatures
  says: executeSigned without a signature reverts
  for:
  - notes
- id: exec-badsig
  call: '0x2546ae31228f58190483d4da05eed57a618570cd'
  fn: executeSigned(address,uint256,bytes,uint256,address,uint256,uint256,bytes)(bytes32)
  args:
  - '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  - 1
  - 0x
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4'
  reverts_with: Invalid signature or nonce
  says: executeSigned with a signature that recovers no key reverts
  for:
  - what
- id: pure-721
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b600063150b7a0260e01b905094935050505056
  says: onERC721Received only returns its selector
  for:
  - notes
- id: pure-21000
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b600061520890509056
  says: one unnamed function only returns 21,000
  for:
  - notes
- id: pure-16000
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b6000613e8090509056
  says: one unnamed function only returns 16,000
  for:
  - notes
- id: pure-ff
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b600063ffffffff60e01b90509056
  says: one unnamed function only returns 0xffffffff
  for:
  - notes
- id: pure-add
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b6000611c276152088361226790919063ffffffff16565b905091905056
  says: one unnamed function only adds 21,000 to its argument
  for:
  - notes
- id: pure-math
  bytecode: '0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8'
  has: 5b60006118cc60066118be6005856127d390919063ffffffff16565b6127f990919063ffffffff16565b905091905056
  says: one unnamed function only does safe arithmetic on its argument
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2546ae31, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Idle 1-of-1 key wallet proxy holding 0.049 ETH: signatures are checked with ecrecover against
    keys in slot 2 (no ERC-1271 call), and adding a key or upgrading needs the wallet''s own signed call. After
    the card check, the author added call checks showing addKey, removeKey, setRequiredSignatures and upgradeTo
    refuse outsiders and the key itself and work only from the wallet, plus the function list and the absent ERC-1271
    selector; the wording became ''only the wallet itself can add a key''. INFORMATIONAL PQ-17 migration notice;
    candidate because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wallet locks if the one key's account takes real code: ecrec/keyslot show executeSigned trusts only stored keys, guard-add/add-out/add-self show only the wallet adds keys; no 1271, no other exit"
  claims: "72beca42d553bf3cbe8e879ff1bf79ae9e4c9de6e25531f365a28d7a6be483a6"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the key holder loses and can act: its wallet vouches for its signature and calls executeSigned itself in the same transaction; executeSigned has no caller gate before its signature checks (card checks exec-nosig, exec-badsig: called from the key it fails only on the signature), recovers with all gas and requires a stored key (checks ecrec, ecrec-addr, keyslot), then makes the call; the relayer refund uses parameters the key holder signs."
related: []
---

## What happens

This idle wallet moves funds through executeSigned calls signed with ECDSA by its one stored key. It holds 0.049 ETH and has never run such a call. If the key's account takes real code, its signatures stop counting and only the wallet itself can add a key; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet code](https://etherscan.io/address/0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8#code) recovers each executeSigned signature with ecrecover and accepts it only if the address is a stored key.
- In the [wallet code](https://etherscan.io/address/0x5f93f4c35e3303d442cb2a9fca9c773c2ecc1be8#code), addKey, removeKey and setRequiredSignatures revert unless the wallet calls itself.
- [The deployment](https://etherscan.io/tx/0xdb5a0535d92abb1a8d3a384f9962d9fd95289cb0510ea23a2381d558cf9a65d4) added key 0x34a5a3b0…5eb4, an account with no code that has sent no transaction.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose upgradeTo reverts unless the proxy calls itself. The implementation's executeSigned requires 65 bytes of signature per required signature (slot 1, 1), hashes the call with the wallet's address and nonce (slot 0) under the signed-message prefix, and sends each signature to the ecrecover precompile with all remaining gas; the recovered address must be set in the keys mapping (slot 2). It then increments the nonce, makes the call and refunds the relayer. addKey, addKeys, removeKey and setRequiredSignatures revert with 'Sender not permissioned' unless msg.sender is the wallet; initialize is closed. Of the 24 entry points, the others are views or return constants and arithmetic; isValidSignature(bytes,bytes) is the wallet's own answer for others and recovers with the precompile; the fallback stops. The value-carrying calls in the code sit in executeSigned, its refund and the closed initializer. One key, 0x34a5a3b0086c39edb016d1fbd4cf7062e4f95eb4 (added at deployment, no code, nonce 0); the nonce is 0, so no signed call has run; it holds 0.049316 ETH. If the key's account takes real code, no signature counts and the ETH, keys and code stay as they are.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 call to a key with code: the final selector is absent and the legacy one appears only as the wallet's own answer; key signatures go only to the precompile.
- Ruled out: a direct call by the key: addKey, addKeys, removeKey, setRequiredSignatures and upgradeTo revert for the key's own address and succeed only for the wallet.
- Ruled out: another exit: executeSigned reverts without a signature that recovers a key; the unnamed functions return constants or arithmetic; the initializer reverts as already initialized.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: the four other addresses running this code: each has its own keys and state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
