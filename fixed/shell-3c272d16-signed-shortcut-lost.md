---
id: shell-3c272d16-signed-shortcut-lost
format: 2
title: Shielded Shell Sandbox permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'A holder moving its account to real code loses permit; nothing locks: approve grants the same allowance.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  name: SHELL
  code: bytecode
  code_url: https://etherscan.io/address/0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a#code
  copies: 2
  family: 609b920c1f8eb05c932d6a5b4ad55096
  upgradeable: 'no'
  admin: '0xd7ee3ab2da087de6f694c13a5223c784a7c3e89b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Grant allowances by approve from an account before moving it to real code; its permit stops working.
evidence_level: executed
checks:
- id: symbol
  call: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: symbol()(string)
  is: SHELL
  says: the token's symbol, its identifier on the chain
  for:
  - name
- id: permit-ok
  call: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3AD73Fd52b8669583512e4891F8d3E9831c7EADd'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4611686018427387904
  - 28
  - '0xb69e06c034ebd5e2ed57d976b1a1ae2285f6e75a5432f611963574b738d6481a'
  - '0x2802865e910f246d65f448c9579091c1282a725d77ab5e7126a3f47d6b85a370'
  is: ''
  says: 'a permit signed by the holder''s key over the standard digest succeeds: the recovery matches the owner
    named in the call'
  for:
  - evidence-2
  - justification
  - what
- id: permit-mismatch
  call: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4611686018427387904
  - 28
  - '0xb69e06c034ebd5e2ed57d976b1a1ae2285f6e75a5432f611963574b738d6481a'
  - '0x2802865e910f246d65f448c9579091c1282a725d77ab5e7126a3f47d6b85a370'
  reverts_with: '0x2db01671'
  says: the same signature naming another owner reverts with the no-argument error, so the recovered address must
    equal the owner argument
  for:
  - evidence-1
  - evidence-2
  - what
- id: approve-direct
  call: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x3AD73Fd52b8669583512e4891F8d3E9831c7EADd'
  is: true
  says: the same allowance is granted by a direct call from the holder's account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recovery
  bytecode: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  has: '0x60015afa'
  says: the runtime calls the signature precompile at 0x01 with all remaining gas; the sequence occurs once
  for:
  - evidence-1
- id: typehash
  bytecode: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit digest uses the standard EIP-2612 permit typehash
  for:
  - notes
- id: no-1271
  selector: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no ERC-1271 hook that would answer for an account with code
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns nothing for an account with real code, and a recovery costs 200 or 3,100
    gas more'
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: totalSupply()(uint256)
  is: 15000000000000000000000000000
  says: the whole SHELL supply at the block, 15,000,000,000 tokens
  for:
  - what
- id: owner-balance
  call: '0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7Ee3AB2da087de6F694c13a5223C784a7C3E89b'
  is: 15000000000000000000000000000
  says: the contract's owner account holds that whole supply; no other account holds any
  for:
  - what
- id: owner-account
  code: '0xd7ee3ab2da087de6f694c13a5223c784a7c3e89b'
  is: empty
  says: the owner holding the supply is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xd7ee3ab2da087de6f694c13a5223c784a7c3e89b'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c272d16, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SHELL token ''Shielded Shell Sandbox'' (unverified code, card filed candidate but the executed
    evidence — a permit signed by a fresh key over the standard EIP-712 digest succeeding, the same signature naming
    another owner reverting 0x2db01671, approve returning true — lifted the card''s confirmed status; the confirm
    reader can re-grade to bytecode/candidate if the executed evidence is not accepted as source-equivalent): the
    standard EIP-2612 permit recovers with one all-gas ecrecover (recovered address must equal the owner argument,
    else Missed), no ERC-1271 selector in either form in the 7,206-byte runtime code, beside the direct approve.
    Re-rated LOW to INFORMATIONAL: PQ-19 migration notice — a holder whose account takes real code loses the permit
    shortcut while approve keeps working; an EIP-7702 delegation keeps the signed path working. State stated: the
    owner EOA holds the entire 15,000,000,000 SHELL supply (the only holder), 1 transaction called the token in
    90 days, and transfer/transferFrom consult an outside guard contract at slot 7 (permit and approve make no such
    call). The row stands for 2 same-code addresses (the second unnamed, flagged in ruled_out for its own row).
    Author and refuter agree (13 re-run checks; the refuter closed the author''s selector gap); no correction to
    the draft.'
- who: "reader-88"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rebuilt the EIP-2612 digest from chain state: the check's signature recovers to the holder; mismatch reverts 0x2db01671; approve grants the same allowance with no signature; no ERC-1271 selector."
  claims: "7b530ef975ad2de161cab385e428b4ce7c1c4e356aae0325e826790028beebac"
related: []
---

## What happens

The token grants a spending allowance by signed permit or by a direct approve call. A holder whose account takes real code loses the signed path: the recovery returns nothing and permit reverts; approve keeps working. Its whole 15,000,000,000 supply sits in one account, the contract's owner.

## Evidence

- [Permit](https://etherscan.io/address/0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a#code) recovers each signature with the precompile and reverts unless the recovered address is the owner named in the call.
- At the block a valid [permit](https://etherscan.io/address/0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a#code) succeeds, the same signature naming another owner reverts with a four-byte error, and [approve](https://etherscan.io/address/0x3c272d16dd5cc738ff946dc578dab1e203a2eb4a#code) returns true for the same allowance.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, offsets 0x0155-0x0338) validates owner and spender, requires a future deadline (error 0x15320233) and a v inside one byte, reads the signer's nonce from the slot-2-keyed mapping and builds the EIP-712 digest over the stored name (slot 4), version '1', the chain id and this address; the runtime holds the standard permit typehash 0x6e71edae12b1b97f... once, and makes one call to the signature precompile at 0x01, with all remaining gas (bytes 60015afa). The recovered address must equal the owner argument: the same signature naming another owner reverts with error 0x2db01671 (Missed), and a fresh key's signature over the standard digest with the contract's own domain succeeds, writes allowance[owner][spender] and logs Approval (executed as eth_call at the block). approve (0x095ea7b3) writes allowance[msg.sender][spender] from the caller with no signature and returns true. transfer and transferFrom additionally call an outside contract stored at slot 7, selector 0x829b0f72, and revert with 0xad74afc3 when it fails; permit and approve make no such call. No verified source anywhere; no ERC-1271 selector. Under the change an owner whose account holds real code recovers to nothing, so permit reverts with 0x2db01671; approve needs no recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path that would keep answering for an account with code: the final selector 0x1626ba7e is absent (check no-1271), and the recovery is the only precompile call (check recovery).
- Ruled out: A fixed gas amount at the recovery: the precompile is called with all remaining gas (byte sequence 60015afa, one occurrence), so the change's higher recovery price cannot fail the call by itself.
- Ruled out: A voucher another party holds and the contract checks later (the rated root issue): the signature is checked in the same call that grants the allowance, so nobody holds it beforehand and nothing is owed on it.
- Ruled out: A replay on the fork engine: the study's tables list no replay and no traced recovery for this code, so the executed calls are the evidence and the level rests on them.
- Ruled out: A replay on the fork engine: the study's tables list no replay and no traced recovery for this code, so the executed calls are the evidence.
- Ruled out: The second address of this code family (the study's tables put two addresses on it): this card is this address's own state - its owner, balances and executed calls were read at the block; the other copy was not read and needs its own row.
- Ruled out: A real transaction of this token that fails under the change on its sender's gas limit: none is listed in the study's replay record, and the study's two-week trace window shows no recovery of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
