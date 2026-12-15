---
id: contract-ed16b232-signed-shortcut-lost
format: 2
title: Signed swap orders stop working for makers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; that maker can still swap by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  code: bytecode
  code_url: https://etherscan.io/address/0xed16b232e33297943cf92d748dbe41bbcf45e667#code
  proxy_of: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers to let signed orders fill or cancel them before moving to real code, and to swap with instantSwap
  after.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: fill-sel
  selector: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  fn: fillOrder((address,address,uint256,uint256,address,uint256,address,uint256,uint256),bytes,address,address,bytes,uint256,uint256)
  says: the code has fillOrder
  for:
  - evidence-1
- id: fill-keeper
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b6001545f906001600160a01b0316331461160d57
  says: fillOrder first requires the caller to be the keeper in storage slot 1
  for:
  - what
- id: fill-gate
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  data: '0xf8bfd8e1000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf512b278'
  says: fillOrder from an account that is not the keeper is refused before any signature is read
  for:
  - notes
- id: fill-keeper-call
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  data: '0xf8bfd8e1000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  reverts_with: '0x5cd5d233'
  says: the same call from the keeper passes the keeper gate and stops at the signature check (an empty signature)
  for:
  - notes
- id: keeper
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  fn: keeper()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the keeper at the block is 0x4141…7061
  for:
  - what
- id: fill-recover
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b905061171260208c018c612858565b6001600160a01b0316611726828c8c6119ef565b6001600160a01b03161461174d57
  says: fillOrder hashes the order, recovers its signature (routine 0x19ef) and reverts unless the result equals
    the order's first field, the maker
  for:
  - evidence-1
  - justification
  - what
- id: fill-nonce
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b60025f61167060208d018d612858565b6001600160a01b0316815260208082019290925260409081015f90812060e08e0135825290925290205460ff16156116ba57
  says: fillOrder refuses an order whose nonce is marked used for the maker in the slot 2 mapping
  for:
  - notes
- id: fill-pull
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 6117d58b60200160208101906117bd9190612858565b6117ca60208e018e612858565b308e60400135611bf656
  says: after the signature check fillOrder pulls the order's amount of its token from the maker into the contract
    (transferFrom routine 0x1bf6)
  for:
  - evidence-1
- id: no1271
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through final ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 6320c13b0b
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - what
- id: instant-sel
  selector: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  fn: instantSwap((address,address,uint256,address,uint256,uint256,address,address,address,bytes32,uint256,uint256),bytes,bytes)
  says: the code has instantSwap
  for:
  - evidence-2
- id: instant-caller
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b610ff06020870187612858565b6001600160a01b0316336001600160a01b03161461102157
  says: instantSwap requires the caller to be the user named first in the voucher
  for:
  - action
  - evidence-2
  - justification
  - what
- id: instant-keeper
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b6001546001600160a01b03166111188288886119ef565b6001600160a01b03161461113f57
  says: instantSwap requires the voucher's signature to recover to the keeper in slot 1
  for:
  - what
- id: instant-pull
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b61117b60208a018a612858565b308a60400135611bf656
  says: instantSwap pulls the voucher's amount of its token from that user into the contract, the same transferFrom
    routine as fillOrder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel-sel
  selector: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  fn: cancelNonce(uint256)
  says: the code has cancelNonce
  for:
  - evidence-2
- id: cancel-store
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b335f818152600260209081526040808320858452825291829020805460ff19166001179055
  says: cancelNonce marks the given nonce used for the caller in the slot 2 mapping that fillOrder reads
  for:
  - action
  - evidence-2
- id: cancel-call
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  data: '0xcfdd7aea0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: any account can call cancelNonce for itself at the block, with no signature
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed16b232, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (fillOrder path) of the proxy whose rotate-signer card is filed. fillOrder, keeper-only,
    pulls a maker''s tokens only after ECDSA recovers that maker; no ERC-1271 path. A maker moving to code keeps
    the direct instantSwap path (with a keeper voucher) and can cancel with cancelNonce without a signature, so
    PQ-19 INFORMATIONAL. Unverified code: the card rests on the disassembly and stays a candidate. Refuter agrees;
    no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "f8e408a328e13ffc73c344f3ec8d445de7ac6eb7468e89ea15527ecb2de55e39"
related: []
---

## What happens

The keeper fills a swap order only if its ECDSA signature recovers to the maker named in it. A maker whose account moves to real code loses signed orders; an EIP-7702 delegation keeps working. The maker can still swap by calling instantSwap with a keeper's voucher.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8386b18726274330c2ee304b0198a2a4bfb69f90#code) takes a maker's tokens in fillOrder only after the order's signature recovers to that maker.
- The [same code](https://etherscan.io/address/0x8386b18726274330c2ee304b0198a2a4bfb69f90#code) lets a user swap by calling instantSwap directly, and cancelNonce cancels an order with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy for unverified code, read from its disassembly. fillOrder takes an order (maker, token, amount, chain id, recipient, minimum out, a third address, nonce, deadline), the maker's signature and swap data. It requires the caller to be the keeper in slot 1, checks the deadline and that the maker's nonce is unused in the slot 2 mapping, hashes the order, recovers the signature in routine 0x19ef (65 bytes, v 27 or 28, ecrecover precompile with all remaining gas) and reverts unless the result is the order's maker. It then marks the nonce used and pulls the amount of the token from the maker with transferFrom. The maker's tokens stay in its own wallet until a fill. instantSwap requires the caller to be the voucher's user and the voucher to be signed by the keeper, and pulls the user's tokens through the same transferFrom routine, so a maker whose account has real code still swaps by calling it with a keeper voucher. cancelNonce lets any account mark its own nonce used, which fillOrder then refuses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: neither 0x1626ba7e nor 0x20c13b0b is pushed in the code.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas.
- Ruled out: a signature another party relies on: the keeper fills an order in the same call that checks it, and the maker can already void an open order with cancelNonce without migrating.
- Ruled out: entry only by own signature: instantSwap lets the same user swap by a direct call, with a keeper voucher.
- Ruled out: the keeper's own key (instantSwap and instantSwapCrossChain vouchers, replaceable with setKeeper) is a separate card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
