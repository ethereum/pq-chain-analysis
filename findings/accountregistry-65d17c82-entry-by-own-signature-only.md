---
id: accountregistry-65d17c82-entry-by-own-signature-only
format: 2
title: Registering a public key needs a signature that recovers to the account
status: confirmed
severity: INFORMATIONAL
justification: Registration succeeds only when the signature recovers to the account itself, shown by the source
  and a differential.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  name: AccountRegistry
  code: verified
  code_url: https://etherscan.io/address/0x65d17c827b82e4d636131dc6dd08fdfc04db7854#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register the public key before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  file: account.sol
  line: 6
  has: contract AccountRegistry {
  says: the contract is named AccountRegistry
  for:
  - name
- id: reg
  source: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  file: account.sol
  lines:
  - 9
  - 13
  has: require(recoverSigner(message, sig) == account);
  says: registerAccount stores the key only if the recovered signer equals the account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  file: account.sol
  line: 32
  has: return ecrecover(ethSigned, v, r, s);
  says: the recovery is ecrecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ok
  call: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  fn: registerAccount(address,string,bytes)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - k
  - '0x3595aeed7866b68bed526ac898008566007c01931ce73e37ece85b6a4db74b2d564c85219b30db1cac8fc3807f134054b0bc08477be6979701be2c8458cc067c1b'
  is: []
  says: a signature by the account's own key is accepted
  for:
  - what
- id: wrong
  call: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  fn: registerAccount(address,string,bytes)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - k
  - '0xc2d896e644e724d47d791c099a1ed6b5e584597aee71dea888b521f4d5c0628b01a4dc0109d79ebbaf8a508de3e96e7f2d5e55e065daeb249763761b104909961b'
  reverts: true
  says: a signature by another key is refused
  for:
  - justification
  - what
- id: stub
  call: '0x65d17c827b82e4d636131dc6dd08fdfc04db7854'
  fn: registerAccount(address,string,bytes)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - k
  - '0xc2d896e644e724d47d791c099a1ed6b5e584597aee71dea888b521f4d5c0628b01a4dc0109d79ebbaf8a508de3e96e7f2d5e55e065daeb249763761b104909961b'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call stays refused when the account holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x65d17c82, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: title says ''code cannot register'' but a 7702-delegated account still recovers; card text
    says real code, no check shows the EIP-8151 outcome itself (the card was edited after this answer)'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: registerAccount stores a public key only when the signature recovers to
    the account, with an ERC-1271 stub differential; the refuter agreed and its one wording objection (title said
    real-code accounts cannot register) was fixed by the author before settling, so no new refuter was run.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerAccount requires recoverSigner==account (account.sol:11); recoverSigner is bare ecrecover (:32); the wrong-sig call reverts with and without an ERC-1271 stub."
  claims: "daea5adcc009327cc75cd7c8cba64df7fe4bd5c7cfde42c3a2c5e122375ea34b"
related: []
---

## What happens

registerAccount stores a public key for an account only if the signature recovers to that account. An owner address that holds code and answers ERC-1271 does not change a bad signature's result.

## Evidence

- [registerAccount](https://etherscan.io/address/0x65d17c827b82e4d636131dc6dd08fdfc04db7854#code) requires the recovered signer to equal the account.
- [recoverSigner](https://etherscan.io/address/0x65d17c827b82e4d636131dc6dd08fdfc04db7854#code) returns the result of ecrecover.

## Reviewer notes

### Mechanism

reg: registerAccount requires the recovered signer to equal the account before pushing the key. rec: the recovery is ecrecover with no ERC-1271 branch. ok: a valid signature by the account's key is accepted. wrong: a signature by another key is refused. stub: the same refused call stays refused when the account holds code that answers the ERC-1271 magic value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch for owners with code: wrong and stub show the same call refused with and without such code, rec shows the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
