---
id: contract-02116f83-signed-shortcut-lost
format: 2
title: Share token holders lose permit once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder who moves to real code loses permit; approve by direct call sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  code: bytecode
  code_url: https://etherscan.io/address/0x02116f83252e058199c5583b39ed4a4d73a5db1f#code
  proxy_of: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  copies: 69
  family: 153607e758bd0e50061d4ec4c823bbe9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code and that approve by direct call still
  works.
evidence_level: bytecode
checks:
- id: clone-code
  bytecode: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  has: 363d3d373d3d3d363d7336b8a09751085d1a669fda1bf08d17e61ad490c95af43d82803e903d91602b57fd5bf3
  says: the token's code is the EIP-1167 clone pattern that forwards every call to 0x36b8a09751085d1a669fda1bf08d17e61ad490c9
  for:
  - evidence-2
  - what
- id: clone-size
  code: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  is: contract
  bytes: 45
  says: the token's code is 45 bytes, the clone pattern and nothing else
  for:
  - evidence-2
  - what
- id: impl-size
  code: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  is: contract
  bytes: 6369
  says: the implementation holds 6,369 bytes of code at the block
  for:
  - evidence-1
- id: permit-fn
  selector: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's dispatcher has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-body
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 5b834211156109bc5760405162461bcd60e51b815260206004820152601d60248201527f45524332305065726d69743a206578706972656420646561646c696e6500000060448201526064016105aa565b6001600160a01b038716600090815260096020526040812080547f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9918a918a918a919086610a0983611865565b909155506040805160208101969096526001600160a01b0394851690860152929091166060840152608083015260a082015260c0810186905260e0016040516020818303038152906040528051906020012090506000610aa68260085460405161190160f01b6020820152602281019190915260428101829052600090606201604051602081830303815290604052805190602001209050919050565b90506000610ab682878787611192565b9050896001600160a01b0316816001600160a01b031614610b195760405162461bcd60e51b815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e6174757265000060448201526064016105aa565b610b248a8a8a610dee565b5050505050505050505056
  says: 'permit''s whole body: deadline, the owner''s nonce, the stored domain separator, recovery, the owner match,
    the allowance write'
  for:
  - evidence-1
  - what
- id: permit-owner
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 610ab682878787611192565b9050896001600160a01b0316816001600160a01b031614610b1957
  says: permit goes on only when the address recovered from (v, r, s) equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 5b610b248a8a8a610dee56
  says: after the match permit calls the allowance writer at 0x0dee with the owner, the spender and the value
  for:
  - evidence-3
- id: ecrecover
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to precompile 1 (ecrecover) that forwards all gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 1626ba7e
  absent: true
  says: the code does not hold the ERC-1271 selector, so it never asks a signer that is a contract
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 0b135d3f
  absent: true
  says: nor the form some compilers emit, 0x0b135d3f shifted left one bit
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  fn: approve(address,uint256)
  says: the implementation's dispatcher has approve
  for:
  - action
  - evidence-3
  - what
- id: approve-body
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 5b6000336104bc818585610dee56
  says: approve calls the same allowance writer at 0x0dee with the caller as owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pool-gate
  bytecode: '0x36b8a09751085d1a669fda1bf08d17e61ad490c9'
  has: 48617368666c6f7745524332303a20546f6b656e2063616e206f6e6c79206265
  says: 'mint and burn revert with ''HashflowERC20: Token can only be minted / burned by the pool'' for other callers'
  for:
  - what
- id: pool
  call: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  fn: _authorizedPools(address)(bool)
  args:
  - '0xd0cd2141774c2b0f86858a63e8b83b41bdc77a57'
  is: true
  says: the pool named in the clone's constructor is authorised to mint and burn this token
  for:
  - what
- id: symbol
  call: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  fn: symbol()(string)
  is: LP-TSC-USDC
  says: the token's symbol on chain is LP-TSC-USDC
  for:
  - what
- id: domain
  call: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xc03c1e85c4c8941522f1be302a7846c2e5f209dc00175290c9cd2b6c42b634b9'
  says: 'the stored domain separator is the EIP-712 one for this clone''s name, version 1.0, chain 1 and this address:
    it was set up'
  for:
  - what
- id: supply
  call: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  fn: totalSupply()(uint256)
  is: 8447639195
  says: 8,447,639,195 units of the token are outstanding at the block
  for:
  - evidence-2
  - what
- id: holder
  call: '0x02116f83252e058199c5583b39ed4a4d73a5db1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3abd9631eb7f097c546fcb12a0dbe143b8d80793'
  is: 3999999999
  says: one holder has 3,999,999,999 units at the block
  for:
  - evidence-2
  - what
- id: holder-eoa
  code: '0x3abd9631eb7f097c546fcb12a0dbe143b8d80793'
  is: empty
  says: that holder is an account with no code, one whose key could sign a permit today
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02116f83, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A minimal-proxy clone of an unverified pool share token (symbol LP-TSC-USDC), judged from the
    implementation''s bytecode, so a candidate. permit requires an ecrecover result equal to the owner argument,
    with no ERC-1271 call; approve writes the same allowance by a direct call. PQ-19, INFORMATIONAL (was LOW): a
    holder whose account takes real code loses only permit. Live at the block: the permit path reads only a deadline,
    a nonce and the stored domain separator, and the token has a supply. No call in the 90 days; the pool behind
    it was not read and the card says nothing of what the share is worth. No team is named: the HashflowERC20 revert
    strings are a lead in the notes. No correction by the reader; the refuter agreed.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-body/permit-owner/ecrecover/no-1271 show an owner-only ecrecover permit with no guard; approve-body shows the direct twin; clone-code, supply and holder-eoa show this clone is in use"
  claims: "219f2ac5b9f27bc90e770f295aae7e0ccafba2f6e48e38f48c8b8290aa2ef8d0"
related: []
---

## What happens

This clone is a pool's share token, LP-TSC-USDC, with supply outstanding. Its permit takes only an ECDSA signature that recovers to the owner; no flag or pause guards it, so it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x36b8a09751085d1a669fda1bf08d17e61ad490c9#code) recovers the permit signer with ecrecover, requires it to equal the owner and has no ERC-1271 call.
- The [token](https://etherscan.io/address/0x02116f83252e058199c5583b39ed4a4d73a5db1f#code) is a 45-byte clone of that code with supply outstanding; a holder with no code holds part of it.
- approve in the [same code](https://etherscan.io/address/0x36b8a09751085d1a669fda1bf08d17e61ad490c9#code) sets the caller's own allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The token (45 bytes) is an EIP-1167 clone of 0x36b8a09751085d1a669fda1bf08d17e61ad490c9 and runs that code on its own storage. Neither has verified source; this is read from the runtime bytecode. The dispatcher sends 0xd505accf (permit) to 0x03aa and on to 0x096c with no modifier. There: block.timestamp must not exceed the deadline; the owner's nonce (mapping at slot 9) is read and incremented; the EIP-2612 struct hash is hashed with the domain separator stored in slot 8; 0x1192 recovers the signer (s in the lower half, v 27 or 28, then a static call to precompile 1 with all gas, the code's one external call); the result must equal the owner argument, else it reverts 'ERC20Permit: invalid signature'; then 0x0dee writes the allowance (mapping at slot 6) and logs Approval. The body reads no stored flag, pause, cap or window. approve (0x04ae) calls the same 0x0dee with the caller as owner. initialize (0xde7ea79d) ran in the clone's constructor: it stored the name, symbol, decimals and domain separator and authorised the pool 0xd0cd2141774c2b0f86858a63e8b83b41bdc77a57 in the mapping at slot 7; mint, burn and the setter 0xe8f912ac require a caller in that mapping. The code has no delegatecall, selfdestruct or upgrade function. A lead, not a fact: its revert strings start with 'HashflowERC20:'; no verified source or team page names this address, so no team is named.

### Checks

- Header facts: this address alone, at block 26,438,999; 69 addresses run this code.
- Ruled out: an ERC-1271 path: the code's one external call is the static call to precompile 1 at 0x125d; 0x1626ba7e, 0x0b135d3f and 0x20c13b0b are absent.
- Ruled out: a switch that closes permit: its body (0x096c to 0x0b2f) reads only the owner's nonce and the stored domain separator; the code has no pause and no owner.
- Ruled out: an unused copy: the stored domain separator is the one derived from this clone's name and address, and it has supply and a holder with no code.
- Ruled out: a fixed gas amount for the recovery: the static call forwards all gas (GAS at 0x125c).
- Ruled out: the other 68 clones of this code: each has its own state and its own row; none was read here.
- Ruled out: recent use: the dossier shows no call in the 90 days to the block; an explorer (a lead) shows the last transfer in June 2023 and the last approve in August 2024. The pool was not read, so the card does not say the shares can be redeemed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
