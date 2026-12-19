---
id: contract-f8c06228-rotate-signer-before-migrating
format: 2
title: NFT mint's owner must hand over ownership before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; transferOwnership installs a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  code: decompiled
  code_url: code/0xab12e32acc843903f520ec6cba7cbef3ba9fd514f118f0a05a57ecdccbeefc4a.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xba5edab69ffb71052bd34311ce41d145a5dff6bb'
value:
  usd: 87070
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call transferOwnership to a new ECDSA key before moving the owner account to real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  fn: owner()(address)
  is: '0xba5edab69ffb71052bd34311ce41d145a5dff6bb'
  says: the current owner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xba5edab69ffb71052bd34311ce41d145a5dff6bb'
  is: empty
  says: the owner is an ECDSA key today
  for:
  - what
- id: owner-live
  nonce: '0xba5edab69ffb71052bd34311ce41d145a5dff6bb'
  min: 78
  says: the owner key is live
  for:
  - notes
- id: owner-then
  call: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  fn: owner()(address)
  at: 14283241
  is: '0x50594f78e34528878543e59a83601847c81eda33'
  says: the address every 2022 mint recovered was the owner then
  for:
  - evidence-1
  - what
- id: tx-mint
  tx: '0xab12ed5e8c78e82566215f8c45fb17991a741d491e56574c5171dc3435bf8465'
  to: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  ok: true
  says: a signed mint succeeded
  for:
  - evidence-1
  - what
  - whose
- id: xfer-owner
  call: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  fn: transferOwnership(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0xba5edab69ffb71052bd34311ce41d145a5dff6bb'
  is: ''
  says: the owner can hand ownership to a new key
  for:
  - action
  - evidence-2
  - justification
- id: xfer-other
  call: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  fn: transferOwnership(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - evidence-2
  - justification
- id: mint-open
  call: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  data: '0x292500d9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  reverts_with: Insufficient amount
  says: a mint call passes the launch-time check and is refused only for its payment
  for:
  - what
- id: supply
  call: '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  fn: totalSupply()(uint256)
  is: '568'
  says: 568 tokens minted of 4,950
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf8c0622839ef0d2bbdc11954e6e129c668ec2288'
  is: '48250000000000000000'
  says: the contract holds 48.25 ETH of mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f8c06228, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified mint contract: signed mints recover the owner''s ECDSA key (the same slot as owner()
    and transferOwnership, read from the bytecode); the live owner can hand ownership to a new key. Moved to rotate-signer-before-migrating,
    PQ-17, INFORMATIONAL (candidate; whether anything pays out its 48.25 ETH stays a question). Refuter agreed with
    no objection.'
related: []
---

## What happens

This NFT sale mints only when the paying buyer brings an ECDSA signature from the contract's owner. The sale is still open at the block: 568 of 4,950 tokens are minted and the launch time has passed. If the owner's account takes real code, signed mints stop; an EIP-7702 delegation keeps working.

## Evidence

- In the [mint](https://etherscan.io/tx/0xab12ed5e8c78e82566215f8c45fb17991a741d491e56574c5171dc3435bf8465) the recovered signer, 0x50594f78, was the contract's owner at that block.
- The [contract](https://etherscan.io/address/0xf8c0622839ef0d2bbdc11954e6e129c668ec2288#code) lets its owner call transferOwnership; others are refused.

## Reviewer notes

### Mechanism

Unverified ERC721A sale. The mint function (0x292500d9, signature bytes and quantity) requires tx.origin == msg.sender, a launch time passed long ago, 0.25 ETH per token, one mint per address and a cap of 4,950; it then recovers the signature with OpenZeppelin ECDSA and, per the decompiler, compares the result with the owner slot, reverting with 'Invalid signature'. The 193 recoveries in 2022 all returned 0x50594f78..., which owner() returned at those blocks. Ownership has since moved to 0xba5edab6... (EOA, nonce 78). transferOwnership (Ownable) is open to the owner, so the signer can be replaced with a direct call. 48.25 ETH sits in the contract, which matches 193 paid mints at 0.25 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer fixed in code: the 2022 signer address is not a constant in the bytecode, and the signer follows the owner.
- Ruled out: an ERC-1271 path for an owner with code: the mint has none in the decompiled code.

### Questions

- Does any function pay out the contract's ETH to the owner? No withdraw selector was identified in the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
