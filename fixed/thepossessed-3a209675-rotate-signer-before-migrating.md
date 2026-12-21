---
id: thepossessed-3a209675-rotate-signer-before-migrating
format: 2
title: 'ThePossessed: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is sold out. If the owner raises the cap, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  name: ThePossessed
  code: verified
  code_url: https://etherscan.io/address/0x3a2096754df385553c4252e5a82dc862e64169bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 338
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  file: contracts/ThePossessed.sol
  line: 80
  has: return signingAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  file: contracts/ThePossessed.sol
  line: 99
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  fn: signingAddress()(address)
  is: '0x9f3d83f74e24b0b10fc32b0598e5ecbdf0db4660'
  says: The signer it keeps in storage is 0x9f3d83f74e24b0b10fc32b0598e5ecbdf0db4660 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x9f3d83f74e24b0b10fc32b0598e5ecbdf0db4660'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  file: contracts/ThePossessed.sol
  line: 56
  has: if(totalSupply() + quantity > collectionSize) revert SoldOut();
  says: mint, the signed entry, reverts for any nonzero quantity once totalSupply reaches collectionSize
  for:
  - what
  - justification
  - notes
- id: guard-zero
  source: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  file: contracts/ThePossessed.sol
  line: 55
  has: if(!verifySig(msg.sender, maxMintable, msg.value/quantity, signature)) revert IncorrectSignature();
  says: A zero quantity reverts on the division msg.value/quantity
  for:
  - what
  - notes
- id: guard-state
  call: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  fn: collectionSize()(uint256)
  is: 10000
  says: At the block collectionSize() is 10000
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-supply
  call: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  fn: totalSupply()(uint256)
  is: 10000
  says: At the block totalSupply() is 10000, so the guard fails for any nonzero quantity
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  file: contracts/ThePossessed.sol
  line: 122
  has: function setCollectionSize(uint256 size) public onlyOwner {
  says: The owner can raise collectionSize with setCollectionSize
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  fn: owner()(address)
  is: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
  says: The owner is 0x1e19f70a43f673c866e8a42397981bb67de76ae1, who can reopen it
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (line 80) compares recover with signingAddress; totalSupply equals collectionSize 10000 so mint reverts at line 56; setCollectionSize (onlyOwner, live EOA) can raise the cap"
  claims: "e6a4ac299e4317cd2b2bb994f7861f1aa19850cba7a2a58bbb0b502ee3475728"
related: []
---

## What happens

ThePossessed checks the signer's ECDSA signature for every mint, but all 10,000 tokens are minted. The owner can raise the cap; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySig](https://etherscan.io/address/0x3a2096754df385553c4252e5a82dc862e64169bb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningAddress and setCollectionSize](https://etherscan.io/address/0x3a2096754df385553c4252e5a82dc862e64169bb#code) change the signer and raise the cap, which is reached; only the owner can call them.
- The signer at the block is [0x9f3d…4660](https://etherscan.io/address/0x9f3d83f74e24b0b10fc32b0598e5ecbdf0db4660), an account without code.

## Reviewer notes

### Mechanism

verifySig (contracts/ThePossessed.sol, line 78) recovers a signer on line 80 and tests it on line 80 against the signer it keeps in storage (signingAddress() returns 0x9f3d83f74e24b0b10fc32b0598e5ecbdf0db4660). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/ThePossessed.sol, line 99) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() and collectionSize() are both 10000, so mint, the signed entry, reverts for any nonzero quantity at line 56, and a zero quantity reverts on the division at line 55. The owner, an account without code that has sent transactions, can raise the cap with setCollectionSize (line 122); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
