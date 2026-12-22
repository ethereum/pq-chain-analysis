---
id: nonfungibleidentity-c324ada8-rotate-signer-before-migrating
format: 2
title: 'NonFungibleIdentity: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  name: NonFungibleIdentity
  code: verified
  code_url: https://etherscan.io/address/0xc324ada8f33eef36508d506f5b224de2fafd1f28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ab8fd1fca9eb6798cedd81786fd2161b9ffe59f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  file: contracts/nfid.sol
  line: 51
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: mintNFID recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  file: contracts/nfid.sol
  line: 54
  has: require(signer == signatureAddress, "Please use official website to mint.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  file: contracts/nfid.sol
  line: 188
  has: function setAddress
  says: setAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc324ada8f33eef36508d506f5b224de2fafd1f28'
  fn: signatureAddress()(address)
  is: '0x1ab8fd1fca9eb6798cedd81786fd2161b9ffe59f'
  says: The signer it keeps in storage is 0x1ab8fd1fca9eb6798cedd81786fd2161b9ffe59f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1ab8fd1fca9eb6798cedd81786fd2161b9ffe59f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintNFID compares ecrecover output with stored signatureAddress (nfid.sol:51,54), there is no 1271 path, onlyOwner setAddress (188) rewrites it, and the signer 0x1ab8\u2026 has no code."
  claims: "6f99f63be2cc01ae344cfa7db9083f6a8ca9e4ad08cf2f44d6750e541db88dc9"
related: []
---

## What happens

NonFungibleIdentity accepts a call to mintNFID only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAddress changes the signer.

## Evidence

- [mintNFID](https://etherscan.io/address/0xc324ada8f33eef36508d506f5b224de2fafd1f28#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAddress](https://etherscan.io/address/0xc324ada8f33eef36508d506f5b224de2fafd1f28#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1ab8…e59f](https://etherscan.io/address/0x1ab8fd1fca9eb6798cedd81786fd2161b9ffe59f), an account without code.

## Reviewer notes

### Mechanism

mintNFID (contracts/nfid.sol, line 40) recovers a signer on line 51 and tests it on line 54 against the signer it keeps in storage (signatureAddress() returns 0x1ab8fd1fca9eb6798cedd81786fd2161b9ffe59f). Neither isValidSignature selector is in the code, so that account is never asked. setAddress (contracts/nfid.sol, line 188) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
