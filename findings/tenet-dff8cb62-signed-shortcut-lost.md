---
id: tenet-dff8cb62-signed-shortcut-lost
format: 2
title: Tenet token holders whose accounts take real code lose delegateBySig
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  name: Tenet
  code: verified
  code_url: https://etherscan.io/address/0xdff8cb622790b7f92686c722b02cab55592f152c#code
  copies: 2
  family: 1853adf6b82431b9db88aba00afd02e6
  upgradeable: 'no'
  admin: '0x5a3403617a387ea54030a36f71c195e22a0d76af'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call from the
  account keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: name()(string)
  is: Tenet
  says: the token's name is Tenet
  for:
  - name
  - what
- id: symbol
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: symbol()(string)
  is: TEN
  says: the token's symbol is TEN
  for:
  - what
- id: supply
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply of 1,000,000 TEN
  for:
  - evidence-3
- id: owner-balance
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a3403617a387ea54030a36f71c195e22a0d76af'
  is: '1000000000000000000000000'
  says: the whole supply sits at the owner's address
  for:
  - evidence-3
  - whose
- id: owner
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: owner()(address)
  is: '0x5a3403617a387ea54030a36f71c195e22a0d76af'
  says: the contract's owner is 0x5a3403617a387ea54030a36f71c195e22a0d76af
  for:
  - whose
- id: delegatebysig
  selector: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate
  selector: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: delegate(address)
  says: the code has a direct delegate call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  has: 6020604051602081039080840390855afa
  says: the code calls the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: typehash-code
  bytecode: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code holds the Delegation typehash
  for:
  - notes
- id: typehash
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  fn: DELEGATION_TYPEHASH()(bytes32)
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the delegation typehash is the standard Delegation(delegatee,nonce,expiry) hash
  for:
  - what
- id: invalid-sig
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'delegateBySig: invalid signature'
  says: a signature that recovers address zero is rejected
  for:
  - evidence-1
  - justification
  - what
- id: digest
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bf9db3202e046fbdc82279142121063f64fab8af9fc3cb67d84cf0862c80475a7190c0868388e1deebfc48cba8e86b9bc285383af9deae9c12929be920da80ec3'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xdff8cb622790b7f92686c722b02cab55592f152c':
      stateDiff:
        '0x194520786657be1e093e5b2bc8663299ed491a0ac2a74bc3154a37ff1287fd7b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the signer's nonce set to 1, a signature over this digest passes at the block
  for:
  - evidence-1
  - what
- id: nonce
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bf9db3202e046fbdc82279142121063f64fab8af9fc3cb67d84cf0862c80475a7190c0868388e1deebfc48cba8e86b9bc285383af9deae9c12929be920da80ec3'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'delegateBySig: invalid nonce'
  says: the same call without that nonce reverts on the signer's nonce check
  for:
  - notes
- id: expired
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b07b4c9b6afc7994db0dff326e98a69fc7d30acd31d994db865243c5432293371534b2d8e6ba765deb27bb23817a7ce995ed9e9f075bde89006af0fe099d1679b'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'delegateBySig: signature expired'
  says: an expired signature is rejected; the signer chooses the expiry
  for:
  - notes
- id: direct
  call: '0xdff8cb622790b7f92686c722b02cab55592f152c'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5a3403617a387ea54030a36f71c195e22a0d76af'
  is: 0x
  says: the holder sets its own delegation by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dff8cb62, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tenet (TEN) 0xdff8cb62, unverified code read at the block: delegateBySig recovers the holder''s
    own ECDSA signature over the contract''s EIP-712 digest (nonce and expiry guard it, no pause, cap or window),
    and the direct delegate() does the same act for the caller; no ERC-1271 selector is in any form (0x1626ba7e,
    0x20c13b0b and OpenZeppelin 5.6''s 0x0b135d3f are absent), the address runs its own code (no proxy slot), and
    a signature computed over the digest executes at the block, so the path is live. PQ-19 migration notice, INFORMATIONAL
    rather than the study''s LOW: only the signed route stops, by the holder''s own move to real code, and delegate
    keeps working. The refuter computed its own signature and saw it execute without any state override, tried all
    its angles and agreed with no objection; it noted the row''s old 69-transaction figure is stale study data,
    not a card claim. The code is unverified, so the card stays a candidate at bytecode evidence. Card checked with
    tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover, rejects a zero result and has no ERC-1271 path, a signed delegation executes at the block, and the direct delegate does the same act."
  claims: "71bd64c1ac231f633d218fb00ea3e98f387ac8129c0837cee2a501575529b1af"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig's ECDSA recovery is checked against the live supply held by the owner at the block"
  claims: "04b07f39ed7e33e6688dcc8cff81e2ff1c21031c25fd9f76f2b48b027c937dd7"
related: []
---

## What happens

Tenet (TEN) lets a holder delegate votes with a signature anyone can submit to delegateBySig; it recovers the signer with ecrecover and rejects a zero result. A holder whose account takes real code loses that signed path; a direct call from the account works, and an EIP-7702 delegation keeps it.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xdff8cb622790b7f92686c722b02cab55592f152c#code) is live at block 26,438,999: it calls ecrecover with all gas, rejects a zero result, and has no ERC-1271 selector.
- [delegate](https://etherscan.io/address/0xdff8cb622790b7f92686c722b02cab55592f152c#code) sets the caller's own delegation with no signature.
- [The token](https://etherscan.io/address/0xdff8cb622790b7f92686c722b02cab55592f152c#readContract) has 1,000,000 TEN in supply, all held at one address at block 26,438,999.

## Reviewer notes

### Mechanism

The code, read from bytecode, is a Compound-style token. delegateBySig (0xc3cda520) builds the EIP-712 digest keccak256(0x1901 || keccak256(abi.encode(DOMAIN_TYPEHASH, keccak256("Tenet"), chainid, address(this))) || keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce, expiry))): the constants 0x8cad9568... (0x17a7) and 0xe4832905... (0x1835) are in the code. It calls the precompile at address 1 with GAS (all remaining gas; bytes 6020604051602081039080840390855afa at 0x1941-0x1951, the only STATICCALL in the code), then requires the recovered address != 0 ("delegateBySig: invalid signature"), nonce == nonces[signer]++ ("delegateBySig: invalid nonce") and expiry >= block.timestamp ("delegateBySig: signature expired"), then calls _delegate(signatory, delegatee) at 0x28c7, which writes delegates[signatory] = delegatee (slot 6) and moves votes. No pause, cap or window: the only guards are the signature, the nonce and the expiry the signer chooses. At the block a signature over that digest passes with the signer's nonce set to 1 by state override; without it the call reverts "invalid nonce", and expiry 1 reverts "signature expired". delegate(address) (0x5c19a95c) jumps to 0x0e63 and calls _delegate(msg.sender, delegatee) with no signature. No EXTCODESIZE or EXTCODEHASH anywhere and neither isValidSignature selector is present, so the signer's account is never asked. totalSupply and balanceOf(owner 0x5a3403617a387ea54030a36f71c195e22a0d76af) are both 1e24 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Fixed gas: the precompile call passes GAS (all remaining gas), so the recovery is not a fixed-gas fault.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the only STATICCALL is the ecrecover.
- Ruled out: A pause, window or cap on the signed path: the function's only checks are the signature, the nonce and the expiry, and a valid signature passes at the block.
- Ruled out: An unused or retired token: totalSupply and balanceOf(owner) are both 1e24 at the block, so the token has a live supply held at one address.
- Ruled out: Another copy of the code: the study's family holds 2 addresses; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
