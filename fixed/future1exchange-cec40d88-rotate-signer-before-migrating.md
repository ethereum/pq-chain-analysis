---
id: future1exchange-cec40d88-rotate-signer-before-migrating
format: 2
title: 'Future1exchange: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcec40d88ddac37305f6d56e3daedda7b1e0ce971'
  name: Future1exchange
  code: verified
  code_url: https://etherscan.io/address/0xcec40d88ddac37305f6d56e3daedda7b1e0ce971#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32234ddf6b5322328ae1521ef1bcd6377ce99e23'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setFeeAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcec40d88ddac37305f6d56e3daedda7b1e0ce971'
  file: Future1exchange.sol
  line: 169
  has: require(ecrecover(_mrs[0],_v,_mrs[1],_mrs[2]) == feeAddress,"Invalid Signature");
  says: createEscrow recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcec40d88ddac37305f6d56e3daedda7b1e0ce971'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcec40d88ddac37305f6d56e3daedda7b1e0ce971'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcec40d88ddac37305f6d56e3daedda7b1e0ce971'
  file: Future1exchange.sol
  line: 118
  has: function setFeeAddress
  says: setFeeAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcec40d88ddac37305f6d56e3daedda7b1e0ce971'
  fn: feeAddress()(address)
  is: '0x8b29cfb173abb7a7fe0a9dac4f5ede8da94872f3'
  says: The signer it keeps in storage is 0x8b29cfb173abb7a7fe0a9dac4f5ede8da94872f3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8b29cfb173abb7a7fe0a9dac4f5ede8da94872f3'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: createEscrow line 169 accepts only ecrecover == feeAddress with no ERC-1271 path; live owner can replace it via setFeeAddress (line 118); feeAddress 0x8b29\u202672f3 has no code."
  claims: "d210e5be565a3b7bfa247b9dbdece0b4a91136bb7992843ad7252f5b800c4ca4"
related: []
---

## What happens

Future1exchange accepts a call to createEscrow only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setFeeAddress changes the signer.

## Evidence

- [createEscrow](https://etherscan.io/address/0xcec40d88ddac37305f6d56e3daedda7b1e0ce971#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setFeeAddress](https://etherscan.io/address/0xcec40d88ddac37305f6d56e3daedda7b1e0ce971#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8b29…72f3](https://etherscan.io/address/0x8b29cfb173abb7a7fe0a9dac4f5ede8da94872f3), an account without code.

## Reviewer notes

### Mechanism

createEscrow (Future1exchange.sol, line 167) recovers a signer on line 169 and tests it on line 169 against the signer it keeps in storage (feeAddress() returns 0x8b29cfb173abb7a7fe0a9dac4f5ede8da94872f3). Neither isValidSignature selector is in the code, so that account is never asked. setFeeAddress (Future1exchange.sol, line 118) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
