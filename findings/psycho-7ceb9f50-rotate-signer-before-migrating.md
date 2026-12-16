---
id: psycho-7ceb9f50-rotate-signer-before-migrating
format: 2
title: Mintlist signing owner must rotate its key before taking real code
status: candidate
severity: INFORMATIONAL
justification: The owner signs mintlist entries and can hand ownership to a new key; its account holds no real code
  now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  name: Psycho
  code: verified
  code_url: https://etherscan.io/address/0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7dd02906eb7ef1225442b055e61f9bf725940e9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  line: 890
  has: contract Psycho is Ownable
  says: the contract is declared as Psycho
  for:
  - name
- id: compare
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  lines:
  - 996
  - 1001
  has: ) == owner();
  says: the whole _checkSig body compares the recovered address with owner()
  for:
  - evidence-1
  - justification
  - what
- id: mintlist
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  line: 968
  has: function mintlistMint(bytes calldata sig
  says: mintlistMint takes a signature
  for:
  - what
- id: vip
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  line: 980
  has: function vipMintlistMint(
  says: vipMintlistMint takes a signature
  for:
  - what
- id: transfer
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  line: 63
  has: function transferOwnership(address newOwner) external virtual onlyOwner
  says: transferOwnership carries the onlyOwner modifier
  for:
  - action
  - justification
- id: transfer-guard
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  lines:
  - 43
  - 45
  has: require(owner() == msg.sender
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - justification
- id: owner
  call: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  fn: owner()(address)
  is: '0xd7dd02906eb7ef1225442b055e61f9bf725940e9'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xd7dd02906eb7ef1225442b055e61f9bf725940e9'
  is: empty
  says: the owner account holds no code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xd7dd02906eb7ef1225442b055e61f9bf725940e9'
  is: 13
  says: the owner has sent 13 transactions
  for:
  - action
  - justification
  - what
- id: mintlist-state
  call: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  fn: mintlistMint(bytes,uint256)
  args:
  - 0x
  - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Minting is not enabled!
  says: mintlistMint reverts with that message at the block
  for:
  - what
- id: toggle
  source: '0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b'
  file: Psycho.sol
  lines:
  - 1068
  - 1070
  has: function togglePresale() external onlyOwner
  says: the owner-only togglePresale flips the presale flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7ceb9f50, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner signs mintlist entries and can hand ownership to a new key; its
    account holds no real code now. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: _checkSig compares recover() with owner() (compare); owner, no code, nonce 13, onlyOwner transferOwnership and togglePresale, and mintlistMint's revert were all read. Source lines 968-1001 confirm both mint entries call _checkSig via checkMintlist/checkVipMintlist."
  claims: "2d0dc8ba3e4907d9fcbc959b96f37a3d1042f01e384e2940d55e66deec6ef859"
related: []
---

## What happens

mintlistMint and vipMintlistMint admit a sender the owner signed for; the recovered address is compared with owner(). The owner is an address with no code that has sent 13 transactions. mintlistMint reverts with "Minting is not enabled!"; the owner can flip that flag with togglePresale.

## Evidence

- [_checkSig](https://etherscan.io/address/0x7ceb9f50f17d36e7fab8d9de6b6ec7bb8e48ba9b#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

compare reads the whole _checkSig body: the recovered address is compared with owner(). transfer and transfer-guard show transferOwnership and its onlyOwner modifier. mintlist and vip show the two mint entries; mintlist-state reads the revert of the entry now. toggle shows the owner-only togglePresale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no differential was run for an owner account that holds real code: the card states reads only.

### Questions

- What state does vipMintlistMint read at the block? Only mintlistMint's revert was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
