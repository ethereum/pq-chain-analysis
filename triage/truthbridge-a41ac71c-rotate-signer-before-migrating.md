---
id: truthbridge-a41ac71c-rotate-signer-before-migrating
format: 2
title: TruthBridge deployment waits uninitialized with author-signed payouts
status: candidate
severity: INFORMATIONAL
justification: A dormant deployment of the live bridge's code; the author notice begins when the team activates it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa41ac71cd729db49b1d72dea1de5b78f990aa1af"
  name: "TruthBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa41ac71cd729db49b1d72dea1de5b78f990aa1af#code
  proxy_of:
  copies: 1
  family: 043cea7a492572278b66a8e6f9976fe9
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Before activating this deployment, plan the authors' key rotation, adding new authors and removing
  old ones before an account takes code.
evidence_level: source
checks:
- id: recover
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 562
  has: t1AddressToId[ecrecover(prefixedMsgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up among the stored author addresses
  for: [evidence-1, what]
- id: no1271
  bytecode: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 (no 0x1626ba7e)
  for: [evidence-1, what]
- id: quorum
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  lines: [581, 585]
  has: required -= (required * 2) / 3;
  says: a third of the active authors, rounded up, must confirm
  for: [what]
- id: lower
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 541
  has: _verifyConfirmations(true, lowerHash, proof[LOWER_DATA_LENGTH:]);
  says: every lower claim is checked against the author confirmations in its proof
  for: [what]
- id: open-submit
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 414
  has: function claimLower(bytes calldata proof) external whenNotPaused nonReentrant {
  says: 'claimLower has no caller check: anyone can submit a proof'
  for: [what]
- id: claim-pay
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 417
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the recipient named in the proof
  for: [what]
- id: add
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 162
  has: _verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);
  says: addAuthor adds an author once the current authors confirm it
  for: [evidence-2, action, justification]
- id: remove
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 200
  has: _verifyConfirmations(false, keccak256(abi.encode(t2PubKey, t1PubKey, expiry, t2TxId)), confirmations);
  says: removeAuthor revokes an author once the current authors confirm it
  for: [evidence-2, action, justification]
- id: minset
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 191
  has: if (numActiveAuthors <= MINIMUM_AUTHOR_SET) revert NotEnoughAuthors();
  says: an author can be removed only while more than 4 are active
  for: [action]
- id: upgrade
  source: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  file: contracts/TruthBridge.sol
  line: 463
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can change the code
  for: [evidence-2, action]
- id: noauthors
  call: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  fn: numActiveAuthors()(uint256)
  is: 0
  says: 'no author is registered: initialize was never called on this deployment'
  for: [evidence-3, justification, what]
- id: noowner
  call: '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for: [evidence-3, what]
- id: nofunds
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa41ac71cd729db49b1d72dea1de5b78f990aa1af'
  is: 0
  says: the deployment holds no USDC; its ETH and TRUU balances also read 0 at the block
  for: [evidence-3]
- id: deploy
  tx: '0x45fd1156cf91634d9b1fc40c52ef2ead65d2fb79fa1368740149c78081f05064'
  ok: true
  says: its creation transaction succeeded
  for: [notes]
- id: proxy-slot
  storage: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000965983977c29158ec53a296a6f47be145ddecc36'
  says: the live bridge proxy still runs its implementation, not this deployment
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for: [what]
sources:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related:
- truthbridge-580a066a-rotate-signer-before-migrating
- truthbridge-50c02710-rotate-signer-before-migrating
---

## What happens

This unused deployment pays lowers and publishes roots only on a third of its authors' ECDSA signatures; only the authors' confirmations or an owner upgrade replaces them. As deployed nobody is an author, so nothing moves; once activated, an author's account taking real code stops payouts.

## Evidence

- [_verifyConfirmations](https://etherscan.io/address/0xa41ac71cd729db49b1d72dea1de5b78f990aa1af#code) recovers each confirmation with ECDSA against the stored authors; the code has no ERC-1271 path.
- [addAuthor and removeAuthor](https://etherscan.io/address/0xa41ac71cd729db49b1d72dea1de5b78f990aa1af#code) need the authors' confirmations; only the owner can upgrade.
- [numActiveAuthors() and owner()](https://etherscan.io/address/0xa41ac71cd729db49b1d72dea1de5b78f990aa1af#readContract) read 0 and the zero address at the block: initialize was never called.

## Reviewer notes

### Mechanism

claimLower (any caller) takes a proof: token, amount, recipient, lower id, then 65-byte signatures. It marks the lower used and calls _verifyConfirmations, which for lowers recovers every signature with ecrecover (line 562) and maps the address through t1AddressToId; publishRoot, addAuthor and removeAuthor use the same check but count the sending author without a signature (line 618). The call succeeds when valid confirmations reach numActiveAuthors minus two thirds of it, rounded down: a third rounded up (lines 581-585). removeAuthor refuses at or below MINIMUM_AUTHOR_SET (line 191); addAuthor needs a T2 key never used (line 476). lift pulls the lifting user's own tokens in (line 530); claimLower pays the proof's recipient (line 417). The owner, set by initialize (Ownable2Step), can upgrade (UUPS, line 463). As deployed initialize was never called: numActiveAuthors 0, nextAuthorId 0, owner the zero address, so no confirmation can pass and only initialize, which anyone can still call, sets the first author set and the owner.

### Checks

- Header facts: this address alone, at block 26,660,000; the scaffold read its EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, so it is not a proxy and nothing runs through it.
- Not in use: its one inbound transaction is its creation (Etherscan txlist for the address); it holds no ETH, USDC or TRUU at the block, and the live bridge proxy 0x50c02710 still points at implementation 0x96598397 (proxy-slot).
- Ruled out: erc1271: no 0x1626ba7e in the code (no1271).
- Ruled out: signature-rechecked, as for the family's live cards: a lower is checked in the call that pays it and a failed claim leaves it unused, so a migrated author voids nothing the author set cannot redo.
- Family: the code hash at the block, 0x95ee2278c705bae34cad960fa0a899599f11b7cad7e5ea58235cb5e81c090098, is one of study family 043cea7a492572278b66a8e6f9976fe9's codes (studies/eip-8151-impact/results/code_family.csv.gz), the live TruthBridge's family; the source is the same contracts/TruthBridge.sol the carded proxy's implementation is verified from, line for line.
- The sibling deployment 0x580a066a has the same length but a different hash, so neither is a copy of the other.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: filed by parithosh:01a25f3a-cd7a from #3844's scan (#3866); read at the block and written from the family's settled cards.
