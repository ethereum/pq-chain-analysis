---
id: metagods-537d7e03-rotate-signer-before-migrating
format: 2
title: MetaGods mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a mint signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  name: MetaGods
  code: verified
  code_url: https://etherscan.io/address/0x537d7e036957ebaa46d7aced73b1aaa1abf94760#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87cc19049b6964ea876d639533d2a8b99740bb7e'
value:
  usd: 19
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set new keys with setPresaleAddress and setGiftAddress before either signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 97
  - 99
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with ECDSA and compared with a reference address, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: premint
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 132
  - 141
  has: giftAddress,
  says: preMint mints free tokens only with a signature from giftAddress
  for:
  - evidence-1
  - what
- id: raffle
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 172
  - 181
  has: presaleAddress,
  says: raffleMint needs a signature from presaleAddress
  for:
  - evidence-1
  - what
- id: salegate
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  line: 185
  has: workflow == WorkflowStatus.Raffle,
  says: raffleMint needs the Raffle state
  for:
  - what
- id: setraffle
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 264
  - 270
  has: function setUpRaffle() external onlyOwner {
  says: only the owner sets the sale state
  for:
  - what
- id: status
  call: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  fn: getSaleStatus()(uint8)
  is: '2'
  says: the workflow is Sale (2), so the public sale is open and the raffle closed
  for:
  - what
- id: presale
  storage: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  slot: '0xf'
  is: '0x000000000000000000000000a733610b578833fbaaa4afe53656eb82bb997545'
  says: the stored presale signer
  for:
  - what
- id: gift
  storage: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  slot: '0x10'
  is: '0x000000000000000000000000b178bbba6ade328607df6d8d897f0c30c836798e'
  says: the stored gift signer
  for:
  - what
- id: setpresale
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 292
  - 295
  has: presaleAddress = _newAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: setgift
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 297
  - 300
  has: giftAddress = _newAddress;
  says: the owner can replace the gift signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  fn: owner()(address)
  is: '0x87cc19049b6964ea876d639533d2a8b99740bb7e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x87cc19049b6964ea876d639533d2a8b99740bb7e'
  is: 55
  says: the owner is an account that has sent 55 transactions, so it is live
  for:
  - evidence-2
  - justification
- id: splitter
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  line: 73
  has: PaymentSplitter(team_, teamShares_)
  says: the ETH it holds is split among the team's payees
  for:
  - whose
- id: payees
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 19
  - 28
  has: uint256[] private teamShares_ = [190, 30, 65, 310, 65, 310, 30];
  says: the payees are a fixed team list with fixed shares
  for:
  - whose
- id: premintcap
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 142
  - 153
  has: 'require(supply + number <= MAX_GIFT, "MetaGods: Mint too large");'
  says: preMint checks only the claim flag and the gift cap, no sale state, before minting
  for:
  - what
- id: maxgift
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  line: 37
  has: uint256 public constant MAX_GIFT = 293;
  says: the gift cap is 293
  for:
  - what
- id: giftcount
  storage: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  slot: '0x12'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: currentGift is 0, so all 293 gift mints remain
  for:
  - what
- id: pause
  source: '0x537d7e036957ebaa46d7aced73b1aaa1abf94760'
  file: contracts/MetaGods.sol
  lines:
  - 272
  - 274
  has: function pauseSale() external onlyOwner {
  says: only the owner can close the sale with pauseSale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-537d7e03-b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaGods: free claims and raffle mints need an ECDSA signature from one of two stored keys, no
    ERC-1271; the live owner alone can replace both keys and pause the sale. PQ-17 migration notice, INFORMATIONAL
    from LOW. Refuter agrees after revision.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMint and raffleMint compare ecrecover with the stored signers; preMint has no sale gate, currentGift 0; owner-only setters and pauseSale"
  claims: "0fac4d4f842cfc3bcc0d7467f42137a2d319fb9422a42bd20a7c2eb1fe39aef6"
related: []
---

## What happens

Free claims and raffle mints need an ECDSA signature from one of two stored signers. All 293 free claims are open now, with no sale-state check; the owner can pause the open public sale and reopen the raffle. A signer whose account takes real code stops matching; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x537d7e036957ebaa46d7aced73b1aaa1abf94760#code) recovers the signer with ECDSA and compares it with the stored gift or presale signer.
- The [owner](https://etherscan.io/address/0x87cc19049b6964ea876d639533d2a8b99740bb7e) can replace both signers with setPresaleAddress and setGiftAddress.

## Reviewer notes

### Mechanism

verifyAddressSigner (lines 92-100) recovers the signer of the eth-signed hash of (number, sender) with OpenZeppelin ECDSA and compares it with a reference address. preMint (lines 132-153) checks it against giftAddress and mints free tokens while currentGift stays within 293; it has no sale-state gate. raffleMint (lines 172-201) checks it against presaleAddress and needs workflow Raffle. Both addresses are in storage (slots 15 and 16) and only the owner replaces them (setPresaleAddress, setGiftAddress, lines 292-300). At the block the workflow is Sale (2), currentSupply is 727 and currentGift is 0. Under EIP-8151 a signer whose account has real code recovers nothing, ECDSA.recover reverts, and those mints fail until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner has none (lines 92-100).
- Ruled out: a key-only direct call by the signer for the same act: the signers have no function of their own; the owner can mint gifts directly (forceMint, airdrop) but the owner is a different address from both signers, so this is not a signed shortcut.
- Ruled out: a break with nobody migrating: the signers are plain accounts with no code at the block, and the recovery goes through the precompile with all gas, no fixed amount.
- Ruled out: unused address: not a proxy or implementation; 2 calls in the 90 days before the block (token transfers and approvals), and no copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
