---
id: contract-89d6d499-rotate-signer-before-migrating
format: 2
title: NFT factory's fee signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed creations work until the signer key's account takes real code; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7c7b36fa22923fe61c48a4aea96e18fd246c6d7'
value:
  usd: 147
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner from the owner account before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  has: 60019360a0808401949293601f19830193908390039091019190865af1
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  has: 600254600160a060020a0382811691161495
  says: the recovered address is compared with the address stored in slot 2, the signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
- id: signer
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: signer()(address)
  is: '0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  says: the stored signer key at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: online
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: isOnline()(bool)
  is: true
  says: the factory is online at the block
  for:
  - what
- id: version
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: version()(string)
  is: Mintable v0.5
  says: the contract reports its version string
  for:
  - what
- id: badsig
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  data: '0x90a3499200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd136f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000143000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  reverts_with: Invalid Signature
  says: a signed creation with a signature not from the signer reaches the signature check and is refused
  for:
  - what
- id: owner
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: owner()(address)
  is: '0xf7c7b36fa22923fe61c48a4aea96e18fd246c6d7'
  says: the owner at the block, an account that has sent transactions
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xf7c7b36fa22923fe61c48a4aea96e18fd246c6d7'
  min: 1022
  says: the owner has sent 1,022 transactions
  for:
  - notes
- id: setsigner-owner
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: setSigner(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xf7c7b36fa22923fe61c48a4aea96e18fd246c6d7'
  is: true
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: setsigner-other
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: setSigner(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only owner priviledged
  says: nobody else can replace the signer
  for:
  - action
  - justification
- id: withdraw-owner
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: withdrawal()(bool)
  from: '0xf7c7b36fa22923fe61c48a4aea96e18fd246c6d7'
  is: true
  says: the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: withdraw-other
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  fn: withdrawal()(bool)
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: nobody else can withdraw it
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  is: 81294929268892026
  says: the contract holds about 0.081 ETH at the block
  for:
  - whose
- id: tx
  tx: '0x3072104ed97b991c1829ed2790721149149115f28cc8b8153c9d43435e1be83f'
  to: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  ok: true
  says: a signed creation call to this contract succeeded
  for:
  - evidence-2
- id: direct-create
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  data: '0x655a49bb000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000141000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014300000000000000000000000000000000000000000000000000000000000000'
  from: '0x398a20f8a91a7406343e75f4ac1eaad6902d3862'
  is: '0x000000000000000000000000b4b8f0a3bc77120d195e77d9c8547a6952bc976e'
  says: an unsigned creation from a holder of the donation NFT, with no fee, succeeds and returns the new collection
  for:
  - what
- id: direct-nofee
  call: '0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1'
  data: '0x655a49bb000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000141000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014300000000000000000000000000000000000000000000000000000000000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  reverts_with: Requires fees or Permission to create
  says: without the fee the unsigned creation is refused
  for:
  - what
- id: donation-holder
  call: '0x14b76477739b4eeeab7af197f638d882373b8329'
  fn: ownerOf(uint256)(address)
  args:
  - '0'
  is: '0x398a20F8A91A7406343e75F4Ac1Eaad6902D3862'
  says: this account holds donation NFT 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89d6d499, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2: the factory also creates collections without a signature (0x655a49bb), free for
    holders of the donation NFT and otherwise for the stored 0.5 ETH fee. The card should say that only creations
    at a fee set in a signature fail when the signer migrates, and that the unsigned creation keeps working. (the
    card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mintable v0.5 NFT factory (unverified, bytecode): creation at a fee set in a signature needs one
    stored signer key; open (online, key set, dummy signature reaches ''Invalid Signature''); the live owner can
    replace it with setSigner. Refuter objected that the card omitted unsigned creation (0x655a49bb, for the stored
    0.5 ETH fee or free for a donation NFT holder): corrected by the reader to say it keeps working, with call checks
    added. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mintable v0.5 NFT factory (unverified, bytecode): creation at a fee set in a signature needs one stored signer key; open (online, key set, dummy signature reaches 'Invalid Signature'); the live own..."
  claims: "ffed12a6530b2058fbf45910657b8404e64e55244ef3caadc2d3580703816331"
related: []
---

## What happens

This NFT collection factory creates collections at a fee set in a signature from one stored signer key. That path is open. If the key's account takes real code, signed creations fail; EIP-7702 delegation works. Unsigned creation, for the stored fee or by a donation NFT holder, keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x89d6d4997ff83a8313739c9afeaf5a70f4acb1b1#code) recovers the signer with ECDSA and compares it only with the stored signer key; the owner can replace it.
- A [signed creation](https://etherscan.io/tx/0x3072104ed97b991c1829ed2790721149149115f28cc8b8153c9d43435e1be83f) succeeded through this contract.

## Reviewer notes

### Mechanism

Read from the disassembly and a decompiler's reading of the unverified code. Function 0x90a34992(bytes,bytes,bytes,uint256,uint256 fee,uint256 expiry,bool,bytes signature) is payable: it requires msg.value at least the signed fee, then a check routine hashes the caller and the parameters, calls the ecrecover precompile with all remaining gas (code offset 0x1a36-0x1a52) and compares the result with storage slot 2, the signer (offset 0x165b); a mismatch reverts with Invalid Signature. On success it deploys a new collection and registers it in the storage contract. setSigner(address) writes slot 2 and is owner-only (Only owner priviledged); the owner is in slot 1 with the online flag; changeOwner moves ownership. A second payable function 0x655a49bb creates a collection without a signature against the stored mint fee (0.5 ETH at the block) or a donation token; an eth_call with 0.5 ETH and count 5 returned a new address, but check calls cannot carry value, so the card does not state it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code, and the result is compared only with slot 2.
- Ruled out: A fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: The path closed for good: isOnline is true, the signer is set to an account without code, and a call with a dummy signature reaches the signature check; the owner can toggle the online flag with toggleOnlineStatus, and can kill the contract.
- Ruled out: A signature another party already acted on: the signature is checked in the same call that uses it, so this is not a rechecked voucher.
- Ruled out: Copies and dependents: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
