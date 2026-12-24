---
id: contract-80f01657-signer-quorum
format: 2
title: "Dogelon bridge releases locked tokens on three forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys release the locked Dogelon; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x80f016574ccc725c27782f3f528558a9df4ae2e5#code
  proxy_of: "0x60da404dfc80fc8e405ca3302b116afafe397718"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9b351d06e1bf6ab11cdc72ab661d02d6fc269f21"
value:
  usd: 904
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum signer signatures on releases."
evidence_level: bytecode
checks:
- id: "ecdsa"
  bytecode: "0x60da404dfc80fc8e405ca3302b116afafe397718"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) on a 65-byte signature"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "ecdsa-lib"
  bytecode: "0x60da404dfc80fc8e405ca3302b116afafe397718"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: "the code holds OpenZeppelin's ECDSA upper-half s limit, the library that wraps ecrecover"
  for:
  - evidence-1
- id: "no-1271"
  bytecode: "0x60da404dfc80fc8e405ca3302b116afafe397718"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "is-signer-fn"
  selector: "0x60da404dfc80fc8e405ca3302b116afafe397718"
  fn: "isSigner(address)"
  says: "the code has isSigner, the signer set lookup"
  for:
  - evidence-1
- id: "add-owner-only"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "addSigner(address)"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Ownable: caller is not the owner"
  says: "addSigner refuses a caller that is not the owner"
  for:
  - notes
- id: "remove-owner-only"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "removeSigner(address)"
  args: ["0xa998f18Fb5FE798a8f85574362Eb9cAd9204b43E"]
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Ownable: caller is not the owner"
  says: "removeSigner refuses a caller that is not the owner"
  for:
  - notes
- id: "owner"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "owner()(address)"
  is: "0xa804873d76C0F449D5689cE275a986418E14a36d"
  says: "the owner at the block"
  for:
  - notes
- id: "len"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "getSignerLength()(uint256)"
  is: "3"
  says: "the signer set has three members at the block"
  for:
  - what
  - evidence-1
  - justification
- id: "signer-1"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "isSigner(address)(bool)"
  args: ["0x9e19b52caA8c86568b2d2B43E981CAF4bE1dD67E"]
  is: "true"
  says: "signer 1 is in the set at the block"
  for:
  - what
  - evidence-1
- id: "signer-2"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "isSigner(address)(bool)"
  args: ["0xb87f548Fe0CfD057605E6c59283c8BD436554006"]
  is: "true"
  says: "signer 2 is in the set at the block"
  for:
  - what
  - evidence-1
- id: "signer-3"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "isSigner(address)(bool)"
  args: ["0xa998f18Fb5FE798a8f85574362Eb9cAd9204b43E"]
  is: "true"
  says: "signer 3 is in the set at the block"
  for:
  - what
  - evidence-1
- id: "release"
  tx: "0xa9a5891512c96dfbfa0903946ee403fa8ab2d834f7e03488f5334ccd470efa00"
  to: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  ok: true
  says: "a release with three signatures succeeded"
  for:
  - what
  - evidence-2
- id: "held"
  call: "0x761d38e5ddf6ccf6cf7c55759d5210750b5d60f3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x80f016574ccc725c27782f3f528558a9df4ae2e5"]
  is: 2755625003967629293365301475933
  says: "the bridge holds 2.76 trillion Dogelon"
  for:
  - what
  - evidence-3
  - whose
- id: "open"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for:
  - notes
- id: "lock-tx"
  tx: "0xb37ac72649c68869db12d1e43170e2a072ee2718c62b4de1489d8aee936ce5ee"
  to: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  ok: true
  says: "a user locked Dogelon in the bridge"
  for:
  - whose
  - what
- id: "up-admin"
  storage: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000009b351d06e1bf6ab11cdc72ab661d02d6fc269f21"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0x9b351d06e1bf6ab11cdc72ab661d02d6fc269f21"
  fn: "owner()(address)"
  is: "0xa804873d76c0f449d5689ce275a986418e14a36d"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x80f016574ccc725c27782f3f528558a9df4ae2e5"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the real release recovered all three stored signers, a changed digit or two of three revert, the bridge holds 2.76 trillion Dogelon and is not paused, and the proxy's admin can upgrade"
  claims: "f4e7324c4e25c135b4509b97567bc520eef7d6d4341161eb46f0480d8dab44f2"
related:
- contract-80f01657-rotate-signer-before-migrating
---

## What happens

This bridge holds 2.76 trillion Dogelon Mars tokens users locked for another chain. It releases them on a message signed with ECDSA by its three signers. A quantum attacker who derives the three keys can sign releases of all of it.

## Evidence

- [The code](https://etherscan.io/address/0x60da404dfc80fc8e405ca3302b116afafe397718#code) recovers each signature with ECDSA and looks the signer up in a stored set of three.
- [A release](https://etherscan.io/tx/0xa9a5891512c96dfbfa0903946ee403fa8ab2d834f7e03488f5334ccd470efa00) with three signatures paid Dogelon out to its recipient.
- The bridge holds [2.76 trillion Dogelon](https://etherscan.io/token/0x761d38e5ddf6ccf6cf7c55759d5210750b5d60f3?a=0x80f016574ccc725c27782f3f528558a9df4ae2e5).

## Reviewer notes

### Mechanism

Unverified implementation 0x60da404d. 0x435b967e takes a message and a list of signatures, recovers each with OpenZeppelin's ECDSA, requires a signer in the set and refuses repeats, then transfers the token (or mints it, for tokens marked mintable). Run again before its block, the release of block 21,660,150 passes; with one digit of any signature changed, or with only two of the three, it reverts. Its caller must be the recipient. The bridge is not paused at the block. addSigner and removeSigner are the owner's, one account. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x60da404dfc80fc8e405ca3302b116afafe397718
- EIP-1967 admin slot at block 26,700,000: 0x9b351d06e1bf6ab11cdc72ab661d02d6fc269f21
- Sourcify and Etherscan for 0x80f016574ccc725c27782f3f528558a9df4ae2e5: not verified
- Sourcify and Etherscan for 0x60da404dfc80fc8e405ca3302b116afafe397718: not verified
- value at block 26,700,000: 0.58 ETH + 0 priced tokens = $904
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: an upgrade through the proxy's admin).
