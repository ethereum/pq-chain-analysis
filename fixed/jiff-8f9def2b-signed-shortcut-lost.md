---
id: jiff-8f9def2b-signed-shortcut-lost
format: 2
title: JIFF holders whose accounts take real code lose their signed permits
status: candidate
severity: INFORMATIONAL
justification: Moving an account to real code stops its permit signatures; the same holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  name: JIFF
  code: bytecode
  code_url: https://etherscan.io/address/0x8f9def2bdefeb90978b1e42207e3a4829298607a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa745edbdb2e2d54aced0af9c0f725e6dc74980e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before moving, since their permit signatures
  then stop working.
evidence_level: bytecode
checks:
- id: name-fn
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: name()(string)
  is: JIFF
  says: the token answers name() as JIFF
  for:
  - name
  - what
- id: supply
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: totalSupply()(uint256)
  is: '1337000000000000000000'
  says: 1,337 JIFF exist at the block
  for:
  - what
- id: permit-selector
  selector: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - notes
- id: approve-selector
  selector: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - notes
- id: permit-ok
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b0ecdf3f3c3c239d9dc4b38b95ae7ed05e55e1304c758dd457053a91b820addc14093a6fdf111fdc655c7b8855e543c81fb705f9910ce2b08a8c684b51565a315'
  is: ''
  says: a permit signed by the owner named in the call is accepted at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-wrong-owner
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b0ecdf3f3c3c239d9dc4b38b95ae7ed05e55e1304c758dd457053a91b820addc14093a6fdf111fdc655c7b8855e543c81fb705f9910ce2b08a8c684b51565a315'
  reverts_with: '0xddafbaef'
  says: the same signature under another owner reverts with InvalidPermit
  for:
  - evidence-2
  - what
- id: permit-other-key
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001be5b9dedd2d433ffc3ba4ece5fc005bb20d30ac4b8acfef390a1a0bf411af42494b4ec1ecf310663b2b386fa73753ccf69a7304da2afed73fa18353bd5cd74aa8'
  reverts_with: '0xddafbaef'
  says: a signature by another key, presented for this owner, reverts with InvalidPermit
  for:
  - evidence-2
- id: nonce-owner
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the owner's nonce is 0, the value the accepted permit was signed over
  for:
  - notes
- id: approve-direct
  call: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: approve from the same account returns true at the block, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271-final
  selector: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: code
  code: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  is: contract
  bytes: 12121
  says: the address runs 12,121 bytes of its own code, not a proxy
  for:
  - evidence-1
- id: ec-call
  bytecode: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  has: 60208060805f60015afa
  says: permit calls the ecrecover precompile at 0x01 and gives it all gas
  for:
  - evidence-1
  - what
- id: recovered-eq-owner
  bytecode: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  has: 93853d510361069757
  says: the permit compares the answer of the recovery with the expected signer and jumps when they differ
  for:
  - evidence-2
- id: invalid-permit
  bytecode: '0x8f9def2bdefeb90978b1e42207e3a4829298607a'
  has: 63ddafbaef5f526004601cfd
  says: the mismatch jumps to a revert carrying InvalidPermit (0xddafbaef)
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: JIFF is an unverified ERC-20 whose permit (selector 0xd505accf, body at 0x04f8) recovers the signer
    with ecrecover and requires it to equal the owner named in the call, reverting InvalidPermit otherwise, while
    approve sets the caller''s allowance directly. Neither ERC-1271 selector is in the code, so a holder whose account
    takes real code loses the signed approval and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL
    under PQ-19. The card is bytecode evidence and stays a candidate; it holds nothing and had 5 calls in 90 days,
    so the notice is for holders who use gasless approvals. The refuter agreed and the filing check accepted the
    card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit at 0x04f8 requires ecrecover's answer to equal the owner argument and otherwise reverts InvalidPermit, and approve at 0x132b returns true unsigned, so PQ-19's signed path beside a direct call holds."
  claims: "c07c0c2d083a6b8953fc84e53f7b6bef54972a5bafb2d78cfe7f34944b6793cd"
related: []
---

## What happens

JIFF is an ERC-20 token with 1,337 JIFF issued. Its permit is live: it accepts an approval signed by the owner named in the call, and never asks the account itself. A holder whose account takes real code loses that signed path; a direct approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [code](https://etherscan.io/address/0x8f9def2bdefeb90978b1e42207e3a4829298607a#code) is unverified; permit recovers the signer with ecrecover, gives it all gas, and never asks the account itself.
- [code](https://etherscan.io/address/0x8f9def2bdefeb90978b1e42207e3a4829298607a#code) accepts a permit for the owner named in the call; another owner or another key gets InvalidPermit.

## Reviewer notes

### Mechanism

Unverified code, 12,121 bytes. The dispatcher sends selector 0xd505accf to 0x04f8, the EIP-2612 permit body, which holds the runtime's only call to the precompile at 0x01 (GAS then STATICCALL, the answer written to memory 0x20). The body builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae..., the domain separator and (owner, spender, value, nonces[owner], deadline), then requires the word at memory 0x20 to equal the owner argument: on a mismatch it jumps to 0x0697, which reverts InvalidPermit (0xddafbaef). On success it stores the allowance for (owner, spender), increments the nonce and emits Approval (topic 0x8c5be1e5...). approve(address,uint256) at 0x132b writes the same allowance slot with CALLER as the owner, emits the same event and returns true, so the act stays open without a signature. The code has no isValidSignature selector and never asks the account whose key signed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code (0x1626ba7e and 0x20c13b0b absent), so a signer whose account has real code is never asked another way.
- Ruled out: A fixed gas amount: the precompile gets all gas (GAS immediately before the STATICCALL at 0x64f), so no call fails on activation day with nobody migrating; the dossier's replay record holds no run of this address's transactions.
- Ruled out: A signature another party already holds and acts on: the permit is checked in the same call that uses it, so this is not a voucher or a channel state.
- Ruled out: A closed or dormant path: a permit for the named owner is accepted at block 26,438,999, so the signed path is live and nothing has to be reopened.
- Ruled out: A missing direct path: approve from the same account returns true at the block, and both paths store the allowance for the caller or the named owner.
- Ruled out: A proxy or an unused implementation: the address runs 12,121 bytes of its own code, makes no delegatecall, and the study's scan lists one address with this code.
- Ruled out: A replay: the dossier holds none for this address, so the card rests on bytecode and calls at the block, and stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
