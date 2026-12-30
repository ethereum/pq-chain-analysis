---
id: verifyingpaymaster-6a6b7f60-fixed-signer
format: 2
title: 'VerifyingPaymaster: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the signer is fixed, so a new contract is then
  needed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739#code
  copies: 9
  family: 16c5cbb60cfd99923c2c0d9d94630478
  upgradeable: 'no'
  admin: '0xff29474634b6d37bb1caf9b14f4f06575ce2e570'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
unfixed: no-vouch
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 84
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: _validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 32
  has: verifyingSigner = _verifyingSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  fn: verifyingSigner()(address)
  is: '0xff29474634b6d37bb1caf9b14f4f06575ce2e570'
  says: A signer fixed at deployment is 0xff29474634b6d37bb1caf9b14f4f06575ce2e570 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xff29474634b6d37bb1caf9b14f4f06575ce2e570'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x9f2a6eabb17a890fe8ea8f7e0145142e7b0afe42622d2f6e39672f416094b7c1'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: no-setter-1
  selector: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: no-setter-2
  selector: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  fn: updateVerifyingSigner(address)
  absent: true
  says: the code has no updateVerifyingSigner function
  for:
  - notes
- id: no-setter-3
  selector: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner function
  for:
  - notes
- id: no-setter-4
  selector: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - notes
- id: still-runs
  call: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000f977814e90da44bfa03b6295a0616a897441acec000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b56a6b7f6012ee5bef1cdf95df25e5045c7727c739000000000000000000000000000186a0000000000000000000000000000186a000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000080000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'called by the EntryPoint, the validation runs, and reports a wrong signature by a 1 at the end of its second word'
  for: [notes]
- id: state-1
  call: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  fn: getDeposit()(uint256)
  is: "24161413220742654"
  says: "its deposit in the EntryPoint, 24,161,413,220,742,654 wei"
  for: [notes]
- id: guard-1
  source: '0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739'
  file: "contracts/samples/VerifyingPaymaster.sol"
  line: 84
  has: "if (verifyingSigner != ECDSA.recover(hash, signature)) {"
  says: "the signature is the only test besides its length"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "77aeb8d96c9f24c3ae8d2b38835431831f74fc81e8c8dda0620d2abcd8f83967"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Key is set in the constructor with no setter: four absent-selector checks pass; only a new deployment replaces it, so unfixed: no-vouch holds (ruling of #5704)."
  claims: "9e6146a5887c342153eb7293f54ab02776f360b80a15ac76e238c2c33e5f3f5b"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: From the EntryPoint the validation runs and marks a wrong signature, the deposit is 0.0242 ETH, and the signature is the only test besides its length."
  claims: "8b62fb9cac6783fccba358fac218bd55d584ec4d68c5be5e05c1069229842541"
related: []
---

## What happens

VerifyingPaymaster accepts only a signer fixed at deployment; no function replaces it. If that account takes real code, sponsoring stops: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6a6b7f6012ee5bef1cdf95df25e5045c7727c739#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xff29…e570](https://etherscan.io/address/0xff29474634b6d37bb1caf9b14f4f06575ce2e570), an account without code.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (contracts/samples/VerifyingPaymaster.sol, line 73) recovers a signer on line 84 and tests it on line 84 against a signer fixed at deployment (verifyingSigner() returns 0xff29474634b6d37bb1caf9b14f4f06575ce2e570). Neither isValidSignature selector is in the code, so that account is never asked. verifyingSigner is written on line 32 of contracts/samples/VerifyingPaymaster.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: validatePaymasterUserOp has no flag, cap or pause of its own, and takes calls from the EntryPoint only. The signed data sets the time a sponsorship is valid. It pays from its EntryPoint deposit, 0.0242 ETH at the block; anyone can add to it. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2026-11-10, recovering 0xff29…e570; 16 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: stays no-vouch under the census ruling of #5704: the key is fixed in code and no setter selector is in the contract (checked); only a new deployment replaces it.
- 2026-12-28: read whether the signed function can still run (#209).
