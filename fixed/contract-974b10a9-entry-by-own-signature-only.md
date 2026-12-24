---
id: contract-974b10a9-entry-by-own-signature-only
format: 2
title: Sellers whose account takes real code can no longer list on this NFT market
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the item, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/7e51e2799aac2d957edcd423fbce3e643cf08f38b5e6bf7a869c061742d72992.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
value:
  usd: 10
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell sellers to list from an account without real code, or deploy a market where a seller can list by a direct call.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real listing's signature passes one block before the sale and fails with one digit changed; the market is online, no direct listing exists, and the owner can take the ETH."
  claims: "ae038eee40630a4ecfd05dc404183a735c9a56c1f48344497205596145f65759"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the item when the seller's signature fails, so it calls the seller's wallet first."
- who: "skylenet:T-01a2a6e3-b5bb-74c1-a7b3-179be2882520, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A buyer's signed purchase passes and a changed signature is refused; the buyer sends and loses the item, so it calls the seller's wallet first; the market is online with no direct listing."
  claims: "dd29869e7595dfcfc0db94cc1087a7b6e44bd06232f5852b5e7fc51aea95ba5d"
related: []
checks:
- id: sold
  tx: '0x1fc45e2b10f50a49b2115282730aeb6b1d764c20c54097ae1e5978c56106271f'
  to: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  ok: true
  says: a buyer bought an NFT with the seller's signed listing
  for:
  - what
  - evidence-1
  - notes
- id: other-key
  call: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  data: '0x87acbd470000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041f6cc9b8acbb212804ecff1c3390870f5d68688e366211862c82599856c4ac4853af7bb4e1c98005c2cd1b358ff3af4d4f85d0a35a7def75cfd701eae1e46929b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid Signature
  from: '0x1111111111111111111111111111111111111122'
  says: a listing that another key than its seller signed is refused
  for:
  - what
  - evidence-2
  - justification
  - notes
  - evidence-3
- id: online
  storage: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the market is switched on
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  has: 1626ba7e
  absent: true
  says: the code never asks the seller for an ERC-1271 answer
  for:
  - justification
  - notes
- id: fees
  call: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  fn: owner()(address)
  is: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  says: the market's owner
  for:
  - whose
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: real
  call: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  data: '0x87acbd470000000000000000000000002e407a65dc925cb9884cff588e0ef1814e221466000000000000000000000000000000000000000000000000006d6c6fd31500000000000000000000000000000000000000000000000000000000000066b13c9d2e407a65dc925cb9884cff588e0ef1814e2214667739690213825072593634800000000000000000000000008c5acf6dbd24c66e6fd44d4a4c3d7a2d955aaad200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d1fb2579b9504b143477d7f7134b3b4fea9bb1accd4af8c427939a65072626ca59afb88daf42bc32c1fc2767039a99c3ea629b4d861531a0486e64a8eeef874d1b00000000000000000000000000000000000000000000000000000000000000'
  at: 17859550
  from: '0x83404d164057cc82f125eac5631eab9a657dabf3'
  reverts_with: Transaction value Insufficient
  says: the real listing's signature passes the signature check in the block before the sale and stops at the payment check
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  data: '0x87acbd470000000000000000000000002e407a65dc925cb9884cff588e0ef1814e221466000000000000000000000000000000000000000000000000006d6c6fd31500000000000000000000000000000000000000000000000000000000000066b13c9d2e407a65dc925cb9884cff588e0ef1814e2214667739690213825072593634800000000000000000000000008c5acf6dbd24c66e6fd44d4a4c3d7a2d955aaad200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d1fb2579b9504b143477d7f7104b3b4fea9bb1accd4af8c427939a65072626ca59afb88daf42bc32c1fc2767039a99c3ea629b4d861531a0486e64a8eeef874d1b00000000000000000000000000000000000000000000000000000000000000'
  at: 17859550
  from: '0x83404d164057cc82f125eac5631eab9a657dabf3'
  reverts_with: Invalid Signature
  says: the same listing with one digit of the seller's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  data: '0x4e70a6040000000000000000000000000000000000000000000000000000000000000000'
  from: '0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab'
  is: 0x
  says: the owner takes the ETH out by a direct call
  for:
  - whose
  - action
  - notes
- id: take-other
  call: '0x974b10a997de02e2c14c439f95eeaa58090a0ca1'
  data: '0x4e70a6040000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - whose
  - notes
---

## What happens

On this NFT market a seller signs a listing and the buyer sends it. The buyer loses the item if the seller's signature fails, so it can call the seller's wallet first, which vouches. The market has no other way to offer an NFT. The path is open.

## Evidence

- [A buyer](https://etherscan.io/tx/0x1fc45e2b10f50a49b2115282730aeb6b1d764c20c54097ae1e5978c56106271f) bought an NFT with the seller's signed listing.
- The [market](https://etherscan.io/address/0x974b10a997de02e2c14c439f95eeaa58090a0ca1#code) refuses a listing whose signature does not recover to its seller, with "Invalid Signature"; run as a call at the block.
- The [decompiled code](code/7e51e2799aac2d957edcd423fbce3e643cf08f38b5e6bf7a869c061742d72992.sol) has no function that records a listing.

## Reviewer notes

### Mechanism

0x87acbd47 (payable: seller, price, expiry, token, NFT contract, signature) rebuilds the EIP-712 hash of the seller's Listing, recovers its signer with ecrecover and compares it with the seller, checks that the seller still owns the token and has approved the market, then moves the NFT to the caller and the payment, less fee and royalty, to the seller. 0x3c71ff51 does the same for a buyer named in the call. It never checks the caller, but the sender pays. The owner sets the fee, the switch and helper contracts and takes the fees. The buyer sends the call and loses the item when the seller's signature fails, so it can call the seller's wallet first, whose code vouches.

### Checks

- eth_getCode at block 26,660,000: 7,423 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x02a522d98ec2d2c3bbe91acc29ee7fd32ab880ab
- Sourcify and Routescan for 0x974b10a997de02e2c14c439f95eeaa58090a0ca1: not verified
- value at block 26,660,000: 0.01 ETH + 0 priced tokens = $10
- The sale, run one block before it was mined, passes from the buyer and from another sender that pays the price.
- The ecrecover caller census counts 5,160 recoveries by this contract, the last in block 18,611,676.
- The ETH held is the owner's: the owner can take it out by a direct call (check take); the owner alone can (check take-other).
- The real listing's signature passes the signature check one block before the sale and stops at the payment check (check real); with one digit changed it is refused with Invalid Signature (check changed).
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed as #4702's contract-b4601ad7: the seller signs, the buyer sends.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
