---
id: test-dba9c3de-signed-shortcut-lost
format: 2
title: Holders of the test token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  name: test
  code: bytecode
  code_url: https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code
  copies: 2
  family: 9533f2cae337f5be116f99010aa1ec73
  admin: '0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  is: contract
  bytes: 13810
  says: the address holds this contract's 13,810-byte runtime code
  for:
  - notes
- id: permit-fn
  selector: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit entry point
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code holds the standard ERC-2612 Permit typehash
  for:
  - notes
- id: ecrecover-call
  bytecode: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  has: '0x60015afa'
  says: the code makes a staticcall to the ecrecover precompile (address 0x01) with all gas forwarded
  for:
  - notes
- id: no-1271
  bytecode: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector in the plain form; the compiled shifted form is checked
    separately
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  has: '0x630b135d3f60e11b'
  absent: true
  says: no PUSH4-of-the-selector byte shape of a compiled ERC-1271 check
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: name-fn
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  fn: name()(string)
  is: test
  says: the token's name is test
  for:
  - name
- id: symbol-fn
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  fn: symbol()(string)
  is: test
  says: the token's symbol is test
  for:
  - notes
- id: supply
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  fn: totalSupply()(uint256)
  is: 104974298269624823938831998
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: permit-signer
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000a07b220987f5434cc260b1c3035d08bf8041dbd1000000000000000000000000000000000000000000000000000000000000dead'
  says: a signature that recovers elsewhere reverts naming the recovered address and the holder argument
  for:
  - evidence-1
  - what
- id: permit-exec
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  data: '0xd505accf00000000000000000000000024aa636859555b468b0e044b208da098e528a7ba00000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb3f9a85ee46ea399dd311dcbee75d3ac1ed028b3582c4988ffe6cdf8ae7a38787f5ca7891c9e6623296f1d05cc8c73b699bf864f75307a81f4981f113d9100b0'
  from: '0x0000000000000000000000000000000000001234'
  is: 0x
  says: 'a correctly signed permit succeeds while the caller is not the holder: the signed holder is the owner argument,
    not the caller'
  for:
  - what
- id: permit-code-owner
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  data: '0xd505accf00000000000000000000000024aa636859555b468b0e044b208da098e528a7ba00000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb3f9a85ee46ea399dd311dcbee75d3ac1ed028b3582c4988ffe6cdf8ae7a38787f5ca7891c9e6623296f1d05cc8c73b699bf864f75307a81f4981f113d9100b0'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x24aa636859555b468b0e044b208da098e528a7ba':
      code: '0x60006000fd'
  is: 0x
  says: 'with real code at the holder''s account the same permit still succeeds today: the path never consults it'
  for:
  - what
- id: approve-exec
  call: '0xdba9c3de0d41a4247d74ca17b1a098366fcd9314'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000beef0'
  - 1000
  from: '0x0000000000000000000000000000000000001234'
  is: true
  says: approve succeeds without a signature
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dba9c3de-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Test token (unverified 13,810-byte runtime, bytecode evidence, so the card files as candidate):
    an OpenZeppelin-5-style token (name and symbol test) whose permit recovers the signer with ECDSA, compares it
    only with the holder named in the call, and has no ERC-1271 or code-size branch, so a holder whose account takes
    real code loses the signed path while the executed direct approve keeps working — PQ-19, INFORMATIONAL (the
    row was LOW): the migration-notice shape, evidence bytecode. The load-bearing check permit-code-owner is executed,
    not inferred: a simulated permit succeeds with reverting code placed at the holder''s account via eth_call override
    — ruling out any branch that consults the holder''s account — and the comparison against the owner argument
    is executed (a signature recovering elsewhere reverts ERC2612InvalidSigner naming the recovered address and
    the holder argument). One more address runs this code (study family 9533f2ca..., second copy unidentified —
    no code scans allowed); its state was not read, and the card covers this address alone (a copy-hunt item for
    the lead). Refuters: both agreed with no objections (the first re-reading the runtime, the absent ERC-1271 selectors
    in plain, PUSH4-compiled and legacy form, the unreachable DELEGATECALL-shaped byte and the direct approve; the
    second trying the code-at-holder permit, the empty-ecrecover reverts in both pre- and post-fork forms, the direct
    approve with real code at the caller, the non-proxy state, the 9 txs/90d, the all-gas staticcall and the pinned
    block''s timestamp); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: permit recovers and must equal the holder argument (permit-signer), succeeds today with code at the holder (permit-code-owner), and approve needs no signature (approve-exec)."
  claims: "50b24d3fde2ec188404f136689d4f9fd44a936688b9c5c484ab50e9017e7559b"
related: []
---

## What happens

The token named test lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code) recovers the signer with ECDSA and must equal the holder named in the call.
- [approve](https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline against the block timestamp, reads the holder's permit nonce (a keccak of the holder and a fixed slot), builds the EIP-712 digest over the standard Permit typehash and the domain separator, and recovers the signer with one staticcall to the ecrecover precompile at address 0x01 (byte sequence 6001 5a fa, found once in the code). The recovered address must equal the owner argument: a signature that recovers elsewhere reverts with ERC2612InvalidSigner(recovered, owner), selector 0x4b800e46, executed at the block. On a match the allowance is written at the same helper approve reaches. approve (0x095ea7b3) writes the caller's own allowance with no signature. The code holds no ERC-1271 isValidSignature selector in plain, compiled-shifted or legacy form, and a simulated permit succeeds with real code placed at the holder's account, so no branch on the path consults the holder's account. Under EIP-8151 the recovery returns nothing for an account with real code, so those signatures are refused; an EIP-7702 delegation still recovers. The code is unverified (no source on the explorers): judged from bytecode and calls executed at block 26,438,999. State there: name and symbol 'test', 18 decimals, supply 104,974,298.269624823938831998 units, owner 0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243. One more address runs this code (the study's family data); this card reads only this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or extcodesize branch on the permit path: a simulated permit succeeds with reverting code placed at the holder's account, and no isValidSignature selector appears in the code in any compiled form
- Ruled out: another signed path: the code's single ecrecover staticcall serves permit; the dispatcher's other entries act on the caller or fixed addresses, not a signature
- Ruled out: a signature another party already holds and re-checks later: permit checks the signature inside the same call that spends it, so this is a migration notice, not a re-check issue
- Ruled out: an upgrade or delegate path: the only delegatecall byte in the code sits in the metadata tail after INVALID, and the dispatcher holds no upgrade function
- Ruled out: the second copy: one more address runs this code (the study's family data); its state was not read, and this card is this address alone
- Ruled out: dormancy: the token has a supply at the block and the study counted 9 calls to this address in the 90 days before it, the last in the study's window
- Ruled out: a fixed gas amount given to the precompile: the ecrecover call forwards all gas (the GAS opcode), so no activation-day regression is claimed

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
