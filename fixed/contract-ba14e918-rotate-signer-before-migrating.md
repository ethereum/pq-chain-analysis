---
id: contract-ba14e918-rotate-signer-before-migrating
format: 2
title: Sale contract's signed purchases stop if its sale signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the owner can upgrade the contract first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xba14e91804ae0407f8010ac9a58e3138340e2d7b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba14e91804ae0407f8010ac9a58e3138340e2d7b#code
  proxy_of: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x346a259d7232249861d2372c55a13aec438017bf"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate saleSigner with the owner-gated setSaleSigner setter before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e5849b17242850cec05b57665bfeb1c5a9f8d35c'
  says: the EIP-1967 slot names the logic 0xe5849b17
  for:
  - what
- id: signer
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  fn: saleSigner()(address)
  is: '0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  says: the contract stores one saleSigner, 0x90d4...7b0f
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  has: 631626ba7e
  absent: true
  says: the logic never pushes the plain ERC-1271 selector; it builds it by a shift (erc1271-build)
  for:
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1134
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: signer-slot
  storage: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  slot: '0x8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6814'
  is: '0x00000000000000000000000090d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  says: the namespaced slot the recovery path reads holds the saleSigner 0x90d4...7b0f
  for:
  - what
  - notes
- id: slot-constant
  bytecode: '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  has: 8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6814
  says: the logic embeds that namespaced slot's constant next to its ecrecover comparison
  for:
  - what
  - evidence-1
- id: setter-tx
  tx: '0xc5a98c98deade6f403853ee32c087990d8c9ab390d2e90d9dbf5aaf7a9dfbef3'
  to: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  ok: true
  says: the owner set the current saleSigner through setSaleSigner on 2026-12-06
  for:
  - action
- id: setter-gated
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  fn: setSaleSigner(address)()
  args:
  - '0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a non-owner's setSaleSigner reverts, so only the owner can rotate the signer
  for:
  - action
- id: upgrade-owner
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  - 0x
  from: '0x346a259d7232249861d2372c55a13aec438017bf'
  is: []
  says: the owner can upgrade the logic
  for:
  - justification
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: entry-5043
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "635043d3ea"
  says: "the logic's dispatcher routes 0x5043d3ea"
  for: [notes]
- id: helper-call
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "5b61289b935061432356"
  says: "the path of 0x5043d3ea jumps into the recovery helper at 0x4323 (at 0x2897), its only caller"
  for: [notes]
- id: signer-eq
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "5b7f8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6814546001600160a01b031614"
  says: "the helper compares the recovered address with the saleSigner slot"
  for: [what, evidence-1, notes]
- id: erc1271-build
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "630b135d3f60e11b"
  says: "the code builds the ERC-1271 selector 0x1626ba7e by a shift, so the plain selector is absent"
  for: [notes]
- id: helper-owner
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "5b919060018060a01b03600080516020614fbe8339815191525416803b"
  says: "the helper loads the address in the owner slot and tests its code size: that address alone gets the ERC-1271 call"
  for: [what, evidence-1, notes]
- id: owner-slot
  storage: "0xba14e91804ae0407f8010ac9a58e3138340e2d7b"
  slot: "0x8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6800"
  is: "0x000000000000000000000000346a259d7232249861d2372c55a13aec438017bf"
  says: "that slot holds the owner 0x346a...17bf, with the pause and lock bytes above it clear"
  for: [notes]
- id: entry-gated
  call: "0xba14e91804ae0407f8010ac9a58e3138340e2d7b"
  data: "0x5043d3ea00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x82b42900"
  says: "0x5043d3ea refuses a caller that is neither the owner nor authorized, before it reads the signature"
  for: [what, notes]
- id: signer-authorized
  storage: "0xba14e91804ae0407f8010ac9a58e3138340e2d7b"
  slot: "0xbe03713b1426dbb8ed9eac227d2150067813877010e2bccba76506d2fa6bf398"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the authorized-caller map (slot ...6802) holds 1 for the saleSigner's own address"
  for: [notes]
- id: not-paused
  call: "0xba14e91804ae0407f8010ac9a58e3138340e2d7b"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [notes]
- id: settlement-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/a37e3a89e086ed1f6e8113175e9b2183e1fc3282/sale-settlement/README.md
  says: "on a fork the sale key's signature settles a token transfer to the contract; another key's is refused"
  for: [what, notes]
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only the owner or an authorized caller sends the call, and the saleSigner's own account is authorized, so its wallet sends it and vouches first; the owner also replaces the key by a direct call, setSaleSigner."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The saleSigner counts by ecrecover alone; it can send the call itself and vouch, and the owner replaces it by a direct call. Path run live on a fork. Every check re-ran."
  claims: "1b7be9e2ec079ebc892cbde5afe0198de761d11390b2376eec1b670d4587e8ff"
related: []
---

## What happens

This contract sells tokens that arrive over LayerZero once its saleSigner key signs the sale, by ECDSA only. If that key's account takes real code, its signature stops counting. Its wallet may send the sale itself and vouch first, and the owner can name a new key by a direct call.

## Evidence

- The [logic](https://etherscan.io/address/0xe5849b17242850cec05b57665bfeb1c5a9f8d35c#code) compares an ecrecover result with the stored saleSigner 0x90d4...7b0f; it never asks that key for ERC-1271.
- The owner 0x346a...17bf can upgrade the [contract](https://etherscan.io/address/0xba14e91804ae0407f8010ac9a58e3138340e2d7b#code).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xe5849b17. Entry 0x5043d3ea (bytes, bytes, five uint256, bytes) is the only caller of the recovery helper at 0x4323 (jump at 0x2897). The entry reads slot ...6800 (the owner's address with a pause byte and a lock byte above it), reverts Unavailable while paused, and reverts Unauthorized (0x82b42900) unless the caller is the owner or is set in the map at slot ...6802. It then asks the fixed helper contract 0x2853d8dd to decode its first two arguments (0x54be1ad6), checks the decoded sale against stored sale data and a consumed-guid map, gets a digest from the helper (0x72746372), and calls 0x4323 with the digest and the last argument.

The helper at 0x4323 loads the owner from slot ...6800. For a 65-byte signature it runs ecrecover and accepts a result equal to the owner or to saleSigner (slot ...6814). Otherwise, only if the owner's account has code, it calls isValidSignature on the owner. So saleSigner counts by ECDSA alone; the ERC-1271 call is for the owner. setSaleSigner(address) (0x5931babf) is Ownable-gated; the owner ran it on 2026-12-06, and a non-owner's call reverts. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- EIP-1967 implementation slot at block 26,590,000: 0xe5849b17242850cec05b57665bfeb1c5a9f8d35c; admin slot empty; owner(): 0x346a259d7232249861d2372c55a13aec438017bf.
- Disassembly: the constant 0x8f5347fb...8f6814 appears once, inside the helper; the compare loads it, masks 20 bytes and EQs against the recovered address.
- Run on a fork at block 26,718,400 with a stand-in key in the saleSigner slot, called by the saleSigner, for a LayerZero transfer of the token 0x6434e57e, which has a stored sale. Another key is refused (Unauthorized). The right key reaches LayerZero, which refuses a transfer nobody sent; with the transfer marked as verified the call passes, sells the tokens on Uniswap v4 and pays the caller. No such transfer has been sent up to that block.
- At the block: paused() is false, the owner's slot has no lock set, and the saleSigner's own address is an authorized caller.
- setSaleSigner with the current key from the owner succeeds; from 0x0000...dead it reverts 0x82b42900.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (#558).
- 2026-12-10: read the recovery cluster; no past transaction reaches the ecrecover.
- 2026-12-11: second reading for #1640: the carrying entry is 0x5043d3ea. Its helper accepts the address an outside call names or saleSigner, and sends ERC-1271 only to the former. Stays a candidate.
- 2026-12-11: reading for #1733: the helper's first signer is the stored owner, not an address a call names. The entry takes only the owner or an authorized caller. Question narrowed.
- 2026-12-27: question answered: the path is live (run on a fork), and waits for a token transfer to the contract. Confirmed; the amended text covers it.
