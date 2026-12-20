---
id: prdctrbridge-51368168-rotate-signer-before-migrating
format: 2
title: PRDCTRBridge deployment waits uninitialized with author-signed payouts
status: candidate
severity: INFORMATIONAL
justification: A dormant deployment of the live bridge's code; the author notice begins when the team activates it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x51368168c8cc28799ee57134e58ad6292969b2a7"
  name: "PRDCTRBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51368168c8cc28799ee57134e58ad6292969b2a7#code
  proxy_of:
  copies: 1
  family:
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
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 884
  has: t1AddressToId[ecrecover(msgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up among the stored author addresses
  for: [evidence-1, what]
- id: no1271
  bytecode: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 (no 0x1626ba7e)
  for: [evidence-1, what]
- id: quorum
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 889
  has: required = (numActiveAuthors / 2) + 1;
  says: a majority of the active authors must confirm
  for: [what]
- id: lower
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 863
  has: _verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);
  says: every lower claim is checked against the author confirmations in its proof
  for: [what]
- id: open-submit
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 214
  has: function claimLower(bytes calldata lowerProof) external whenNotPaused nonReentrant {
  says: 'claimLower has no caller check: anyone can submit a proof'
  for: [what]
- id: claim-pay
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 219
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the recipient named in the proof
  for: [what]
- id: add
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 194
  has: _verifyConfirmations(false, _toAddAuthorProofHash(t1PubKey, t2PubKey, expiry, t2TxId), confirmations);
  says: addAuthor adds an author once the current authors confirm it
  for: [evidence-2, action, justification]
- id: remove
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 519
  has: _verifyConfirmations(false, _toRemoveAuthorProofHash(t2PubKey, t1PubKey, expiry, t2TxId), confirmations);
  says: removeAuthor revokes an author once the current authors confirm it
  for: [evidence-2, action, justification]
- id: minset
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 521
  has: if (numActiveAuthors <= MIN_AUTHORS) revert NotEnoughAuthors();
  says: an author can be removed only while more than MIN_AUTHORS are active
  for: [action]
- id: upgrade
  source: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  file: project/contracts/PRDCTRBridge.sol
  line: 775
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can change the code
  for: [evidence-2, action]
- id: noauthors
  call: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  fn: numActiveAuthors()(uint256)
  is: 0
  says: 'no author is registered: initialize was never called on this deployment'
  for: [evidence-3, justification, what]
- id: noowner
  call: '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for: [evidence-3, what]
- id: nofunds
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51368168c8cc28799ee57134e58ad6292969b2a7'
  is: 0
  says: the bridge holds no USDC; its ETH, PRD, USDT and WETH balances also read 0 at the block
  for: [evidence-3]
- id: deploy
  tx: '0x015eefb1aa5fe64922c1bf8c11d0498da94a8d0fbbbf6261d85bbacfff5bbd44'
  ok: true
  says: its creation transaction succeeded
  for: [notes]
- id: proxy-slot
  storage: '0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  says: the live bridge proxy still runs the older implementation, not this deployment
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
- prdctrbridge-bb4770a8-rotate-signer-before-migrating
- prdctrbridgekeyrotation-1cf62ba9-rotate-signer-before-migrating
- prdctrbridge-7a47cf8f-rotate-signer-before-migrating
---

## What happens

This unused deployment pays lowers and publishes roots only on a majority of its authors' ECDSA signatures; only the authors' confirmations or an owner upgrade replaces them. As deployed nobody is an author, so nothing moves; once activated, an author's account taking real code stops payouts.

## Evidence

- [_verifyConfirmations](https://etherscan.io/address/0x51368168c8cc28799ee57134e58ad6292969b2a7#code) recovers each confirmation with ECDSA against the stored authors; the code has no ERC-1271 path.
- [addAuthor and removeAuthor](https://etherscan.io/address/0x51368168c8cc28799ee57134e58ad6292969b2a7#code) need the authors' confirmations; only the owner can upgrade.
- [numActiveAuthors() and owner()](https://etherscan.io/address/0x51368168c8cc28799ee57134e58ad6292969b2a7#readContract) read 0 and the zero address at the block: initialize was never called.

## Reviewer notes

### Mechanism

claimLower (any caller) takes a lower proof: token, amount, recipient, lower id, then 65-byte signatures. It calls _verifyConfirmations, which for lowers recovers every signature with ecrecover (line 884) and maps the address through t1AddressToId; publishRoot, addAuthor and removeAuthor use the same check but count the sending author without a signature (line 960). The call succeeds when valid confirmations reach numActiveAuthors/2 + 1 (line 889). removeAuthor refuses at or below MIN_AUTHORS (line 521); addAuthor needs a T2 key never used (line 753). lift pulls the lifting user's own tokens in (line 848); claimLower pays the proof's recipient (line 219). The owner, set by initialize (Ownable2Step), can upgrade (UUPS, line 775). As deployed initialize was never called: numActiveAuthors 0, nextAuthorId 0, owner the zero address, so no confirmation can pass and only initialize, which anyone can still call, sets the first author set and the owner.

### Checks

- Header facts: this address alone, at block 26,660,000; the scaffold read its EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, so it is not a proxy and nothing runs through it.
- Not in use: its one inbound transaction is its creation (Etherscan txlist for the address); it holds no ETH, PRD, USDC, USDT or WETH at the block, and the live bridge proxy 0x7a47cf8f still points at implementation 0xb0517f1f (proxy-slot).
- Ruled out: erc1271: no 0x1626ba7e in the code (no1271).
- Ruled out: signature-rechecked, as for the family's live cards: a lower is checked in the call that pays it and a failed claim leaves it unused, so a migrated author voids nothing the author set cannot redo.
- Code hash at the block: 0x6f5b6acdd33c7dacb594775910d2cae0979538ea0fba6a95bae0a8049bf2e9fd; the sibling deployment 0xbb4770a8 has the same length but a different hash, so neither is a copy of the other.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: filed by parithosh:01a25f3a-cd7a from #3844's scan (#3866); read at the block and written from the family's settled cards.
