---
id: contract-7176c8c1-fixed-signer
format: 2
title: Collection factory stops if its one-time signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose new collections and can''t make it vouch; it can''t be set again.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  project: mintable
  code: bytecode
  code_url: https://etherscan.io/address/0x7176c8c1331379e573a4e1a35c711eb4f437b19b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code (an EIP-7702 delegation keeps working) while this factory
  should create collections.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  has: 5b6002546001600160a01b039182169116149796
  says: the recovered address is compared with the signer stored in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  has: 5b6105985760405162461bcd60e51b815260206004820152600b60248201526a496e76616c69642073696760a81b
  says: the creation function reverts 'Invalid sig' when the signature check fails
  for:
  - what
- id: set-once
  bytecode: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  has: 5b6002545f906001600160a01b0316156109975760405162461bcd60e51b815260206004820152600b60248201526a105b1c9958591e481cd95d60aa1b
  says: setSigner reverts 'Already set' when slot 2 already holds a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-reverts
  call: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  reverts_with: Already set
  says: replacing the signer reverts 'Already set', even from the admin
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  fn: signer()(address)
  is: '0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  says: the stored signer is 0x32f3...c2cc
  for:
  - action
  - what
- id: signer-code
  code: '0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  is: empty
  says: the signer key's account has no code
  for:
  - action
  - evidence-2
- id: valid-sig
  call: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  fn: isValidSignature(uint256,uint256,bytes)(bool)
  args:
  - '1'
  - '500000000'
  - '0x132944f8203c8795b112313676abdff16a21338cf784bb306d5b93cd19dbf42006c58dd5e89f9fe508bd65b23123d976aa6f20c2ccac1f566696b61836d5790d1c'
  from: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  is: 'true'
  says: the signature of the real creation still checks against the stored signer
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x9652dcf03d2b1071432ca23e5996ba67dcddc7eca1006190312534b0c2ed944b'
  to: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  ok: true
  says: a signed collection creation succeeded at block 21,272,768 (November 2024)
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  is: 2
  says: the factory has created one contract
  for:
  - what
- id: no-1271
  bytecode: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: version
  call: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  fn: version()(string)
  is: Mintable v3.1
  says: the contract names itself Mintable v3.1
  for:
  - project
- id: slot6-exchange
  storage: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  slot: 6
  is: '0x349f4b1cf5313aa0782ac90fd8413debd947386d'
  says: the factory calls the exchange 0x349f... during creation
  for:
  - what
- id: exchange-paused
  call: '0x349f4b1cf5313aa0782ac90fd8413debd947386d'
  data: '0xba694b3800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7176c8c1331379e573a4e1a35c711eb4f437b19b'
  reverts_with: '0x4e00e513'
  says: createContractByFactory on the exchange reverts ContractNotActive when the factory calls it
  for:
  - what
- id: exchange-flag-off
  storage: '0x349f4b1cf5313aa0782ac90fd8413debd947386d'
  slot: 9
  is: '0x0'
  says: the exchange's active flag is off
  for:
  - what
- id: exchange-admin
  call: '0x349f4b1cf5313aa0782ac90fd8413debd947386d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  is: 'true'
  says: the factory admin holds DEFAULT_ADMIN_ROLE on the exchange
  for:
  - what
- id: admin-live
  nonce: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  min: 1976
  says: the admin account is live
  for:
  - what
- id: admin-resume
  call: '0x349f4b1cf5313aa0782ac90fd8413debd947386d'
  data: '0x569a995f'
  from: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  is: 0x
  says: setContractActive() runs when the admin calls it
  for:
  - what
- id: other-resume
  call: '0x349f4b1cf5313aa0782ac90fd8413debd947386d'
  data: '0x569a995f'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f'
  says: setContractActive() refuses a caller without the admin role
  for:
  - what
- id: "who-sends"
  tx: "0x9652dcf03d2b1071432ca23e5996ba67dcddc7eca1006190312534b0c2ed944b"
  to: "0x7176c8c1331379e573a4e1a35c711eb4f437b19b"
  ok: true
  says: "an account other than the key sent the signed creation, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7176c8c1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: the signed creation path is dormant today (the exchange in slot 6 reverts ContractNotActive,
    flag off); the card must say so and that its admin 0x02a5... can switch it back on with setContractActive(),
    keeping the notice; path-closed: the path is paused but reopenable by a live admin, so the notice stands but
    must state the dormancy (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified collection factory (version() says Mintable v3.1), read from bytecode: creation needs
    a signature whose recovery (all gas) equals the signer in slot 2; setSigner reverts Already set once a signer
    is stored, even for the admin, so the row moves from rotate-signer to fixed-signer, INFORMATIONAL (was LOW):
    it breaks only if the signer''s holder moves that account to real code. Reader correction after the refuter:
    What happens now says creation is paused today (the exchange in slot 6 reverts ContractNotActive, flag in slot
    9 off) and that the admin 0x02a5... (DEFAULT_ADMIN_ROLE, nonce 1976) can resume it; a simulated setContractActive()
    from it succeeds and reverts for others. Stays candidate: bytecode evidence; whose and the signer''s holder
    are open questions.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered address with slot 2 (compare) and setSigner reverts 'Already set' even from the admin; creation is paused on the exchange and the live admin can resume it"
  claims: "05d8ce820fe27ab737153fa3c543f907ed7cfe9b7836ba43bbe653ff9e87a925"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Creation checks ecrecover against the slot-2 signer; setSigner reverts 'Already set' even from the admin; signer has no code; the creator sends. Paused today, admin can resume, so dormant not closed."
  claims: "477707c8dc43e78af19f2903ec0f5198dd012d2c33b07f94d98d238c21b5e00f"
related: []
---

## What happens

This factory creates a collection for a fee only with a signature of one stored signer key, which can be set only once. If its account takes real code, none can be created and creators can't make it vouch. Creation is paused today, and the admin can resume it; it made one collection, in 2024.

## Evidence

- The [deployed code](https://etherscan.io/address/0x7176c8c1331379e573a4e1a35c711eb4f437b19b#code) compares the recovered address with the stored signer and refuses to set a signer twice.
- The [one collection creation](https://etherscan.io/tx/0x9652dcf03d2b1071432ca23e5996ba67dcddc7eca1006190312534b0c2ed944b) was signed by the signer key, an account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The payable function 0x471f3281 (name, symbol, uri, signature, owner and four numbers) checks a signature through isValidSignature(uint256,uint256,bytes) (0xafe340c6): it hashes the message, recovers it with ecrecover (GAS STATICCALL to 0x01, all gas forwarded) and compares the result with the address in slot 2 (signer()); on mismatch it reverts 'Invalid sig'. It then checks a nonce against slot 7, takes a fee (0.007 or 0.015 ETH), CREATEs a clone and initializes it. setSigner (0x6c19e783) reverts 'Already set' when slot 2 is non-zero and is the only SSTORE to slot 2; signer() returns 0x32f3...c2cc, so the key cannot be replaced. The contract has no proxy or delegatecall. The signer key's account has no code and nonce 3. The real call at block 21,272,768 from 0x02a5...80ab created one collection; replaying its signature through isValidSignature from that sender at the block returns true. The creator sends the call and brings the signature. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the key: setSigner reverts 'Already set' at the block, and no other SSTORE writes slot 2.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature(bytes32,bytes) selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the recovery is GAS STATICCALL, which forwards all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an upgrade: no proxy slot and no delegatecall; the tool reads it as not upgradeable.
- Who holds the signer key 0x32f3…c2cc is not read, and the finding doesn't rest on it: the creator sends the call, and an account other than the key sent the one creation so far.
- Money behind the signature: none. The creation fee is paid in the signed call itself, so a refusal takes no fee.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open question is answered as not needed, and what a refusal costs is said (#6055).
