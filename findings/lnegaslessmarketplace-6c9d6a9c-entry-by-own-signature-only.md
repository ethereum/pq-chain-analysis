---
id: lnegaslessmarketplace-6c9d6a9c-entry-by-own-signature-only
format: 2
title: Sellers whose accounts move to real code can no longer list NFTs here
status: confirmed
severity: INFORMATIONAL
justification: Only a seller that moves its account to real code loses listing; its NFTs stay in its wallet and
  it can still cancel.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  name: LneGaslessMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x6c9d6a9c8f585ee641b29386717e696aab0edfad#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf28e556bcb591cf1e63e70fc56885e029e645da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Warn sellers that an account moved to real code cannot list here; only a new deployment that asks ERC-1271
  can let them.
evidence_level: executed
checks:
- id: ecdsa
  source: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  file: LneGaslessMarketplace.sol
  line: 4465
  has: address recovered = ECDSA.recover(listingHash, signature);
  says: fulfillListing recovers the signer of the listing with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  file: LneGaslessMarketplace.sol
  line: 4466
  has: if (recovered != order.seller) revert InvalidSignature();
  says: the sale reverts unless the recovered address is the seller named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  file: LneGaslessMarketplace.sol
  lines:
  - 193
  - 195
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an InvalidSignature error, which recover turns into a revert
  for:
  - notes
- id: transfer
  source: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  file: LneGaslessMarketplace.sol
  line: 4477
  has: IERC721(order.nft).safeTransferFrom(order.seller, msg.sender, order.tokenId);
  says: the NFT moves straight from the seller's wallet to the buyer; the contract does not hold it
  for:
  - justification
  - what
- id: cancel
  source: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  file: LneGaslessMarketplace.sol
  lines:
  - 4507
  - 4508
  has: if (msg.sender != order.seller) revert NotSeller();
  says: cancelListing is a direct call by the seller, with no signature
  for:
  - justification
- id: no1271
  bytecode: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so a seller with code is never asked
  for:
  - action
  - evidence-1
  - what
- id: no-proxy
  storage: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
- id: no-upgrade
  selector: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: owner
  call: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  fn: owner()(address)
  is: '0xcf28e556bcb591cf1e63e70fc56885e029e645da'
  says: the owner, who can only set the fee or transfer ownership
  for:
  - notes
- id: owner-live
  code: '0xcf28e556bcb591cf1e63e70fc56885e029e645da'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not a dead address
  for:
  - notes
- id: sale
  tx: '0x90b0a0ee0f12c9a3e53d28921ab1fcd5b3a25c23527560f2a2c82cda90593a14'
  to: '0x6c9d6a9c8f585ee641b29386717e696aab0edfad'
  ok: true
  says: a buyer called fulfillListing on this contract directly and the sale succeeded
  for:
  - evidence-2
- id: replay-8151
  replay: '0x90b0a0ee0f12c9a3e53d28921ab1fcd5b3a25c23527560f2a2c82cda90593a14'
  run: eip8151
  ok: true
  says: the sale still succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: replay-code
  replay: '0x90b0a0ee0f12c9a3e53d28921ab1fcd5b3a25c23527560f2a2c82cda90593a14'
  run: eip8151_signer_code
  ok: false
  says: with real code at the seller, the same sale reverts
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x90b0a0ee0f12c9a3e53d28921ab1fcd5b3a25c23527560f2a2c82cda90593a14'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the seller, the sale succeeds
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c9d6a9c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: LN gasless marketplace fulfillListing needs the seller''s own ECDSA signature,
    no ERC-1271; cancel is direct; nothing locked; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sellers whose accounts move to real code can no longer list NFTs here: all 11 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "ffd29c61417d0c91452133c192bb35e43bacffa9b68e279d4adc00c89cfac6b0"
related: []
---

## What happens

This marketplace sells an NFT straight from the seller's wallet when a buyer pays and brings a listing the seller signed with ECDSA. A seller whose account moves to real code can no longer sign a listing it accepts; an EIP-7702 delegation keeps working.

## Evidence

- [fulfillListing](https://etherscan.io/address/0x6c9d6a9c8f585ee641b29386717e696aab0edfad#code) recovers the listing signature with ECDSA and reverts unless it gives the seller; no ERC-1271 path.
- [A real sale](https://etherscan.io/tx/0x90b0a0ee0f12c9a3e53d28921ab1fcd5b3a25c23527560f2a2c82cda90593a14) reverts when replayed with real code at its seller, and succeeds with a delegation there.

## Reviewer notes

### Mechanism

fulfillListing (lines 4449-4501) checks the order fields and its time window, rejects an invalidated listing hash, then recovers the EIP-712 listing hash with OpenZeppelin ECDSA.recover (line 4465) and reverts with InvalidSignature unless the recovered address equals order.seller (line 4466). ECDSA.tryRecover returns InvalidSignature when ecrecover gives zero (lines 193-195), so under EIP-8151 a seller with real code makes recover revert. The NFT moves from the seller's wallet to the buyer with safeTransferFrom (line 4477); the contract never takes custody. No other function sells or lists: the only other user function is cancelListing (lines 4507-4513), a direct call by the seller that burns a listing hash. Guards read: there is no pause flag, cap or global window; every guard is per order (startTime, endTime, invalidated, NFT ownership and approval). The owner can only change the fee (setFee, max 10%, feeBps 0 at the block) or ownership; nothing can close or reopen the sale path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for a seller to list or sell without a signature: none; cancelListing is the only other user function and only burns a hash (lines 4507-4513).
- Ruled out: an ERC-1271 path for sellers with code: the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a failure with nobody migrating: the same sale replayed under EIP-8151 alone succeeds.
- Ruled out: a signature another party already acted on: the buyer pays in the same call that checks the signature, so this is not a later re-check.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo; the owner, an account with an EIP-7702 delegation, can only set the fee or transfer ownership.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
