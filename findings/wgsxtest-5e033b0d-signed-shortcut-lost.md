---
id: wgsxtest-5e033b0d-signed-shortcut-lost
format: 2
title: wgsxtest holders whose accounts take real code lose their signed permits
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  name: wgsxtest
  code: bytecode
  code_url: https://etherscan.io/address/0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before moving, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: name-fn
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: name()(string)
  is: wgsxtest
  says: the token answers name() as wgsxtest
  for:
  - name
- id: supply
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: totalSupply()(uint256)
  is: '200000000000000001000099'
  says: 200,000 tokens exist at the block
  for:
  - what
- id: transfer-ok
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0xf1fea8474d53b9a096b01105600285414bd8424f'
  is: true
  says: a transfer from the token's largest holder succeeds at the block
  for:
  - what
- id: approve-direct
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the permit owner approves the same spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: permit-selector
  selector: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
- id: approve-selector
  selector: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - notes
- id: permit-ok
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000001b8a37bff7d282598b9d150a7f2b15345cda715ad2f653bd1494fb512151ac43dd487420fc4afb5979792fcaa09c8170b35bb87f361c9a739acba57fa308141078'
  is: ''
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000001b8a37bff7d282598b9d150a7f2b15345cda715ad2f653bd1494fb512151ac43dd487420fc4afb5979792fcaa09c8170b35bb87f361c9a739acba57fa308141078'
  reverts_with: 'wGSX: invalid signature'
  says: 'the same signature under another owner reverts with wGSX: invalid signature'
  for:
  - evidence-2
  - justification
  - what
- id: permit-typehash
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit signs the EIP-2612 Permit typehash
  for:
  - evidence-2
- id: domain
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xa909d1e6b57e1b8a86777692567cd11f1a9ee1f0c6895d16f6dc4a45c68dfbe8'
  says: the domain separator the accepted signature was built over at the block
  for:
  - evidence-2
- id: nonce
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the owner's nonce is 0, the one the accepted permit used
  for:
  - evidence-2
- id: ec-call
  bytecode: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  has: 5f6001828787876040515f815260200160405260405161140a949392919061283f565b6020604051602081039080840390855afa
  says: permit calls the ecrecover precompile at 0x01 and gives it all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  has: 6020604051035190505f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561149d57508973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must be non-zero and equal the permit's owner argument
  for:
  - evidence-1
  - what
- id: no-1271-final
  selector: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: code
  code: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  is: contract
  bytes: 11527
  says: the address runs 11,527 bytes of its own code, not a proxy
  for:
  - evidence-1
- id: minter
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: minter()(address)
  is: '0xf1fea8474d53b9a096b01105600285414bd8424f'
  says: the minter at the block is 0xf1fea8474d53b9a096b01105600285414bd8424f
  for:
  - notes
- id: holder-balance
  call: '0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1fea8474d53b9a096b01105600285414bd8424f'
  is: '199998999801101315486465'
  says: the minter holds almost all of the supply at the block
  for:
  - what
- id: holder-code
  code: '0xf1fea8474d53b9a096b01105600285414bd8424f'
  is: delegation
  says: the minter's account holds an EIP-7702 delegation, which keeps recovering
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e033b0d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: wgsxtest is an unverified 11,527-byte ERC-20 whose permit (selector 0xd505accf, body at 0x12cd) builds
    the EIP-2612 digest, calls ecrecover with all gas and accepts the signature only when the recovered address
    equals the owner argument; approve writes the same allowance from the caller. A holder whose account takes real
    code loses the signed path, an EIP-7702 delegation keeps it, and the direct approve stays open: a migration
    notice, INFORMATIONAL under PQ-19. The fix is to tell holders to approve directly before moving. Read from bytecode
    (no verified source at Sourcify or Blockscout); the author''s 19 checks re-ran ok and the refuter agreed on
    all of them, adding its own probes (a signed permit accepted at the block, the same signature refused under
    another owner, an expired deadline refused). The card stays a candidate on bytecode evidence; re-read it if
    source verifies. No correction was needed.'
- who: "reader-89"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit (0x12cd-0x14dc) compares the ecrecover result with the owner argument, has no ERC-1271 path, and approve() returns true at the block, so the notice holds."
  claims: "25b24465512d530bc4219af0fb428e8ac5571c839ba5d2d35b2e8d29b4a0356c"
related: []
---

## What happens

wgsxtest is live: 200,000 tokens exist, almost all held by its minter. A signed permit is accepted only when the signer is the owner named in the call. A holder whose account takes real code loses the signed path; a direct approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4#code) is unverified; permit recovers the signer with the ecrecover precompile and never asks the account itself.
- [The code](https://etherscan.io/address/0x5e033b0d34a2d6828ac428100f2ca61fccc2efb4#code) accepts a valid permit at the block and reverts with 'wGSX: invalid signature' when another owner is named.

## Reviewer notes

### Mechanism

The code is unverified: 11,527 bytes with one external call in the whole runtime. Selector 0xd505accf enters permit at 0x12cd; the dispatcher's only jump to 0x12cd is at 0x053a. The body first requires block.timestamp <= deadline (its failure reads 'wGSX: permit expired'), then increments nonces[owner] (one SLOAD and one SSTORE, mapping slot 8), builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae... (the EIP-2612 Permit typehash), the domain separator and (owner, spender, value, nonce, deadline), and calls the precompile at 0x01 with all gas (PUSH1 1 ... GAS STATICCALL at 0x141b). The returned word is masked to an address and required to be non-zero and equal to the owner argument (the compiled comparison at 0x142e-0x149c), then _approve(owner, spender, value) is called at 0x16e1. approve(address,uint256) (body at 0x065a) calls the same _approve at 0x16e1 with CALLER as the owner, so both paths write the same allowance. The code has no isValidSignature selector and makes no other call, so a signer with real code is never asked another way and permit is the only signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so a signer whose account has real code is never asked another way.
- Ruled out: A fixed gas amount: the precompile gets all gas (GAS STATICCALL), so no call fails on activation day with nobody migrating; the dossier's replay record holds no run of this address's transactions.
- Ruled out: A signature another party already holds and acts on: the permit is checked in the same call that uses it, so this is not a voucher or a channel state.
- Ruled out: A closed path: a permit signed by the named owner is accepted at block 26,438,999, and nothing in the code can turn permit off (its body reads no pause flag).
- Ruled out: A missing direct path: approve from the same account returns true at the block, and both permit and approve end in the same internal _approve.
- Ruled out: An unused implementation or a proxy: the address runs 11,527 bytes of its own code, makes no delegatecall, and the study's scan lists one address with this code.
- Ruled out: A holder that already has code today: the account holding almost all the supply holds an EIP-7702 delegation, which EIP-8151 still recovers; the notice is for accounts that take real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
