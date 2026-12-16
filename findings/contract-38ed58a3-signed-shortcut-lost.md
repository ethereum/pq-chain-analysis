---
id: contract-38ed58a3-signed-shortcut-lost
format: 2
title: EDEN EARTH DAO NOTE holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  code: bytecode
  code_url: https://etherscan.io/address/0x38ed58a367bec07499a6394f46a95a21e4da2a64#code
  proxy_of: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  copies: 1
  upgradeable: 'no'
  admin: '0xc7af29a29dbebc4437736fa61b209f95703c5d84'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: clone-code
  code: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  is: contract
  bytes: 45
  says: the clone holds 45 bytes of contract code at the block
  for:
  - evidence-3
  - what
- id: clone-delegate
  bytecode: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  has: 7312b8243118dd9a2b114c008f7418f51728f935c55af4
  says: the clone code pushes implementation 0x12b8... and delegatecalls it
  for:
  - evidence-3
  - what
- id: impl-code
  code: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  is: contract
  bytes: 15237
  says: the implementation holds 15,237 bytes of contract code at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: name()(string)
  is: EDEN EARTH DAO NOTE
  says: the clone answers EDEN EARTH DAO NOTE to name() at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: symbol()(string)
  is: ednEARTH
  says: the clone answers ednEARTH to symbol() at the block
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: decimals()(uint8)
  is: 3
  says: the clone answers 3 to decimals() at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: totalSupply()(uint256)
  is: '760000000'
  says: the clone's total supply is 760,000,000 raw units at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: owner()(address)
  is: '0xc7af29a29dbebc4437736fa61b209f95703c5d84'
  says: owner() at the clone is 0xc7af29a29dbebc4437736fa61b209f95703c5d84
  for:
  - evidence-3
  - what
- id: domain-sep
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xa9716f60addb9a39e994b45998269afddeb071284929b618125f0f2679e6d664'
  says: the clone's EIP-712 domain separator is set at the block
  for:
  - evidence-3
  - what
- id: permit-sel
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: approve(address,uint256)
  says: the implementation code has the direct approve function
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - action
  - justification
  - what
- id: no1271old
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation code has no legacy ERC-1271 isValidSignature(bytes,bytes) selector
  for:
  - justification
  - what
- id: no3009a
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the implementation code has no EIP-3009 transferWithAuthorization selector
  for:
  - notes
- id: no3009b
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the implementation code has no EIP-3009 receiveWithAuthorization selector
  for:
  - notes
- id: permit-typehash
  bytecode: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: ecdsa-recover
  bytecode: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  has: 6020604051602081039080840390855afa
  says: the recovery sequence puts GAS before STATICCALL, forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: holder-code
  code: '0x695711561da72e6f34d407ed70ff4fc479b6ec86'
  is: empty
  says: the fresh permit holder has no code at the block
  for:
  - evidence-1
- id: holder-nonce
  nonce: '0x695711561da72e6f34d407ed70ff4fc479b6ec86'
  is: 0
  says: the fresh permit holder has sent no transactions at the block
  for:
  - evidence-1
- id: holder-token-nonce
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: nonces(address)(uint256)
  args:
  - '0x695711561da72e6f34d407ed70ff4fc479b6ec86'
  is: '0'
  says: the holder's permit nonce is 0 at the block
  for:
  - evidence-1
- id: permit-ok
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x695711561da72e6f34d407ed70ff4fc479b6ec86'
  - '0x3333333333333333333333333333333333333333'
  - 1
  - 2000000000
  - 28
  - '0xf2d417292fb9421e734b031fd2e63c04555f3361a388509cfa5f3c2807389890'
  - '0x7b9086674c0b0d5b0da09e8b9ee13773f7d3514990456e9bef1c02f1c58107a2'
  is: []
  says: a permit signed by a fresh account is accepted at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4444444444444444444444444444444444444444'
  - '0x3333333333333333333333333333333333333333'
  - 1
  - 2000000000
  - 28
  - '0xf2d417292fb9421e734b031fd2e63c04555f3361a388509cfa5f3c2807389890'
  - '0x7b9086674c0b0d5b0da09e8b9ee13773f7d3514990456e9bef1c02f1c58107a2'
  reverts_with: INVALID_SIGNER
  says: the same signature named to another holder reverts INVALID_SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-stub
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x3333333333333333333333333333333333333333'
  - 1
  - 2000000000
  - 28
  - '0xf2d417292fb9421e734b031fd2e63c04555f3361a388509cfa5f3c2807389890'
  - '0x7b9086674c0b0d5b0da09e8b9ee13773f7d3514990456e9bef1c02f1c58107a2'
  reverts_with: INVALID_SIGNER
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit reverts identically when the named holder answers ERC-1271
  for:
  - action
  - justification
  - what
- id: permit-sets
  call: '0x2222222222222222222222222222222222222222'
  fn: check()(uint256,uint256,uint256)
  is:
  - 1
  - 1
  - 1
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x63d505accf60e01b60005273695711561da72e6f34d407ed70ff4fc479b6ec8660045273333333333333333333333333333333333333333360245260016044526377359400606452601c6084527ff2d417292fb9421e734b031fd2e63c04555f3361a388509cfa5f3c280738989060a4527f7b9086674c0b0d5b0da09e8b9ee13773f7d3514990456e9bef1c02f1c58107a260c4526000600060e4600060007338ed58a367bec07499a6394f46a95a21e4da2a645af16101205263dd62ed3e60e01b60005273695711561da72e6f34d407ed70ff4fc479b6ec866004527333333333333333333333333333333333333333336024526020610100604460007338ed58a367bec07499a6394f46a95a21e4da2a645afa50637ecebe0060e01b60005273695711561da72e6f34d407ed70ff4fc479b6ec866004526020610140602460007338ed58a367bec07499a6394f46a95a21e4da2a645afa506060610100f3'
  says: permit sets allowance to 1, succeeds and increments the holder's nonce to 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 5
  from: '0x695711561da72e6f34d407ed70ff4fc479b6ec86'
  is: true
  says: a direct approve call from the fresh holder returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  call: '0x2222222222222222222222222222222222222222'
  fn: check()(bool,uint256,uint256)
  is:
  - true
  - 5
  - 1
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x63095ea7b360e01b6000527333333333333333333333333333333333333333336004526005602452602060806044600060007338ed58a367bec07499a6394f46a95a21e4da2a645af160c05263dd62ed3e60e01b600052732222222222222222222222222222222222222222600452733333333333333333333333333333333333333333602452602060a0604460007338ed58a367bec07499a6394f46a95a21e4da2a645afa5060606080f3'
  says: approve sets allowance[msg.sender][spender] to 5 and returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns an address only for empty code or an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-38ed58a3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL candidate card from bytecode evidence: 45-byte EIP-1167 clone
    delegatecalls unverified implementation 0x12b82431 and is in use (name EDEN EARTH DAO NOTE, symbol ednEARTH,
    decimals 3, totalSupply 760,000,000, owner 0xc7af29a2...); permit 0xd505accf recovers ECDSA against the named
    holder with all remaining gas and no ERC-1271 path; direct approve 0x095ea7b3 works; a holder whose account
    takes real code loses permit, EIP-7702 delegation still works. Kept at evidence_level bytecode and status candidate.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks reproduce at block 26438999 from bytecode and chain reads: the 45-byte EIP-1167 clone delegates to unverified 0x12b82431, is initialized as EDEN EARTH DAO NOTE with 760,000,000 supply and owner set, permit (0xd505accf) recovers ECDSA against the named holder with all gas and no ERC-1271 path, and direct approve (0x095ea7b3) works; candidate PQ-19 INFORMATIONAL notice is right."
  claims: "efaea0d429aacf86ce0295507caf89e159ced16dd4aa5b53dc4ed20c8ad9266e"
related: []
---

## What happens

EDEN EARTH DAO NOTE is an EIP-1167 clone that runs a token implementation carrying an ERC-20 with permit. A holder sets an allowance by an ECDSA-signed permit or by direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x38ed58a367bec07499a6394f46a95a21e4da2a64#code) accepts a fresh key's ECDSA signature and reverts INVALID_SIGNER unless it recovers the named holder.
- [approve](https://etherscan.io/address/0x38ed58a367bec07499a6394f46a95a21e4da2a64#code) sets the caller's allowance by a direct call, with no signature.
- [The clone](https://etherscan.io/address/0x38ed58a367bec07499a6394f46a95a21e4da2a64#code) is a 45-byte EIP-1167 proxy that delegatecalls 0x12b8…35c5; its name, supply and owner are set.

## Reviewer notes

### Mechanism

At block 26,438,999 this address is a 45-byte EIP-1167 clone whose runtime pushes 0x12b8243118dd9a2b114c008f7418f51728f935c5 and DELEGATECALLs it with all remaining gas; the implementation is 15,237 bytes of unverified code. Its permit (0xd505accf) builds the EIP-712 Permit digest (type hash 0x6e71edae...), calls precompile 0x01 with all remaining gas (GAS before STATICCALL at offset 0x2113), requires the recovered address to equal the holder argument (else INVALID_SIGNER), sets allowance[holder][spender] = value and increments the holder's nonce. approve (0x095ea7b3) sets allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is in the runtime code. The clone is initialized: name() 'EDEN EARTH DAO NOTE', symbol() 'ednEARTH', decimals() 3, totalSupply() 760,000,000 raw units, owner() 0xc7af29a29dbebc4437736fa61b209f95703c5d84, DOMAIN_SEPARATOR() 0xa9716f60addb9a39e994b45998269afddeb071284929b618125f0f2679e6d664.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code, and a permit naming a holder whose code returns the magic value reverts INVALID_SIGNER.
- Ruled out: a fixed gas amount on the recovery: the recovery STATICCALL is preceded by GAS (offset 0x2113), and a valid permit succeeds at the block.
- Ruled out: a stored or fixed signer: the recovered address is compared with the holder named in the call (a permit naming another address reverts INVALID_SIGNER), not a stored key, so this is PQ-19, not PQ-17.
- Ruled out: a signature checked later after another party relied on it: permit recovers and uses the signature in the same call.
- Ruled out: a locked path: permit only sets an allowance, and direct approve from the caller sets allowance[msg.sender][spender] = 5 without a signature.
- Ruled out: another ECDSA-signed shortcut: the EIP-3009 transferWithAuthorization and receiveWithAuthorization selectors are absent.
- Ruled out: an unused clone: name() is EDEN EARTH DAO NOTE, symbol() ednEARTH, decimals() 3, totalSupply() 760,000,000 raw units and owner() 0xc7af29a29dbebc4437736fa61b209f95703c5d84 at the block; the dossier lists no copies.
- Ruled out: a pause or window that closes permit at the block: a valid permit succeeds at the block.
- Ruled out: the implementation address as this card's subject: the code runs through clone 0x38ed58a367bec07499a6394f46a95a21e4da2a64, which holds the token state; the implementation has its own row.
- Ruled out: a sender gas limit failure: the dossier lists no replays for this code family, so the card cites none and claims nothing about gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
