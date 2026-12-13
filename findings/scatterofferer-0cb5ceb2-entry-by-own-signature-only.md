---
id: scatterofferer-0cb5ceb2-entry-by-own-signature-only
format: 2
title: ScatterOfferer refuses orders from accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A seller or buyer whose account takes real code can no longer place an order here; nothing it holds
  is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  name: ScatterOfferer
  code: verified
  code_url: https://etherscan.io/address/0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675#code
  copies: 2
  family: d3ab88a8c430dd441fdb40d5ee48783b
  upgradeable: 'no'
  admin: '0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell sellers and buyers to get any pending order filled before moving an account to real code, or to keep
  an EOA or an EIP-7702 delegation.
evidence_level: source
checks:
- id: generate
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  lines:
  - 261
  - 271
  has: function generateOrder(
  says: generateOrder is the only function that fills an order
  for:
  - what
- id: only-seaport
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  lines:
  - 910
  - 912
  has: if (msg.sender != SEAPORT) revert OnlySeaport();
  says: only Seaport can call the fill; the signer cannot call it directly
  for:
  - action
  - what
- id: recover
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 788
  has: fillData.signer = ECDSA.recover(fillData.submissionHash, input.submissionSig);
  says: the submission signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: counter
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 792
  has: if (submission.nonce != counter[fillData.signer]) revert NonceMismatch();
  says: the order's nonce must be the recovered signer's own counter
  for:
  - evidence-1
  - what
- id: pull-nft
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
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
  - whose
- id: pull-erc20
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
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
  - whose
- id: pay
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 528
  has: 'recipient: payable(context.fillData.signer)'
  says: the sale price is paid to the recovered signer
  for:
  - evidence-2
  - whose
- id: fulfiller
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  lines:
  - 385
  - 392
  has: if (!trustedRouters[requester]) return requester;
  says: the fulfiller is taken from Seaport's caller, never from a signature
  for:
  - what
- id: no-1271
  selector: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - evidence-1
- id: ecdsa-revert
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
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
  call: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block, so orders can be placed
  for:
  - what
- id: owner
  call: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  fn: owner()(address)
  is: '0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98'
  says: the owner at the block is the platform contract
  for:
  - notes
- id: pause-setter
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 355
  has: function pause() external onlyOwner
  says: only the owner can pause, which stops new orders
  for:
  - notes
- id: seaport-code
  code: '0x0000000000000068f116a894984e2db1123eb395'
  is: contract
  says: the only caller, Seaport, has code at the block
  for:
  - notes
- id: conduit-code
  code: '0xe55006c2edddcb81dfc5863746abdd534836c846'
  is: contract
  says: the conduit that moves the assets has code at the block
  for:
  - notes
- id: registry-code
  code: '0x6e7366b37286e0b047a7e785e1b4f5cf9a153a2f'
  is: contract
  says: the collection registry read on every fill has code at the block
  for:
  - notes
- id: fee-bps
  call: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  fn: feeBps()(uint256)
  is: 500
  says: the owner's fee is 500 basis points at the block
  for:
  - notes
- id: fee-guard
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 753
  has: if (feeBps > submission.maxFeeBps) revert FeeBpsExceedsLimit(feeBps, submission.maxFeeBps);
  says: a submission signed with a lower fee cap than the owner's fee is refused
  for:
  - notes
- id: window
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 784
  has: if (block.timestamp < submission.startTime || block.timestamp >= submission.endTime) revert OrderExpired();
  says: an order runs only inside the window its signer chose
  for:
  - notes
- id: counter-bump
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  lines:
  - 253
  - 256
  has: counter[msg.sender] += 1;
  says: a signer voids its own signed order by bumping its counter
  for:
  - notes
- id: cancel
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 248
  has: cancelledListings[msg.sender][items[i].submissionHash][items[i].itemIndex] = true;
  says: a signer cancels its own signed listing by a direct call
  for:
  - notes
- id: fee-path
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 415
  has: if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();
  says: the fee authorizer is a separate stored signer, not the submission signer
  for:
  - notes
- id: fee-setter
  source: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  file: src/ScatterOfferer.sol
  line: 363
  has: function setFeeAuthorizer
  says: the owner can replace the fee authorizer
  for:
  - notes
- id: in-use
  tx: '0x2f8154d7a4a23ab1565e21a8d95e3d381d2276b83df2aa16c43b30b66f2535a6'
  to: '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  ok: true
  says: an account called cancelListings on this address at block 26,298,866
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675'
  is: 0
  says: this address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0cb5ceb2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''place their orders before moving an account to real code'' does not work — the fill
    recovers the signer at fill time and reverts once that account has code (replay eip8151_signer_code), so an
    order signed before the migration never fills; say to get pending orders filled first, or keep an EOA or EIP-7702
    delegation.; action: a migrated account can still trade by filling (a listing to buy, a bid to sell), so the
    card should offer that too instead of implying the only option is to place or (the card was edited after this
    answer)'
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ScatterOfferer 0x0cb5ceb2, verified source read at the block. generateOrder (Seaport only) recovers
    the submission signer with ECDSA.recover and requires its own counter; a listing''s NFTs and a bid''s currency
    are pulled from that account, so its own signature places its order, and no ERC-1271 selector is in the code.
    The contract is not paused, the owner (a 2-of-3 Safe) can only pause or raise its fee, and the fulfiller comes
    from Seaport''s caller, never from a signature: a seller or buyer whose account takes real code can no longer
    place an order, while a delegation can. PQ-21 migration notice, INFORMATIONAL rather than the study''s LOW;
    nothing the account holds is locked, and it can still fill a listing or sell by filling a bid. The refuter agreed
    on the mechanism and objected only to the action, which the reader corrected: it now says to get any pending
    order filled before moving (a fill recovers the signer at fill time, so a pre-migration order never fills afterwards)
    or to keep an EOA or an EIP-7702 delegation, and the card states the fill alternative. The fee-authorizer card
    on this address is a different stored signer (line 415) that no user signs, so this row is not covered by it.
    Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: generateOrder recovers the submission signer with ECDSA and pulls that account's assets, no ERC-1271 path exists, and the contract is not paused."
  claims: "d36f0b8881a5d2cee323c0304c669c4eb8a217b5a8f5f3494a70ac619945effd"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: generateOrder recovers the submission signer with ECDSA and pulls its assets, no ERC-1271 selector exists, and the contract is not paused."
  claims: "d36f0b8881a5d2cee323c0304c669c4eb8a217b5a8f5f3494a70ac619945effd"
related: []
---

## What happens

An order is placed by signing a listing or bid. The contract recovers the signer with ECDSA and takes that account's NFTs or currency: an account with real code cannot place one, a delegation can. Such an account can still fill a listing, or sell by filling a bid; the contract is not paused.

## Evidence

- The [verified source](https://etherscan.io/address/0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675#code) recovers the submission signer with ECDSA and needs that signer's counter; it never asks the account itself.
- A listing's NFTs, or a bid's currency, are [pulled from that account](https://etherscan.io/address/0x0cb5ceb2dbe1d42ae9791b1cdb4f11fde9e71675#code) for the fill, so its own signature places its order.
- The address is in use: an account called cancelListings on it at [block 26,298,866](https://etherscan.io/tx/0x2f8154d7a4a23ab1565e21a8d95e3d381d2276b83df2aa16c43b30b66f2535a6).

## Reviewer notes

### Mechanism

Seaport alone may call generateOrder (261-271; _onlySeaport at 910-912; whenNotPaused at 270). _computeFillData (751-819) hashes the submission, recovers fillData.signer with ECDSA.recover (788) and requires submission.nonce == counter[fillData.signer] (792). That signer is whom the fill acts for: a listing's NFTs are transferred from it (594-606) and it is paid (528); a bid's currency is pulled from it (625-633). The fulfiller is never recovered (385-392). Neither isValidSignature selector is in the code, and recover reverts with ECDSAInvalidSignature when ecrecover returns nothing (ECDSA.sol 173), so a signer whose account has real code cannot place an order. Guards at the block: not paused; the owner can pause (355) and raise feeBps (369), which 753 refuses above a submission's maxFeeBps; the window (784) and the nonce (792) are the signer's own.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A direct call that places an order: generateOrder is the only fill and only Seaport may call it (910-912); no function registers the caller as a seller or buyer.
- Ruled out: An ERC-1271 path for the submission signer: neither isValidSignature selector is in the runtime code, and 788 recovers with ECDSA only.
- Ruled out: A rated signature another party relies on: a signed listing or bid stays cancellable by its signer alone before the fill (cancelListings writes the caller's own flag, 246-251; incrementCounter voids the nonce, 253-256), so migrating adds nothing.
- Ruled out: Something failing with nobody migrating: the dossier's replay passes under the change alone and fails only with real code at the signer, the migration case.
- Ruled out: Not dormant or closed: paused() is false; Seaport, the conduit and the collection registry all have code; the owner can pause but cannot close the path.
- Ruled out: A lock on what the account already holds: its NFTs and currency stay in its own account until a fill, and this address holds no ETH at the block.
- Ruled out: The other card on this address (rotate-signer-before-migrating) reads _validateFeeAuthorization (415), which recovers the stored, owner-replaceable feeAuthorizer for affiliate fees, not the user's own account; this row is the submission signer at 788, which no function sets.
- Ruled out: The dossier's only replay fills through 0x7f5ffab083856c7d3b2f560607272c7a53921bbb, other code (hash 0xebfa4fe4...), so it is not cited here.
- Ruled out: A buyer with real code is not shut out: filling a seller's listing needs no signature from it (385-392, 397-416); only placing its own order does.
- Ruled out: Not read: whether a listing has been filled here; the 5 calls in the 90 days include the cancelListings call above.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
