---
id: contract-e05f0c88-rotate-signer-before-migrating
format: 2
title: Signer key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  code: bytecode
  code_url: https://etherscan.io/address/0xe05f0c88ddfcb48345c77c14a440be1d511f7e09#code
  copies: 2
  family: ecbd4330448b83282d414cc8ea7bec90
  upgradeable: 'no'
  admin: '0xd8aa0107e29281c1241faf461ce4fd8f358f181a'
value:
  usd: 1136
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSecretSigner with a new key before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  has: 60018686604051602001808364ffffffffff1664ffffffffff167b01000000000000000000000000000000000000000000000000000000028152600501828152602001925050506040516020818303038152906040526040518082805190602001908083835b60208310612cd05780518252601f199092019160209182019101612cb1565b51815160209384036101000a60001901801990921691161790526040805192909401829003822060008084528383018087529190915260ff8c1683860152606083018b9052608083018a9052935160a08084019750919550601f1981019492819003909101925090865af1158015612d4c573d6000803e3d6000fd5b5050604051601f190151600454600160a060020a03908116911614905061
  says: the signed path calls precompile 1 with all remaining gas and compares the recovered address with storage
    slot 4
  for:
  - evidence-1
  - justification
  - what
- id: revert-text
  bytecode: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  has: 610ded576040805160e560020a62461bcd02815260206004820152601d60248201527f4543445341207369676e6174757265206973206e6f742076616c69642e000000
  says: a mismatch reverts with 'ECDSA signature is not valid.'
  for:
  - what
- id: signer
  call: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: secretSigner()(address)
  is: '0xE6484cE616e5505F9B92168a30738a724D0b22D8'
  says: the stored signer is an account address
  for:
  - evidence-1
  - what
- id: sel-set
  selector: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: setSecretSigner(address)
  says: the contract has a function that replaces the signer
  for:
  - action
  - evidence-2
  - what
- id: owner-only
  call: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: setSecretSigner(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: OnlyOwner methods called by non-owner.
  says: setSecretSigner reverts for a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: owner()(address)
  is: '0xd8aa0107E29281C1241FAF461cE4FD8f358f181a'
  says: the owner is an account address
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xd8aa0107e29281c1241faf461ce4fd8f358f181a'
  is: empty
  says: 'the owner holds no code: it is a key'
  for:
  - notes
- id: owner-nonce
  nonce: '0xd8aa0107e29281c1241faf461ce4fd8f358f181a'
  is: 28
  says: the owner has sent 28 transactions
  for:
  - evidence-2
- id: signer-eoa
  code: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  is: empty
  says: 'the stored signer holds no code: it is a key'
  for:
  - notes
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  is: '629699999999999998'
  says: the contract holds 0.6297 ETH
  for:
  - what
- id: bal-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  at: 20000000
  is: '629699999999999998'
  says: it held the same at block 20,000,000
  for:
  - notes
- id: signer-nonce-old
  nonce: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  at: 10000000
  is: 19
  says: the signer's nonce at block 10,000,000
  for:
  - what
- id: signer-nonce-now
  nonce: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  is: 19
  says: 'the signer''s nonce now: unchanged since block 10,000,000'
  for:
  - what
- id: bal-15m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  at: 15000000
  is: '629699999999999998'
  says: same balance at block 15,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e05f0c88, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what-3: the card does not state dormancy: last recoveries blocks 6,694,575-6,694,588
    (2018); owner and signer nonces unchanged since before block 10,000,000; balance unchanged since 2018 (card
    says only since 20,000,000). Add: ''No signed bet has been placed since 2018'' with these checks (the card was
    edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signer key must be rotated before its account moves to real code. A signed path reverts unless the
    ECDSA-recovered address equals the stored signer key. A signer whose account takes real code stops matching;
    a 7702 delegation works. The owner can replace the key with setSecretSigner. The signer has sent nothing since
    block 10M; the balance is unchanged since 15M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: disagree. Dormancy sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show precompile-1 recovery compared with slot-4 signer, owner-only setSecretSigner (OnlyOwner revert), signer and owner are EOAs"
  claims: "dc371c92ce74ee2006357f088612cfc3238466ee1248b8639a7c504d6f561581"
related: []
---

## What happens

A signed path reverts unless the ECDSA-recovered address equals the stored signer key. A signer whose account takes real code stops matching; a 7702 delegation works. The owner can replace the key with setSecretSigner. The signer has sent nothing since block 10M; the balance is unchanged since 15M.

## Evidence

- [The signed path](https://etherscan.io/address/0xe05f0c88ddfcb48345c77c14a440be1d511f7e09#code) recovers with precompile 1 and compares the result with the stored signer.
- [setSecretSigner](https://etherscan.io/address/0xe05f0c88ddfcb48345c77c14a440be1d511f7e09#code) is restricted to the owner, a key that has sent 28 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. The payable function with selector 0xbf3083c7 (eight words of arguments) appears to reach, through 0x2a04, a block at 0x2c4b (not traced to the end) that hashes a 5-byte value and a 32-byte value, calls precompile 1 with all remaining gas, and compares the recovered address with storage slot 4 (secretSigner()); a mismatch reverts with 'ECDSA signature is not valid.'. setSecretSigner(address) (0xd702087f) writes slot 4 and first requires the caller to equal slot 0 (owner()). The signer and the owner are both accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with real code: the only precompile call is the one above, and no code-size check precedes it.
- Ruled out: A direct call by the signer that does the same act: the signer's address is only compared with the recovered one; the owner-only setter checks slot 0, not slot 4.
- Ruled out: One more address runs this code (the study's family); its state is its own and is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
