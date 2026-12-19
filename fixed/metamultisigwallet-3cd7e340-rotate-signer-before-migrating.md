---
id: metamultisigwallet-3cd7e340-rotate-signer-before-migrating
format: 2
title: Multisig wallet refuses owners whose accounts take real code until replaced
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves its account to real code, and the wallet can replace that owner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  name: MetaMultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before an owner moves its account to real code, add a new key with addSigner and drop the old one with removeSigner.
evidence_level: source
checks:
- id: caller
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: contracts/MetaMultiSigWallet.sol
  line: 150
  has: require(isOwner[msg.sender] == true, "Sender is not owner");
  says: only an owner can call executeTransaction
  for:
  - what
  - whose
- id: recover
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: contracts/MetaMultiSigWallet.sol
  line: 202
  has: return _hash.toEthSignedMessageHash().recover(_signature);
  says: each signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: contracts/MetaMultiSigWallet.sol
  lines:
  - 164
  - 173
  has: if (isOwner[recoveredAddress] == true) {
  says: recovered owners are counted and the count must reach signaturesRequired
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ozver
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts v4.4.1
  says: the ECDSA library is OpenZeppelin 4.4.1, with no ERC-1271 check
  for:
  - what
- id: add
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: contracts/MetaMultiSigWallet.sol
  lines:
  - 86
  - 101
  has: isOwner[newSigner] = true;
  says: addSigner adds an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: contracts/MetaMultiSigWallet.sol
  lines:
  - 103
  - 114
  has: isOwner[oldSigner] = false;
  says: removeSigner removes an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfonly
  source: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  file: contracts/MetaMultiSigWallet.sol
  line: 77
  has: require(msg.sender == address(this), "Not self");
  says: owner changes run only as a call from the wallet itself
  for:
  - action
  - evidence-2
  - what
- id: owners3
  call: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  fn: numberOfOwners()(uint256)
  is: 3
  says: the wallet has three owners
  for:
  - what
  - whose
- id: req1
  call: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  fn: signaturesRequired()(uint256)
  is: 1
  says: one owner signature is required
  for:
  - what
- id: wnonce
  call: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  fn: nonce()(uint256)
  is: 0
  says: the wallet has never executed a call
  for:
  - notes
- id: o0
  call: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0xb7de865f28abdfa413933c2605f56ced7d53a423'
  says: first owner
  for:
  - notes
- id: o1
  call: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0xc1470707ed388697a15b9b9f1f5f4cc882e28a45'
  says: second owner
  for:
  - notes
- id: o2
  call: '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0x07d503a5eada1d5741307ce085f5ecb8d950558f'
  says: third owner
  for:
  - notes
- id: c0
  code: '0xb7de865f28abdfa413933c2605f56ced7d53a423'
  is: empty
  says: the first owner has no code
  for:
  - notes
- id: c1
  code: '0xc1470707ed388697a15b9b9f1f5f4cc882e28a45'
  is: empty
  says: the second owner has no code
  for:
  - notes
- id: c2
  code: '0x07d503a5eada1d5741307ce085f5ecb8d950558f'
  is: empty
  says: the third owner has no code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8'
  is: 17825972439614624
  says: the wallet holds about 0.0178 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cd7e340, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaMultiSigWallet owners: OZ 4.4.1 ECDSA only, wallet can add and remove owners; PQ-17 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. MetaMultiSigWallet owners: OZ 4.4.1 ECDSA only, wallet can add and remove owners; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "309d79676ebf405c85742b2b0e6f7fea61e12ce914f40965eb1e77f449a41d86"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet runs a call only when one of its three owners sends it with enough ECDSA owner signatures; one is required today. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. The wallet itself can add or remove owners.

## Evidence

- [executeTransaction](https://etherscan.io/address/0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8#code) recovers each signature with ECDSA and counts the stored owners among them.
- [addSigner and removeSigner](https://etherscan.io/address/0x3cd7e340ff8ab0642ffe9554dbce401996c85ee8#code) change the owners, only through a call the owners sign.

## Reviewer notes

### Mechanism

executeTransaction (lines 143-194) requires the caller to be an owner (line 150), hashes the call with the wallet address, chainId and nonce, and recovers each signature through recover (line 202), which uses OpenZeppelin 4.4.1 ECDSA on the eth-signed hash. Recovered addresses must be strictly ascending; each one with isOwner set counts, and the count must reach signaturesRequired (lines 164-173). There is no ERC-1271 path. Under EIP-8151 a signature of an owner whose account has real code recovers nothing, and OpenZeppelin's recover reverts, so that owner's signature cannot be used; the others still can. At the block the wallet has three owners, all without code, signaturesRequired is 1, and its own nonce is 0: it has never executed a call. addSigner (lines 86-101) and removeSigner (lines 103-114) are onlySelf (line 77), so they run through executeTransaction with the owners' signatures. The wallet's ETH leaves only through executeTransaction; if every owner moved to real code unprepared, it would lock.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: recover (line 202) is OpenZeppelin 4.4.1 ECDSA only, with no code check.
- Ruled out: a direct approval instead of a signature: the caller check (line 150) does not add to the signature count (lines 164-173), so no direct path replaces an owner's signature.
- Ruled out: an owner already with real code: the three owners have no code at the block.
- Ruled out: proxies or copies: the dossier lists no copies, proxies or dependents for this code.
- Ruled out: a failure with nobody migrating: recover is a library call with no fixed gas amount; there are no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
