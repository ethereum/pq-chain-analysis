---
id: marketv1-15f73222-rotate-signer-before-migrating
format: 2
title: Dualmint market stops new listings if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner account takes real code, and the owner can hand the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15f7322295da7446e3f097777c2f170192175c5f'
  name: MarketV1
  project: dualmint
  code: verified
  code_url: https://etherscan.io/address/0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40#code
  proxy_of: '0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40'
  copies: 2
  family: 0c39dbc7a13e9e12b67ab691ba74bfa9
  upgradeable: 'yes'
  admin: '0x61a3d01d4f7ab602e44f24e7d139395c67069a05'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that keeps no real code, or upgrade the check to ERC-1271, before the owner
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40'
  file: contracts/MarketV1.sol
  line: 741
  has: require(recoverSigner(_hash, signature.v, signature.r, signature.s)==owner(), "Signature invalid");
  says: a new market item is created only when the recovered signer equals owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40'
  file: contracts/MarketV1.sol
  lines:
  - 708
  - 711
  has: return ECDSAUpgradeable.recover(messageDigest, v, r, s);
  says: recoverSigner recovers the signer with ECDSA and asks no contract
  for:
  - evidence-1
  - what
- id: reject
  call: '0x15f7322295da7446e3f097777c2f170192175c5f'
  data: '0x0d12b49d000000000000000000000000761a563bea8b03d965667613a7a3b5267a8d93bd00000000000000000000000000000000000000000000000000000000000000630000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e663b81af922fdaf73b472acd0c6fd78550341a64230b93c2c46914be018a01000000000000000000000000000000000000000000000000000000000000001b31135363805174dfbefc9e7fc903fa0210419b841a66d81b505b57ea4f41a09849ed276558b6d9cfee483bdcefe4490a43a52c1ab01658fcbd1c09af15114569d9b67a2600000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature invalid
  says: createMarketItem with a correct hash signed by another key reverts with Signature invalid
  for:
  - evidence-1
  - what
- id: owner
  call: '0x15f7322295da7446e3f097777c2f170192175c5f'
  fn: owner()(address)
  is: '0x61a3d01d4f7ab602e44f24e7d139395c67069a05'
  says: the owner whose signature lists items and who can transfer ownership or upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x61a3d01d4f7ab602e44f24e7d139395c67069a05'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: transfer
  source: '0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another account by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40'
  file: contracts/MarketV1.sol
  line: 910
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner{}
  says: the owner can upgrade the implementation
  for:
  - action
- id: team
  source: '0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40'
  file: contracts/MarketV1.sol
  line: 17
  has: ///@author Dualmint
  says: the verified source names Dualmint as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-15f73222, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dualmint MarketV1 proxy: a new listing needs an ECDSA signature that recovers owner() (line 741),
    no ERC-1271; the owner is a live account without code that can transfer ownership or upgrade. Migration notice,
    PQ-17, INFORMATIONAL; the old note named the wrong setters (gas thresholds), corrected by the author. Escrowed
    ERC-1155 items and buy, cancel and withdraw need no signature. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: line 741 requires recoverSigner==owner() with pure ECDSA (708-711), reject call reaches that check so the path is live; owner has no code; transferOwnership/upgrade are onlyOwner"
  claims: "c29687354f8f8cc2e48aef85799c0548ef7f112b0576ef6bfb3021d99543f319"
related: []
---

## What happens

Dualmint's market lists a new item only with an ECDSA signature from its owner, an account with no code at the block. If that account takes real code, its signature stops counting and new listings fail; an EIP-7702 delegation keeps working.

## Evidence

- [creationOfMarketItem](https://etherscan.io/address/0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40#code) requires the recovered signer to be owner(); a wrong signature reverts with Signature invalid.
- [transferOwnership](https://etherscan.io/address/0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40#code) lets the owner hand the role, and with it the signing key, to another account.

## Reviewer notes

### Mechanism

createMarketItem (MarketV1.sol line 336) and the owner-only assistedCreateMarketItem (line 389) both call creationOfMarketItem, which at line 741 requires recoverSigner(_hash, v, r, s) == owner(). recoverSigner (lines 708-711) prefixes the hash and calls OpenZeppelin ECDSA.recover, which uses the ecrecover builtin with all gas (ECDSAUpgradeable line 157). owner() is 0x61a3d01d4f7ab602e44f24e7d139395c67069a05, an account with no code and nonce 43 at the block. Under EIP-8151 a signature of that account returns nothing once it holds real code, so no new item can be listed. Buying, bidding, cancelling and withdrawing take no signature and keep working. The owner can call transferOwnership (OwnableUpgradeable line 74) or upgrade the implementation (_authorizeUpgrade, line 910, onlyOwner), both by direct call, so the role can move even after migration. The market holds four ERC-1155 tokens in escrow; it holds no USDT, the listing currency.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: recoverSigner is pure ECDSA (lines 708-711) and line 741 compares with owner() only.
- Ruled out: a direct listing path without the signature: assistedCreateMarketItem is owner-only but still runs the check at line 741.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin with all gas (ECDSAUpgradeable line 157), so no gas finding.
- Ruled out: the old note's setters setGasThresholdForAdminLoop and setGasThresholdForUserLoop only set gas thresholds; the key is owner(), replaced by transferOwnership.
- Ruled out: the other address of this code, the implementation 0x7a49e1be9b3677f5bdac7a4ce261ed459c270b40, is the code this proxy runs; no other proxy of it is listed in runs.tsv.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
