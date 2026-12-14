---
id: naftydolls-d589202a-rotate-signer-before-migrating
format: 2
title: NaftyDolls presale key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The closed presale breaks only if its key moves to real code; the owner, a live key, can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  name: NaftyDolls
  code: verified
  code_url: https://etherscan.io/address/0xd589202a03e4e29bd7414751866ba7f140e0fb68#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the presale key with setPresaleAddress before reopening the presale if that key's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  file: NaftyDolls.sol
  lines:
  - 1473
  - 1481
  has: address signer = messageHash.toEthSignedMessageHash().recover(_s);
  says: validateSignature recovers the signer of (contract, caller) with ECDSA and compares it with the given address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  file: NaftyDolls.sol
  line: 290
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: presale-gate
  source: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  file: NaftyDolls.sol
  lines:
  - 1554
  - 1564
  has: presaleAddress,
  says: presaleMint requires the Presale phase and a signature from presaleAddress
  for:
  - evidence-1
  - justification
  - what
- id: key
  storage: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  slot: '0x10'
  is: '0x0000000000000000000000000d9555eea2835ee438219374dd97f0cbe51bf0bc'
  says: the stored presale key
  for:
  - what
- id: key-eoa
  code: '0x0d9555eea2835ee438219374dd97f0cbe51bf0bc'
  is: empty
  says: the presale key has no code
  for:
  - what
- id: workflow
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  fn: workflow()(uint8)
  is: 2
  says: the phase is Sale, so the presale is closed at the block
  for:
  - justification
  - what
- id: supply
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  fn: currentSupply()(uint256)
  is: 6969
  says: 6,969 NFTs have been minted
  for:
  - what
- id: max
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  fn: maxSupply()(uint256)
  is: 6969
  says: the maximum supply is 6,969
  for:
  - what
- id: setter
  source: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  file: NaftyDolls.sol
  lines:
  - 1706
  - 1708
  has: presaleAddress = _newAddress;
  says: setPresaleAddress lets the owner replace the presale key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setup
  source: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  file: NaftyDolls.sol
  lines:
  - 1660
  - 1661
  has: workflow = WorkflowStatus.Presale;
  says: setUpPresale lets the owner reopen the presale
  for:
  - action
  - what
- id: owner
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  fn: owner()(address)
  is: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  min: 95
  says: the owner key has sent transactions
  for:
  - what
- id: owner-set
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  from: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  data: '0xbdb9f28d0000000000000000000000000d9555eea2835ee438219374dd97f0cbe51bf0bc'
  is: 0x
  says: setPresaleAddress called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-presale
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  from: '0xe15f465a129e9b7e26fc1e4e71a13d118c10ce33'
  data: '0x15c316fc'
  is: 0x
  says: setUpPresale called by the owner succeeds at the block
  for:
  - action
  - what
- id: not-owner
  call: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  from: '0x0000000000000000000000000000000000000001'
  data: '0xbdb9f28d0000000000000000000000000d9555eea2835ee438219374dd97f0cbe51bf0bc'
  reverts_with: 'Ownable: caller is not the owner'
  says: setPresaleAddress from any other address reverts
  for:
  - what
- id: free-cap
  source: '0xd589202a03e4e29bd7414751866ba7f140e0fb68'
  file: NaftyDolls.sol
  line: 1531
  has: supply + _amount <= maxSupply
  says: freeMint cannot mint past maxSupply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d589202a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NaftyDolls: presaleMint needs the stored presale key''s ECDSA signature; the presale is closed,
    and the owner (a live account) can reopen it and setPresaleAddress. presaleMint checks only MAX_PRESALE (833
    of 1,000 used), not maxSupply, so it can still mint. The free mint''s fixed key is closed for good (maxSupply
    reached, no setter). PQ-17 notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires the stored presale key; presale closed; owner without code can setPresaleAddress; checks pass"
  claims: "be2b2d39a85b165d6c3a237330dd4ce0411932258ca7eaebc6bd61e6bab3deff"
related: []
---

## What happens

NaftyDolls has minted all 6,969 NFTs. Its presale, closed at the block, mints only for a signature from a stored presale key. The owner, an account without code, can reopen it and replace the key. If that key's account moves to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0xd589202a03e4e29bd7414751866ba7f140e0fb68#code) recovers the buyer's signature with ECDSA and requires the stored presale key.
- [setPresaleAddress](https://etherscan.io/address/0xd589202a03e4e29bd7414751866ba7f140e0fb68#code) lets the owner replace the presale key.

## Reviewer notes

### Mechanism

presaleMint (lines 1549-1591) requires workflow == Presale (line 1555), then validateSignature(presaleAddress, signature) (lines 1559-1564). validateSignature (lines 1473-1485) hashes this contract's address and msg.sender, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, line 290) and compares it with the stored presaleAddress (slot 16, 0x0d9555ee..., an account without code). setPresaleAddress (lines 1706-1709, onlyOwner) replaces it; setUpPresale (lines 1660-1662, onlyOwner) reopens the presale. At the block workflow is Sale (2), currentSupply equals maxSupply (6,969), presaleCount is 833 of MAX_PRESALE 1,000. presaleMint does not check maxSupply, so the owner can still reopen a presale that mints. The owner is an account without code with 95 transactions; calls of setPresaleAddress and setUpPresale from it succeed at the block, and from another address revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: validateSignature only compares the ecrecover result with the stored address.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: the free mint path (freeMint, signed by a key fixed in the code with no setter): it requires supply + amount <= maxSupply (line 1531), currentSupply already equals maxSupply and no function raises maxSupply, so it can mint nothing; no separate notice for it.
- Ruled out: a closed presale for good: the owner, a live key, can call setUpPresale, and presaleMint has no maxSupply check.
- Ruled out: a key already with real code: the presale key has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
