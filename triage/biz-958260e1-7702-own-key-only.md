---
id: biz-958260e1-7702-own-key-only
format: 2
title: "Account logic accepts only the account's own key"
status: candidate
severity: INFORMATIONAL
justification: "Its validation accepts only the account's own key; taking real code stops its signatures and locks what it holds."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x958260e10e1c760b85c944082a7b942fecc9025e"
  name: "Biz"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x958260e10e1c760b85c944082a7b942fecc9025e#code
  proxy_of:
  copies: 506663
  family: 5fca14e7c21e90902ece1b0104ea5d89
  upgradeable: "no"
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the EIP-7702 delegation, or move anything the account holds out, before taking real code at its address."
evidence_level: source
checks:
- id: own-key
  source: "0x958260e10e1c760b85c944082a7b942fecc9025e"
  file: "src/Biz.sol"
  line: 290
  has: "isValid = (address(this) == ECDSA.recover(hash, signature));"
  says: "the account accepts only its own key"
  for: [what, evidence-1, justification]
- id: validate-entry
  source: "0x958260e10e1c760b85c944082a7b942fecc9025e"
  file: "src/Biz.sol"
  line: 169
  has: "bool isValid = _validateSignature(_getEncodedMsgHash(BIZ_USEROP_HASH, userOpHash), userOp.signature);"
  says: "validateUserOp passes the user operation hash to the same check"
  for: [what, evidence-2]
- id: account-code
  code: "0x958260e10e1c760b85c944082a7b942fecc9025e"
  is: contract
  bytes: 6905
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ERC-4337 account logic: validateUserOp and ERC-1271 accept a signature only when ECDSA.recover equals address(this), the account's own address. As an EIP-7702 delegation it keeps working; if the account takes this logic as real code, its signatures stop counting and what it holds locks.

## Evidence

- [Biz.sol](https://etherscan.io/address/0x958260e10e1c760b85c944082a7b942fecc9025e#code) accepts a signature only when ECDSA.recover(hash, signature) equals address(this) (line 290).
- [validateUserOp](https://etherscan.io/address/0x958260e10e1c760b85c944082a7b942fecc9025e#code) and isValidSignature both pass their hash to that check (lines 169 and 195).

## Reviewer notes

### Mechanism

src/Biz.sol line 290 sets isValid = (address(this) == ECDSA.recover(hash, signature)). validateUserOp (line 163) calls _validateSignature on line 169, and isValidSignature (line 194) calls it on line 195. The guard check is separate; the signature check compares only with address(this), and no stored key stands beside it. Under EIP-8151 the recovery returns no address for an account with real code, so the signatures stop counting; as an EIP-7702 delegation the account is exempt and keeps working. The account holds no value at the block.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
