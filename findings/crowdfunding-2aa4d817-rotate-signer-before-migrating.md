---
id: crowdfunding-2aa4d817-rotate-signer-before-migrating
format: 2
title: Crowdfunding stops taking contributions if its master key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the master key's account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  name: Crowdfunding
  code: verified
  code_url: https://etherscan.io/address/0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc65ee5c26b8c767ac3cfa821fe5a7e2a6f4bb90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new master key with changeMasterAddress before the current master key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  file: contracts/Crowdfunding.sol
  line: 81
  has: address recoveredAddress = ECDSA.recover(digest, signature);
  says: the signer of a contribution is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  file: contracts/Crowdfunding.sol
  line: 108
  has: require(recoveredAddress == masterAddress, "Invalid Signer Address");
  says: contribute reverts unless the recovered signer is the stored master key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  file: contracts/Crowdfunding.sol
  lines:
  - 58
  - 60
  has: function changeMasterAddress(address newAddress) external onlyOwner {
  says: the owner replaces the master key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  fn: owner()(address)
  is: '0xcc65ee5c26b8c767ac3cfa821fe5a7e2a6f4bb90'
  says: the owner that can replace the master key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xcc65ee5c26b8c767ac3cfa821fe5a7e2a6f4bb90'
  is: 4
  says: the owner has sent 4 transactions
  for:
  - evidence-2
- id: master
  call: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  fn: masterAddress()(address)
  is: '0x7b306b341a3684aeecee868878f7b4a2d09a3698'
  says: the master key set at the block
  for:
  - notes
- id: master-code
  code: '0x7b306b341a3684aeecee868878f7b4a2d09a3698'
  is: empty
  says: the master key's account has no code at the block
  for:
  - notes
- id: deadline
  call: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  fn: deadline()(uint256)
  is: 0
  says: the deadline is 0 at the block
  for:
  - what
- id: deadline-check
  source: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  file: contracts/Crowdfunding.sol
  line: 94
  has: require(block.timestamp < deadline, "The Crowdfunding campaign is over.");
  says: contribute reverts once the deadline has passed
  for:
  - what
- id: deadline-set
  source: '0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f'
  file: contracts/Crowdfunding.sol
  lines:
  - 48
  - 51
  has: function changeDeadLine(uint256 newDeadLine) external onlyOwner {
  says: the owner can set a new deadline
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
- who: r-2aa4d817, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: contribute records a contribution only on the stored master key''s ECDSA signature;
    the live owner can replace it and reopen the closed deadline; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contribute requires ECDSA.recover to equal masterAddress (Crowdfunding.sol:81,108), changeMasterAddress (58-60) lets the owner replace it; deadline 0 makes the path dormant, as stated"
  claims: "19c91e746f34377570fad5bfe1f3dbffbf6b57206670436429c8e06286111455"
related: []
---

## What happens

This crowdfunding contract records a contribution only with an ECDSA signature from a master key the owner can replace. If that key's account takes real code, every contribution reverts; an EIP-7702 delegation keeps working. Its deadline is 0, so contributions revert until the owner sets one.

## Evidence

- [contribute](https://etherscan.io/address/0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f#code) recovers the signer with ECDSA and requires it to equal masterAddress.
- [changeMasterAddress](https://etherscan.io/address/0x2aa4d8170a1c805a22f837e0fe264a54a9c67d1f#code) lets the owner, an account with 4 transactions sent, replace the master key.

## Reviewer notes

### Mechanism

contribute (lines 85-118) checks startTime and deadline, then getSignedAddress (lines 68-83) builds an EIP-712 digest of amount, msg.sender and maxcontribute and recovers the signer with OpenZeppelin ECDSA.recover. Line 108 requires the recovered address to equal masterAddress; the ETH is then forwarded to collectorAddress. masterAddress is a storage variable that changeMasterAddress (lines 58-60, onlyOwner) replaces. At the block masterAddress is 0x7b306b341a3684aeecee868878f7b4a2d09a3698, an account without code that has sent no transaction; the owner is 0xcc65ee5c26b8c767ac3cfa821fe5a7e2a6f4bb90, an account without code with nonce 4, which deployed this contract at its nonce 0. deadline and startTime are 0, so line 94 reverts every contribution until the owner calls changeDeadLine.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a master key with code: contribute has none, it compares only the ECDSA-recovered address (lines 81 and 108).
- Ruled out: a direct contribution without a signature: receive() accepts ETH but does not record a contribution (lines 42-44); contribute always needs the signature.
- Ruled out: closed for good: deadline is 0 at the block, but changeDeadLine (lines 48-51) lets the owner, a live account, reopen it.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: proxies or copies: the dossier lists none, and the address holds 6,481 bytes of its own code with no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
