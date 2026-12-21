---
id: contract-38d75c83-rotate-signer-before-migrating
format: 2
title: NFT sale's signed purchase stops if its authority key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the authority key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  code: bytecode
  code_url: https://etherscan.io/address/0x38d75c83cf7fe4287db8a10ba9e272f3020ab093#code
  proxy_of: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4c518bfd0afb4aa908cd6172032776cccab90a2f'
value:
  usd: 494
  basis: held
activity: {}
impact: liveness
action: Replace the authority key with updateAuthority before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 609b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166115a98b8b8080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f82011690508083019250505050505050848051906020012061319090919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff16146115ff57
  says: the purchase path loads the address in slot 0x9b, recovers the signature over its hash and jumps on only
    when the two are equal
  for:
  - evidence-1
  - justification
  - what
- id: sale
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 657263373231546f6b656e206d75737420626520617070726f766564
  says: 'the code is an NFT (ERC-721) sale: it holds the reason "erc721Token must be approved"'
  for:
  - what
- id: invalid
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert reason "Invalid signature" used when the comparison fails
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the recovery is OpenZeppelin's ECDSA library (its revert reasons are in the code)
  for:
  - what
- id: no1271
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: authority
  storage: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  slot: '0x9b'
  is: '0x1be50370f3103146457478604fd47dea9c4baf51'
  says: the stored authority key at the block
  for:
  - evidence-2
  - what
- id: authority-getter
  call: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  fn: waxAuthority()(address)
  is: '0x1be50370f3103146457478604fd47dea9c4baf51'
  says: waxAuthority() returns the key in slot 0x9b
  for:
  - notes
- id: setter
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 5b81609b60006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: updateAuthority writes its argument into slot 0x9b, the key the purchase path compares with
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  fn: owner()(address)
  is: '0x4baaf565b911b9f1b7f25aec6c6ee5b3f15f98d1'
  says: the owner at the block
  for:
  - action
- id: owner-live
  nonce: '0x4baaf565b911b9f1b7f25aec6c6ee5b3f15f98d1'
  min: 248
  says: the owner is an account that sends transactions
  for:
  - notes
- id: owner-can
  call: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  fn: updateAuthority(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x4baaf565b911b9f1b7f25aec6c6ee5b3f15f98d1'
  is: ''
  says: the owner can call updateAuthority at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: others-cannot
  call: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  fn: updateAuthority(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
- id: signer-code
  code: '0x1be50370f3103146457478604fd47dea9c4baf51'
  is: empty
  says: the authority key's account has no code at the block
  for:
  - notes
- id: agent-gate
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160070160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: function 0xc91e673d admits only the caller stored in field 7 of the campaign
  for:
  - what
- id: agent-buy
  bytecode: '0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea'
  has: 8473ffffffffffffffffffffffffffffffffffffffff1663bd121b0585858460016040
  says: a second call to the NFT's buy(address,uint256,uint256,bool), in function 0xc91e673d, with no signature
    check before it
  for:
  - what
- id: agent-call
  call: '0x38d75c83cf7fe4287db8a10ba9e272f3020ab093'
  data: '0xc91e673d000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Not authorized
  says: the signature-free mint function exists at the proxy and refuses a caller the campaign does not name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-38d75c83, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and title: a second path, 0xc91e673d, mints with no signature for each campaign''s designated
    caller, so not every purchase is refused and the sale does not stop; the card should say only the public signed
    purchase is refused and name that path (the card was edited after this answer)'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT sale proxy (implementation 0x11f3d18c): the public purchase needs an ECDSA signature
    matching the stored authority key, which the live owner replaces with updateAuthority. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode. Refuter''s objection resolved: function 0xc91e673d lets the caller
    a campaign names mint through buy() without a signature, so the card now says only the public signed purchase
    stops, backed by the refuter''s agent-gate, agent-buy and agent-call checks.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchase path compares ECDSA-recovered signer with slot 0x9b authority (compare, invalid, no1271 checks); owner-only updateAuthority writes it (setter, owner-can, others-cannot)."
  claims: "a25be1866e33b2a0532e8fbe1b4b76d24c65d7c5e8f4c33c2c24f126d46dad63"
related: []
---

## What happens

This NFT sale's public purchase needs a signature that recovers, with ECDSA, to the stored authority key. If that key's account takes real code, that purchase is refused until the owner sets a new key; the caller a campaign names still mints without a signature. The sale is not paused.

## Evidence

- The [contract's code](https://etherscan.io/address/0x11f3d18ccc6b62ff0dcd221e9fcee17180beb7ea#code) compares the recovered signer with the stored authority and reverts with "Invalid signature" otherwise.
- The [proxy](https://etherscan.io/address/0x38d75c83cf7fe4287db8a10ba9e272f3020ab093#readProxyContract) names 0x1be50370f3103146457478604fd47dea9c4baf51 as its authority; only its owner can change it.

## Reviewer notes

### Mechanism

Unverified implementation 0x11f3d18c behind an EIP-1967 proxy. The payable function 0x69b461b5(address,uint256,uint256,bytes,uint256,uint256,address) checks the sale's flag and limits and an optional discount, then (offset 0x1513) loads the address in slot 0x9b, hashes the signature argument's message, recovers it with OpenZeppelin ECDSA (offset 0x3190, ecrecover with all gas at 0x3acb) and reverts with "Invalid signature" unless the two match; both branches of the discount test reach this check. waxAuthority() reads slot 0x9b. updateAuthority(address) (0x3c716e08) runs the Ownable check (owner at slot 0x65 via 0x22c9), refuses the zero address and writes slot 0x9b (offset 0x8ee). initialize also writes it once. A second function, 0xc91e673d (0x2a9a), mints through the same NFT buy() call with no recovery, for the caller stored in field 7 of the campaign only ('Not authorized' otherwise).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and the only recovery site is ecrecover.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS (offset 0x3aca), so nothing breaks with nobody migrating.
- Ruled out: an unset or contract key: slot 0x9b holds 0x1be50370…af51, an account with no code and nonce 0 (a signing key that never sent a transaction, presumed live).
- Ruled out: a dead owner: the owner 0x4baaf565…98d1 has no code and nonce 248, and an eth_call of updateAuthority from it succeeds.
- Ruled out: a stop of all sales: the campaign-caller path 0xc91e673d needs no signature and keeps working; only the public signed purchase is refused.

### Questions

- Is any sale campaign live at block 26,438,999? Campaigns are kept in a mapping keyed by token address that only event logs list; the card does not say whether purchases are possible today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
