---
id: pocket-e4f51fa0-signed-shortcut-lost
format: 2
title: Pocket Pad holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still sets
  the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  name: POCKET
  code: bytecode
  code_url: https://etherscan.io/address/0xe4f51fa0e49f025971890e0a9c483fc3355470f8#code
  copies: 3
  family: 5c8cf157091b7416148f09e80e2535ba
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 97
impact: liveness
action: Tell Pocket Pad holders whose accounts will take real code to set allowances with approve; permit stops
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: name()(string)
  is: Pocket Pad
  says: the token's own name is Pocket Pad, which is not an identifier
  for:
  - name
- id: symbol
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: symbol()(string)
  is: POCKET
  says: the token's symbol, used as its identifier here, is POCKET
  for:
  - evidence-3
  - name
- id: supply
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - whose
- id: balance-self
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - evidence-3
  - whose
- id: holder-balance
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c7a621158d1a0f91774eefa976c90000c23aa63'
  is: '692608965445456504682946'
  says: an account outside the contract holds 692,608.97 tokens
  for:
  - evidence-3
  - whose
- id: permit-fn
  selector: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
- id: permit-live
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  data: '0xd505accf00000000000000000000000072d8adb93b5290c5fa4b48f631d8acf4f7a8d74d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001bce54e546a11aa10af205e8cb5d1ef800aa4547e4eadaf10e9617fc7d011fabbc78d1f7cc551d036fbf9d6fcefa3e92df1cef76d92a0a736c6fc0f57cb2c96ff3'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by a key whose account has no code is accepted at the block, whoever sends it
  for:
  - evidence-1
  - what
- id: permit-expired
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  data: '0xd505accf00000000000000000000000072d8adb93b5290c5fa4b48f631d8acf4f7a8d74d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bce54e546a11aa10af205e8cb5d1ef800aa4547e4eadaf10e9617fc7d011fabbc78d1f7cc551d036fbf9d6fcefa3e92df1cef76d92a0a736c6fc0f57cb2c96ff3'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x62791302'
  says: a permit past its deadline is refused with ERC2612ExpiredSignature
  for:
  - evidence-1
- id: permit-holder
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001bce54e546a11aa10af205e8cb5d1ef800aa4547e4eadaf10e9617fc7d011fabbc78d1f7cc551d036fbf9d6fcefa3e92df1cef76d92a0a736c6fc0f57cb2c96ff3'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e46'
  says: the recovered address must equal the holder named in the call, or permit reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-owner
  selector: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: approve-fn
  selector: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '777'
  from: '0x72d8aDb93b5290C5FA4b48f631d8acf4f7a8d74D'
  is: true
  says: a holder sets an allowance with a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-real
  call: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5c7a621158d1a0f91774eefa976c90000c23aa63'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  says: a holder's approval of the Permit2 contract stands at the block
  for:
  - evidence-2
- id: approve-tx
  tx: '0x639fa42a922cabde2d66b9cee39574a53cea5fbac6b9b01e5d0713c2f95f7531'
  to: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  ok: true
  says: a holder's approve call on the token succeeded in block 26,343,831
  for:
  - evidence-2
- id: signer-empty
  code: '0x72d8adb93b5290c5fa4b48f631d8acf4f7a8d74d'
  is: empty
  says: the account that signed the permit has no code at the block
  for:
  - notes
- id: created
  code: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  is: empty
  at: 26343177
  says: the address had no code at block 26,343,177
  for:
  - notes
- id: code-size
  code: '0xe4f51fa0e49f025971890e0a9c483fc3355470f8'
  is: contract
  bytes: 4638
  says: the address runs 4,638 bytes of code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4f51fa0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pocket Pad''s token (unverified, bytecode evidence) has an EIP-2612 permit that recovers with
    ecrecover and compares with the owner named in the call, reverting ERC2612InvalidSigner otherwise, with one
    STATICCALL to the precompile and no ERC-1271 branch; a direct approve stays open. A holder loses only the signed
    way, and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice, PQ-19),
    a candidate on bytecode. Live at the block and impossible to close (no pause, owner or admin; both EIP-1967
    slots zero). The card is named from symbol() (POCKET) because name() is ''Pocket Pad''. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: 0xd505accf is permit, the recovery is compared with the owner argument (another owner reverts ERC2612InvalidSigner), one STATICCALL to 0x01, no 1271; approve sets the allowance"
  claims: "2851ecb7f2693f3430256a0412c04799703f3b8531fe4b8ed70dd4b0e8324364"
related: []
---

## What happens

The Pocket Pad token sets an allowance by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. The signed path is live at the block, with no pause or owner in the code; nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xe4f51fa0e49f025971890e0a9c483fc3355470f8#code) recovers the holder named in the call with ECDSA; another address is refused, and the account is never asked.
- [approve](https://etherscan.io/address/0xe4f51fa0e49f025971890e0a9c483fc3355470f8#writeContract) sets the caller's own allowance with no signature, and a holder's approval stands at the block.
- [The token](https://etherscan.io/address/0xe4f51fa0e49f025971890e0a9c483fc3355470f8#readContract) has 1,000,000,000 POCKET in supply, all held outside it.

## Reviewer notes

### Mechanism

permit (0xd505accf) is OpenZeppelin 5 ERC20Permit. It reverts with ERC2612ExpiredSignature (0x62791302) when block.timestamp is past the deadline, takes the holder's nonce from the mapping at slot 7, builds the EIP-712 digest from the domain separator 0xa4870ec7... and the Permit type hash 0x6e71edae..., recovers the signer with a STATICCALL to 0x01 that forwards all remaining gas (GAS), and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner argument; it then writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3) passes CALLER to the same allowance writer, so the holder sets the same allowance without a signature. The runtime code holds neither ERC-1271 selector, no pause and no owner function, and a permit signed by a key whose account has no code is accepted at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is in the runtime code, and permit has no branch on the signer's code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to 0x01 forwards all remaining gas, so no amount is capped and nothing fails on activation day.
- Ruled out: a signature checked after others relied on it: permit is checked in the same call that sets the allowance, and no other function of the 13 selectors recovers a signature.
- Ruled out: implementation code never used on its own: the address had no code at block 26,343,177, and at the block it is a token with holders whose transfers and approvals are its own.
- Ruled out: a pause or an owner that switches the signed path off: neither pause() nor owner() is in the code, and there is no setter among its 13 functions.
- Ruled out: copies: the study's row stands for 3 addresses of one code family; this card is this address alone, and each other copy is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
