---
id: powstake-1031a347-rotate-signer-before-migrating
format: 2
title: Request signer key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop matching if the stored key's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1031a347b5773c970004bfda4318ed6543da5007'
  name: POWStake
  code: verified
  code_url: https://etherscan.io/address/0xcd607b901cfa3baca6535428a36a9232e0fc9bbc#code
  proxy_of: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  copies: 9
  family: 49552219c0857cdb26f3faf031d7cb0a
  upgradeable: 'yes'
  admin: '0xe596c8421a227eed8d913951e6057b034d87c620'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored key with updatePublicKey before moving its account to real code.
evidence_level: source
checks:
- id: name
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  line: 7
  has: contract POWStake is
  says: the contract is named POWStake
  for:
  - name
- id: wd
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  lines:
  - 87
  - 89
  has: verifySignature(ethsId, ethsOwner, amt,ethsClassHash,blockNumber,nonce, signature), "Invalid signature"
  says: withdrawEths requires verifySignature to pass
  for:
  - notes
- id: ecdsa
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  lines:
  - 112
  - 117
  has: recoverSigner(ethSignedMessageHash, signature) == publicKey
  says: the recovered address is compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  line: 129
  has: ecrecover(_ethSignedMessageHash, v, r, s)
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  lines:
  - 112
  - 130
  has: return ecrecover(
  says: the recovery functions end in ecrecover
  for:
  - notes
- id: sender
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  line: 91
  has: require(ethsOwner == msg.sender
  says: the request's owner address must be the sender
  for:
  - what
- id: setter
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  line: 82
  has: function updatePublicKey(address _newPublicKey) public onlyOwner
  says: the owner-only modifier is on the function that replaces the stored key
  for:
  - action
  - justification
- id: owner
  call: '0x1031a347b5773c970004bfda4318ed6543da5007'
  fn: owner()(address)
  is: '0xe596c8421a227eed8d913951e6057b034d87c620'
  says: the owner address
  for:
  - action
  - justification
- id: key
  call: '0x1031a347b5773c970004bfda4318ed6543da5007'
  fn: publicKey()(address)
  is: '0xe6d523847db95b82f049f20748447800852088ed'
  says: the stored key
  for:
  - what
- id: keycode
  code: '0xe6d523847db95b82f049f20748447800852088ed'
  is: empty
  says: the stored key's account holds no code
  for:
  - what
- id: keynonce
  nonce: '0xe6d523847db95b82f049f20748447800852088ed'
  min: 1
  says: the stored key's account has sent transactions
  for:
  - what
- id: lock
  call: '0x1031a347b5773c970004bfda4318ed6543da5007'
  fn: lock()(bool)
  is: false
  says: the lock flag reads false
  for:
  - what
- id: fn
  source: '0xcd607b901cfa3baca6535428a36a9232e0fc9bbc'
  file: contracts/pow.sol
  line: 87
  has: function withdrawEths(
  says: the function is named withdrawEths
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1031a347, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''pass if'' omits the lock, block and nonce conditions, so it overstates; say a request
    needs the key''s signature (and the other guards); what-1/title: ''withdrawal'' wording only from the function
    name; withdrawEths just emits an event and moves no funds, say so or drop ''withdrawal'' (the card was edited
    after this answer)'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a signed request to withdrawEths must recover to the stored publicKey, which
    the owner replaces with updatePublicKey; the first refuter''s two wording objections (the omitted lock, block
    and nonce guards, and the word ''withdrawal'' for a function that only emits an event) were fixed by the author
    after that answer, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (contracts/pow.sol:112-117) compares ecrecover with publicKey; updatePublicKey (line 82) is onlyOwner; key code empty, nonce 25, lock false all read."
  claims: "377823b13928fd01388ca5610d4e00cb9b1925e83c8c9eca58daa5e63cfcd46a"
related: []
---

## What happens

The signature in a `withdrawEths` request must recover by ECDSA to the stored key, and the sender must be the named owner. The stored key's account holds no code and has sent transactions; the lock flag reads false.

## Evidence

- [verifySignature](https://etherscan.io/address/0xcd607b901cfa3baca6535428a36a9232e0fc9bbc#code) compares the ecrecover result with the stored key.

## Reviewer notes

### Mechanism

wd, ecdsa and recover: the signed request is verified by recovering with ecrecover and comparing to the stored key. setter and owner: the owner replaces that key. key, keycode, keynonce: the stored key's state.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 branch: the check over the recovery functions (erc1271) shows only ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
