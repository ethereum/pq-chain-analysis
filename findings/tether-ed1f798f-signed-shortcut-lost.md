---
id: tether-ed1f798f-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: a holder whose account takes real code loses the signed permit path and keeps the
  direct approve call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  name: Tether
  code: bytecode
  code_url: https://etherscan.io/address/0xed1f798fc58099ee9b61eb86b985fc4daf83711c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x587dcc31f7ab7264d66c29f4c7a63b92a327e608'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly when permit stops accepting your signature; an EIP-7702 delegation keeps permit working.
evidence_level: bytecode
checks:
- id: tokname
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: name()(string)
  is: Tether
  says: the token answers name() with Tether
  for:
  - name
  - what
- id: toksym
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: symbol()(string)
  is: USDT
  says: the token answers symbol() with USDT
  for:
  - what
- id: supply
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the whole supply is minted: 1000000000000000000000000000 base units'
  for:
  - what
- id: ownerbal
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x587dcc31f7ab7264d66c29f4c7a63b92a327e608'
  is: '964676030953999900000000000'
  says: the owner address holds 964676030953999900000000000 base units, most of the supply
  for:
  - what
- id: permit-selector
  selector: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is in the runtime code
  for:
  - what
- id: approve-selector
  selector: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: approve(address,uint256)
  says: the approve selector is in the runtime code
  for:
  - what
- id: permit-accepts
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  data: '0xd505accf00000000000000000000000033b1963200f265e5455b068df90b1765200eccc4000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b1aa8a84bb7273904401a008c95ff1f7f2244139b6c08b1e16695f91e483c882d7c9da3000aaa214c1297dc58da18325ed59bfab2e35b6809b373cbb7106228cd'
  is: ''
  says: 'permit with a matching signature succeeds at the block: the recovered signer equals the owner named'
  for:
  - evidence-1
  - what
- id: permit-mismatch
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b1aa8a84bb7273904401a008c95ff1f7f2244139b6c08b1e16695f91e483c882d7c9da3000aaa214c1297dc58da18325ed59bfab2e35b6809b373cbb7106228cd'
  reverts_with: '0x4b800e46'
  says: permit reverts with the invalid-signer error when the recovered signer differs from the owner named
  for:
  - evidence-1
  - what
- id: permit-empty
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  data: '0xd505accf00000000000000000000000033b1963200f265e5455b068df90b1765200eccc4000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001bfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd03641410000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: permit reverts with its invalid-signature error when the precompile returns nothing
  for:
  - justification
  - what
- id: precompile-empty
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1716339b0a6eac40fab9760575ebb81155f0ef2af8862612937a92bb9e44a39f000000000000000000000000000000000000000000000000000000000000001bfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd03641410000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: the precompile returns empty output when r is one past the curve order (an invalid signature gives no revert)
  for:
  - evidence-2
- id: precompile-near
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1716339b0a6eac40fab9760575ebb81155f0ef2af8862612937a92bb9e44a39f000000000000000000000000000000000000000000000000000000000000001bfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd036413f0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000d68b843970331dd576cacb67964e17fb0b5053fb'
  says: the same call with r one bit less recovers a wrong signer, so the empty answer is this input's own verdict
  for:
  - evidence-2
- id: precompile-gas
  bytecode: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  has: 5afa
  says: the recovery call takes its gas from the gas opcode (bytes 5afa), so no fixed gas amount caps it
  for:
  - notes
- id: erc1271-final
  bytecode: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - evidence-3
  - what
- id: erc1271-legacy
  bytecode: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 overload's selector is absent from the code
  for:
  - evidence-3
  - what
- id: approve-open
  call: '0xed1f798fc58099ee9b61eb86b985fc4daf83711c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x00000000000000000000000000000000000dead0'
  is: true
  says: a direct approve call from an unrelated address succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: study-change
  ref: https://github.com/ethereum/pq-chain-analysis/blob/7bf25895ba7e70867bdcbc41c8e808d10fca0eed/studies/eip-8151-impact/README.md
  says: under the change the precompile returns the address only when the recovered account's code is empty or a
    7702 delegation, else nothing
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
- who: r-ed1f798f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — permit requires the recovered signer to equal the holder the call
    names, proven live at the block (a matching permit succeeds, a mismatch reverts 0x4b800e46 ERC2612InvalidSigner,
    and the raw precompile call with a flipped r returns empty while a neighbouring r recovers a wrong signer);
    approve from an unrelated address succeeds with no signature, and neither ERC-1271 selector (1626ba7e, 20c13b0b)
    is in the 7,555 bytes of unverified bytecode. The code has no verified source anywhere, so the card stays a
    candidate per the batch-9 ruling. No objections from the refuter, whose own disassembly and 14 re-run checks
    uphold it.'
- who: "reader-102"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block, executed against the chain rather than read from source: permit accepts a matching signature, reverts ERC2612InvalidSigner on a mismatch, reverts ECDSAInvalidSignature when the precompile answers empty, the raw precompile call with the flipped-r input returns nothing while a neighbouring r recovers a wrong signer, approve from an unrelated address succeeds, and neither ERC-1271 selector is in the 7,555 bytes. Nothing locks: approve remains, so PQ-19 is a migration notice, INFORMATIONAL. The card stays a candidate because the code is unverified bytecode and a second check has not confirmed it beyond the refuter's agreement."
  claims: "1cb7d81c9b064ee10f7b9f433dd2ea9fad25c996ba8f8114b923e435d1366fff"
related: []
---

## What happens

Holders of this token (its supply is minted) can approve a spender by a permit signature or by a direct approve call. permit requires the recovered signer to equal the holder the call names. A holder whose account takes real code loses permit; an EIP-7702 delegation still signs, and approve remains.

## Evidence

- [permit()](https://etherscan.io/address/0xed1f798fc58099ee9b61eb86b985fc4daf83711c#code) accepts a matching signature and requires the recovered signer to equal the holder the call names.
- Under EIP-8151 the precompile returns nothing for real code ([study](https://github.com/ethereum/pq-chain-analysis/blob/7bf25895ba7e70867bdcbc41c8e808d10fca0eed/studies/eip-8151-impact/README.md)).
- [approve()](https://etherscan.io/address/0xed1f798fc58099ee9b61eb86b985fc4daf83711c#code) from an unrelated address succeeds; no ERC-1271 selector is in the code, so a signer with code is never asked.

## Reviewer notes

### Mechanism

Compiled code in the OpenZeppelin 5.x style (no verified source, 7,555 bytes). The dispatcher holds permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (0xd505accf) beside approve(address,uint256) (0x095ea7b3); the code holds one staticcall, the recovery. permit (bytecode offsets 731-2009): reverts 0x62791302 (ERC2612ExpiredSignature) past the deadline, hashes the EIP-2612 struct (typehash 0x6e71edae..., the holder's nonce from slot 7) with the domain separator cached in the code (name Tether, version 1, chain 1, this address), and calls the precompile at 0x01 with the gas opcode's value (the call site's bytes end 5afa: gas opcode, then staticcall; no constant gas). It rejects s above (p-1)/2 (constant 0x7fff...20a0) and requires the recovered address to equal the owner argument: on a difference it reverts 0x4b800e46 (ERC2612InvalidSigner) naming the recovered address and the owner; when the precompile answers empty (a failed recovery today, an account with real code under the change) it reverts 0xf645eedf (ECDSAInvalidSignature). On a match it writes the allowance, emits Approval and increments the nonce (slot 7). approve is not gated: a call from an unrelated address succeeds (mint is owner-only). No ERC-1271 selector (1626ba7e or 20c13b0b) is in the code, so a signer whose account has code is never asked through it. The signature checks above ran against the chain at the block with a fresh key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer whose account has code: neither the final (1626ba7e) nor the legacy (20c13b0b) selector is in the code (checks erc1271-final, erc1271-legacy).
- Ruled out: A fixed gas amount on the recovery call (a PQ-14 shape): the call site's bytes end with the gas opcode then the staticcall (5afa), no constant (check precompile-gas).
- Ruled out: The recovered address compared with the caller: the matching permit call succeeds with the caller unset (the zero address), so the comparison is with the owner the call names (check permit-accepts).
- Ruled out: A second recovery or a stored signer key: the code holds one staticcall, to the precompile at 0x01, and the permit body reads no key slot - it compares the recovery with the owner argument only (bytecode read of offsets 1685-2009).
- Ruled out: The path closed or dormant: permit succeeds at the block (check permit-accepts) and approve succeeds from a plain address (check approve-open).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
