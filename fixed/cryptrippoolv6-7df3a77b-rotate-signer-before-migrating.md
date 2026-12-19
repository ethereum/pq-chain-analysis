---
id: cryptrippoolv6-7df3a77b-rotate-signer-before-migrating
format: 2
title: NFT pool's deposit quotes stop verifying if the quote signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  name: CryptRipPoolV6
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7df3a77b13f8e913c10b45d753d46734dce67247#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3303c4350259c2b8f3c560b2ec70ad3ed87a5e72"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new quoteSigner before replacing the signer account's code; the owner can do it at once.
evidence_level: source
checks:
- id: name
  source: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  file: CryptRipPoolV6.sol
  line: 17
  has: contract CryptRipPoolV6 is IERC721Receiver, ReentrancyGuard, EIP712, VRFV2PlusWrapperConsumerBase
  says: the verified contract names itself CryptRipPoolV6
  for: [name]
- id: recover
  source: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  file: CryptRipPoolV6.sol
  line: 141
  has: ECDSA.recover(digest, signature) != quoteSigner
  says: depositing NFTs needs a quote signature over the items, deadline and nonce recovering to the stored quoteSigner
  for: [what, evidence-1]
- id: rekey
  source: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  file: CryptRipPoolV6.sol
  lines: [131, 135]
  has: quoteSigner = next
  says: the owner alone replaces the quote signer
  for: [action, justification]
- id: signer
  call: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  fn: quoteSigner()(address)
  is: "0x0aaecb86850103fd655765f80bf5e815e19fcd5d"
  says: the stored quote signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x0aaecb86850103fd655765f80bf5e815e19fcd5d"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: owner-code
  code: "0x3303c4350259c2b8f3c560b2ec70ad3ed87a5e72"
  is: delegation
  says: the owner is an EIP-7702-delegated account at the block, which still recovers and still calls
  for: [justification, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L435
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: live
  call: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  fn: pendingRequestId()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no draw is pending at the block, so the busy-pool guard lets deposits through
  for: [what, notes]
- id: guard
  source: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  file: CryptRipPoolV6.sol
  lines: [462, 464]
  has: if (pendingRequestId != 0) revert PoolBusy();
  says: the only state guard on a deposit besides its quote is that no draw is pending
  for: [what, notes]
- id: owner-seed
  source: "0x7df3a77b13f8e913c10b45d753d46734dce67247"
  file: CryptRipPoolV6.sol
  lines: [146, 151]
  has: if (ownerSeeded > MAX_OWNER_SEED) revert InvalidInput();
  says: the owner's own seeding path is capped and serves only the owner, not other sellers
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchDepositNFTs requires ECDSA.recover == quoteSigner (CryptRipPoolV6.sol:141); only the owner re-keys (131-135); pendingRequestId 0 keeps deposits open"
  claims: "381208fabe00f4cdf9203f9c8d7527123316ed61a46143fa8e678dcd2e55c760"
related: []
---

## What happens

A verified NFT pool takes sellers' NFTs only through signed quotes: each deposit batch needs a signature that must recover to the stored quoteSigner, a plain key. Deposits are open at the block. If that key's account takes real code, deposits stop until the owner sets a new signer.

## Evidence

- The [verified code](https://etherscan.io/address/0x7df3a77b13f8e913c10b45d753d46734dce67247#code) reverts InvalidQuote unless `ECDSA.recover` equals `quoteSigner`; only the owner's setQuoteSigner re-keys it.
- `quoteSigner()` reads 0x0aaecb86…cd5d, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x7df3a77b13f8e913c10b45d753d46734dce67247)).

## Reviewer notes

### Mechanism

batchDepositNFTs (lines 138-144) checks a deadline at most 15 minutes ahead and the caller's nonce, recovers an EIP-712 quote over caller, items, deadline and nonce with OZ ECDSA 5.1, and requires the stored `quoteSigner`. _deposit then requires no pending draw (lines 462-464). setQuoteSigner (lines 131-136) is callable only by the immutable owner. ownerBatchSeed (lines 146-151) lets the owner seed its own items, at most 50: it is the owner's act, not a seller's, so it does not replace the signed path. Neither the quote signer nor anyone else can make a deposit for a seller by a direct call.

### Checks

- quoteSigner, its code (empty), the owner's code (an EIP-7702 delegation, which still calls setQuoteSigner under EIP-8151) and pendingRequestId (0) read at block 26,590,000; activeCount() reads 0, below the 128 cap.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed; deposit guard read at the block (live), owner seeding ruled out as a twin (task #1554).
