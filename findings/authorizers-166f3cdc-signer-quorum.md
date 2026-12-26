---
id: authorizers-166f3cdc-signer-quorum
format: 2
title: "0Chain bridge approves mints on two of three ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys approve a false transfer; the owner can replace authorizers, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  name: "Authorizers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x166f3cdc82b09a6ce590339f83b7b6fb166f8729#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the bridge to an authorizers contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  file: "contracts/Authorizers.sol"
  lines: [52, 54]
  has: "address signer = message_.toEthSignedMessageHash().recover(signatures_[i]);"
  says: "each signature is recovered with ECDSA and the signer must be a registered authorizer"
  for:
  - evidence-1
  - what
- id: "threshold-src"
  source: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  file: "contracts/Authorizers.sol"
  lines: [33, 48]
  has: "return (2 * authorizerCount - 1) / 3 + 1;"
  says: "authorize needs at least two thirds of the authorizers to sign"
  for:
  - evidence-1
- id: "add"
  source: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  file: "contracts/Authorizers.sol"
  line: 97
  has: "function addAuthorizers(address authorizer_) external onlyOwner {"
  says: "the owner adds an authorizer"
  for:
  - evidence-2
- id: "remove"
  source: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  file: "contracts/Authorizers.sol"
  line: 121
  has: "function removeAuthorizers(address authorizer_) external onlyOwner {"
  says: "the owner removes an authorizer"
  for:
  - evidence-2
- id: "threshold"
  call: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  fn: "minThreshold()(uint256)"
  is: "2"
  says: "two signatures are required at the block"
  for:
  - what
- id: "bridge-slot"
  storage: "0x535647c874f23b53602299d7b9847380dceeebea"
  slot: "0x1"
  is: "0x000000000000000000000000166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  says: "the bridge stores this address as its authorizers contract"
  for:
  - what
- id: "owner"
  call: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  fn: "owner()(address)"
  is: "0x8E25cfd9bd6c0ca67a5522cd920b3c66D39d6E97"
  says: "the owner is set at the block"
  for:
  - justification
  - action
- id: "count"
  call: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  fn: "authorizerCount()(uint256)"
  is: "3"
  says: "three authorizers are registered at the block"
  for:
  - justification
  - action
- id: "team"
  source: "0x166f3cdc82b09a6ce590339f83b7b6fb166f8729"
  file: "contracts/libraries/Structs.sol"
  line: 22
  has: "The txid of the burn transaction on the 0chain"
  says: "the verified source names 0chain burns as what the authorizers sign for"
  for:
  - notes
- id: "owner-eoa"
  nonce: "0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97"
  min: 32
  says: "the owner account has sent 32 transactions, a live key"
  for:
  - notes
  - justification
- id: "bridge-calls"
  bytecode: "0x535647c874f23b53602299d7b9847380dceeebea"
  has: "e304688f"
  says: "the bridge code holds the selector of authorize(bytes32,bytes[])"
  for:
  - notes
  - justification
- id: "token-name"
  call: "0x3768001330d9969956329590166515f2d3b5e21c"
  fn: "name()(string)"
  is: "0Chain Token"
  says: "the bridge's token names itself 0Chain Token"
  for:
  - notes
  - justification
- id: "bridge-holds"
  call: "0x3768001330d9969956329590166515f2d3b5e21c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x535647c874f23b53602299d7b9847380dceeebea"]
  is: "10000000000"
  says: "the bridge that trusts it holds 10,000,000,000 base units of the 0Chain token"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize needs two of three registered authorizers through ECDSA (Authorizers.sol 52-54); the 0Chain bridge stores it and holds tokens; live owner"
  claims: "8e7bf2d5b88059978601ff063fb75278dbad93ca797e19e8b3fab06e47d45dc0"
related:
- authorizers-166f3cdc-rotate-signer-before-migrating
---

## What happens

A 0Chain token bridge asks this contract whether enough authorizers have signed a transfer with ECDSA; two of three are needed. A quantum attacker who derives two keys can have the bridge pay a transfer that never happened.

## Evidence

- [authorize](https://etherscan.io/address/0x166f3cdc82b09a6ce590339f83b7b6fb166f8729#code) recovers each signature with ECDSA and requires a registered authorizer, at least two thirds of them.
- [addAuthorizers and removeAuthorizers](https://etherscan.io/address/0x166f3cdc82b09a6ce590339f83b7b6fb166f8729#code) let the owner change the authorizer set.

## Reviewer notes

### Mechanism

authorize (Authorizers.sol, lines 41-62) is a view: it requires at least minThreshold() signatures, (2n-1)/3+1 of n authorizers (line 35), recovers each with OpenZeppelin ECDSA over the eth-signed hash (line 52), requires the recovered address to be a registered authorizer (line 54) and refuses duplicates. addAuthorizers and removeAuthorizers (lines 97-131) are onlyOwner; the owner 0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97 is an EOA with 32 transactions. Rated MEDIUM (exposure rubric, step 3): a new authorizers contract or a new bridge. The check is live at the block: authorize is a view with no pause, three authorizers are registered and two must sign, and the bridge that stores this contract holds 0Chain tokens and calls authorize.

### Checks

- eth_getCode at block 26,700,000: 4,085 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97
- Sourcify for 0x166f3cdc82b09a6ce590339f83b7b6fb166f8729: verified, name Authorizers
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the authorizer set, the owner and the bridge that trusts it read at the block; MEDIUM kept (exposure rubric, step 3: a new authorizers contract or bridge).