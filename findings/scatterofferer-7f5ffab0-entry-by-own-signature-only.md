---
id: scatterofferer-7f5ffab0-entry-by-own-signature-only
format: 2
title: ScatterOfferer refuses orders from accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: A seller or buyer whose account takes real code can no longer place an order here; nothing it holds
  is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  name: ScatterOfferer
  code: verified
  code_url: https://etherscan.io/address/0x7f5ffab083856c7d3b2f560607272c7a53921bbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers and buyers to get pending orders filled before moving an account to real code, or keep an EOA
  or an EIP-7702 delegation.
evidence_level: source
checks:
- id: generate
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 261
  - 271
  has: function generateOrder(
  says: 'generateOrder is the fill path: it decodes the signed order and moves the assets'
  for:
  - what
- id: only-seaport
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 910
  - 912
  has: if (msg.sender != SEAPORT) revert OnlySeaport();
  says: only Seaport can call the fill; the signer cannot place an order by calling the contract itself
  for:
  - notes
- id: recover
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  line: 788
  has: fillData.signer = ECDSA.recover(fillData.submissionHash, input.submissionSig);
  says: the order's signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: counter
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  line: 792
  has: if (submission.nonce != counter[fillData.signer]) revert NonceMismatch();
  says: the order's nonce must be the recovered signer's own counter
  for:
  - evidence-1
  - what
- id: pull-nft
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 594
  - 606
  has: 'from: context.fillData.signer,'
  says: a listing's NFTs are transferred from the recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: pull-erc20
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 625
  - 633
  has: context.fillData.signer,
  says: a bid's currency is transferred from the recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: paid
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  line: 528
  has: 'recipient: payable(context.fillData.signer)'
  says: the sale price is paid to the recovered signer
  for:
  - notes
- id: no-1271
  selector: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - evidence-1
  - what
- id: ecdsa-revert
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts when ecrecover returns no address
  for:
  - action
  - justification
  - what
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - action
  - what
- id: paused
  call: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block, so orders can still be filled
  for:
  - what
- id: owner
  call: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  fn: owner()(address)
  is: '0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98'
  says: the owner at the block is 0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98
  for:
  - notes
- id: pause-setter
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  line: 355
  has: function pause() external onlyOwner
  says: only the owner can pause, which stops new fills
  for:
  - notes
- id: fulfiller
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 385
  - 392
  has: if (!trustedRouters[requester]) return requester;
  says: the fulfiller is taken from Seaport's caller, never from a signature
  for:
  - justification
  - what
- id: cancel
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 246
  - 251
  has: cancelledListings[msg.sender][items[i].submissionHash][items[i].itemIndex] = true;
  says: a signer cancels its own signed listing by a direct call
  for:
  - notes
- id: counter-bump
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  lines:
  - 253
  - 256
  has: counter[msg.sender] += 1;
  says: a signer voids its own signed order by bumping its counter
  for:
  - notes
- id: fee-authorizer
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  line: 415
  has: if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();
  says: the fee authorization is a separate stored key, not the order signer
  for:
  - notes
- id: fee-setter
  source: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  file: src/ScatterOfferer.sol
  line: 363
  has: function setFeeAuthorizer
  says: the owner can replace the fee authorizer
  for:
  - notes
- id: seaport-code
  code: '0x0000000000000068f116a894984e2db1123eb395'
  is: contract
  says: Seaport, the only caller of the fill, has code at the block
  for:
  - notes
- id: registry-code
  code: '0x6e7366b37286e0b047a7e785e1b4f5cf9a153a2f'
  is: contract
  says: the collection registry read on every fill has code at the block
  for:
  - notes
- id: conduit-code
  code: '0xe55006c2edddcb81dfc5863746abdd534836c846'
  is: contract
  says: the conduit that moves the assets has code at the block
  for:
  - notes
- id: router-offerer
  call: '0x9eefc0099206ae8d82098fcfda41bbb214e8e6ab'
  fn: SCATTER_OFFERER()(address)
  is: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  says: the router's own offerer is this address
  for:
  - notes
- id: trusted-router
  call: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  fn: trustedRouters(address)(bool)
  args:
  - '0x9eefc0099206ae8d82098fcfda41bbb214e8e6ab'
  is: true
  says: the owner has that router trusted at the block
  for:
  - notes
- id: sell-into-bids
  source: '0x9eefc0099206ae8d82098fcfda41bbb214e8e6ab'
  file: src/ScatterBidRouter.sol
  line: 462
  has: function sellIntoBids(
  says: a seller sells into a bid by calling the router directly, with no signature of its own
  for:
  - justification
  - what
- id: router-pull
  source: '0x9eefc0099206ae8d82098fcfda41bbb214e8e6ab'
  file: src/ScatterBidRouter.sol
  lines:
  - 730
  - 739
  has: bid.collection, msg.sender, address(this), bid.tokenId, bid.quantity
  says: the router takes the NFT from the account that calls it
  for:
  - what
- id: sale-log
  logs: '0x7f5ffab083856c7d3b2f560607272c7a53921bbb'
  topic: '0xccba64dfc2266e00ffaa99cc23c4a370f8d2959f25328f9a18272012746b6553'
  from: 26438580
  to: 26438580
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000069a36df165662d021343a64ccda7220c9dfdd93'
  says: the offerer emitted one sale at block 26,438,580, and it was a bid for collection 0x069a36df165662d021343a64ccda7220c9dfdd93
  for:
  - evidence-3
- id: sale-tx
  tx: '0x208bcfa1ec52da4d59c7f3e3fbdb6074e1a52ac7c429d09d772c368c94667fb1'
  to: '0x9eefc0099206ae8d82098fcfda41bbb214e8e6ab'
  ok: true
  says: the transaction at that block was sent to the router and succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7f5ffab0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ScatterOfferer at 0x7f5ffab0 (verified, 16,637 bytes; the build the ScatterBidRouter trusts, trustedRouters
    true, and it emitted a ScatterSale in the window): generateOrder is Seaport-only and recovers the submission
    signer with ECDSA, then requires that signer''s counter to match the nonce and pulls and pays that account''s
    listing or bid, so an account places its own order only with its own signature and has no direct-call equivalent;
    the contract holds nothing of the signer''s between steps and the signer can cancel or bump its counter without
    migrating, so it is PQ-21, not PQ-16 or PQ-15. Kept INFORMATIONAL, impact liveness, whose empty at $0. Open
    questions: which other routers the owner trusts, and how many orders were filled here and for which signers;
    the card stays a candidate. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the source lines for _computeFillData's ECDSA recovery, the counter match, the listing and bid pulls and the payout, the Seaport-only gate, the cancel and counter functions, both ERC-1271 selectors absent, the owner, paused and trustedRouters reads, the router's SCATTER_OFFERER, and the ScatterSale log. PQ-21 INFORMATIONAL follows: the account enters only with its own signature and the contract holds nothing of its own between steps."
  claims: "d19e8c5da4cace4ce8ef6c738f062233a0357828b73020ff59ddb7d7ede97364"
related: []
---

## What happens

An order is a signed listing or bid. The contract recovers the signer with ECDSA and moves that account's NFTs or currency, so an account with real code cannot place an order; an EIP-7702 delegation can. Such an account can still trade by filling the other side; the contract is not paused.

## Evidence

- The [verified source](https://etherscan.io/address/0x7f5ffab083856c7d3b2f560607272c7a53921bbb#code) recovers the signer with ECDSA and needs that signer's own counter; it never asks the account.
- A listing's NFTs, or a bid's currency, are [pulled from that account](https://etherscan.io/address/0x7f5ffab083856c7d3b2f560607272c7a53921bbb#code) for the fill, so its own signature places the order.
- The offerer is in use: it filled a bid at [block 26,438,580](https://etherscan.io/tx/0x208bcfa1ec52da4d59c7f3e3fbdb6074e1a52ac7c429d09d772c368c94667fb1).

## Reviewer notes

### Mechanism

generateOrder (src/ScatterOfferer.sol, 261-299) is the fill path, and _onlySeaport (910-912) lets only Seaport call it; whenNotPaused (270) needs the contract unpaused, which it is at the block. _computeFillData (751-819) hashes the submission, recovers fillData.signer with ECDSA.recover (788) and requires submission.nonce == counter[fillData.signer] (792). That signer is whom the fill acts for: a listing's NFTs are moved from it (594-606) and it is paid (528); a bid's currency is pulled from it (625-633). Neither isValidSignature selector is in the code, and recover reverts with ECDSAInvalidSignature when ecrecover returns nothing (ECDSA.sol 173), so an account with real code cannot place an order. The fulfiller comes from Seaport's caller (385-392), so filling needs no signature of the filler, and the router's sellIntoBids takes the NFT from its own caller (ScatterBidRouter.sol 462, 730-739).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct call that places an order: generateOrder is the fill path and only Seaport may call it (910-912); cancelListings and incrementCounter write only the caller's own entries (246-256).
- Ruled out: An ERC-1271 path for the order signer: neither isValidSignature selector is in the runtime code, and 788 recovers with ECDSA only.
- Ruled out: A signature another party already relies on: a signer cancels or voids its own listing or bid before a fill (cancelListings 246-251, incrementCounter 253-256), so migrating adds nothing.
- Ruled out: A lock on what the account holds: its NFTs and currency stay in its own account until a fill, and this contract moves them only at fill time (594-606, 625-633).
- Ruled out: The stored fee authorizer (415, replaceable at 363) is a separate key that a user does not sign with for its own order: a different issue, not this row.
- Ruled out: Dormant or closed: paused() is false at the block, Seaport, the collection registry and the conduit have code, and the offerer filled a bid at block 26,438,580.
- Ruled out: A retired copy: one address runs this code, the router holds it as its own offerer and trusts it, and it filled a bid 419 blocks before the block.
- Ruled out: The other ScatterOfferer card, 0cb5ceb2, is the same source at a different address; this address's own state and use are read here.
- Ruled out: No replay is cited: the dossier holds none for this address.

### Questions

- Which other routers the owner trusts is not read: trustedRouters is a mapping with no list, and only its TrustedRouterUpdated events show it.
- How many orders have been filled here since deployment, and for which signers, is not read: orders live off chain, and the node refuses log ranges wider than 2,000 blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
