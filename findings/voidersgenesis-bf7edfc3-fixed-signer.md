---
id: voidersgenesis-bf7edfc3-fixed-signer
format: 2
title: Voiders Genesis presale stops if its fixed allowlist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  name: VoidersGenesis
  code: verified
  code_url: https://etherscan.io/address/0xbf7edfc329fa4587bd278733d76d07e691cac418#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7871c92a3ae64ce419a6acaa062af3e5693d0298'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the allowlist signer's account free of real code while any presale may run, or deploy a new contract
  with a replaceable signer.
evidence_level: source
checks:
- id: recover
  source: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  file: contracts/VoidersGenesis.sol
  lines:
  - 67
  - 71
  has: .recover(signature) == whitelistChecker,
  says: presaleMint recovers the buyer's signature with ECDSA and requires it to equal whitelistChecker
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: immutable
  source: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  file: contracts/VoidersGenesis.sol
  line: 19
  has: address public immutable whitelistChecker;
  says: the signer is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter
  source: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  file: contracts/VoidersGenesis.sol
  line: 50
  has: whitelistChecker = _whitelistChecker;
  says: the signer is only assigned in the constructor
  for:
  - action
- id: wlcode
  code: '0x91e286f402dfdf70eef593b493552ace6e8186b8'
  says: the allowlist signer has no code at the block
  is: empty
  for:
  - justification
- id: end
  call: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  says: the presale window ended on 2022-11-20
  fn: presaleEndTime()(uint128)
  is: 1668967200
  for:
  - justification
  - what
- id: supply
  call: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  says: only the 53 tokens minted at deployment exist
  fn: totalSupply()(uint256)
  is: 53
  for:
  - what
- id: reopen
  source: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  file: contracts/VoidersGenesis.sol
  lines:
  - 90
  - 96
  has: function changePresaleTime(uint128 _newStartTime, uint128 _newEndTime) external onlyOwner {
  says: the owner can set a new presale window
  for:
  - justification
  - what
- id: owner
  code: '0x7871c92a3ae64ce419a6acaa062af3e5693d0298'
  says: the owner is an account without code at the block
  is: empty
  for:
  - justification
  - what
- id: who-sends
  source: '0xbf7edfc329fa4587bd278733d76d07e691cac418'
  file: 'contracts/VoidersGenesis.sol'
  line: 68
  has: 'keccak256(abi.encodePacked(msg.sender))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-bf7edfc3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VoidersGenesis (verified): the presale mint accepts only a signature from a signer fixed at deployment.
    Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer must move its account to code). Dormant:
    the 2022 presale sold nothing; the owner (no code, live) can reopen it with changePresaleTime; holds no ETH.
    Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires recovery to equal immutable whitelistChecker (VoidersGenesis.sol:19,50,67-71); owner can reopen presale via changePresaleTime"
  claims: "b7bffd6946cccd7b320efde9d007640474485e2b30ac14ca971e3947797fa7c1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "70b1453464b2fe1edd221a4477d758d443fafc5164b12291346c086de426174b"
related: []
---

## What happens

The presale mint accepts a buyer only with an ECDSA signature from a signer fixed at deployment. If that signer's account takes real code, no buyer can mint in a presale. The presale ended in November 2022 with no sale minted; the owner can set a new presale. Minters can't make the key vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0xbf7edfc329fa4587bd278733d76d07e691cac418#code) requires the recovered address to equal the immutable whitelistChecker.

## Reviewer notes

### Mechanism

presaleMint (VoidersGenesis.sol, lines 66-85) hashes msg.sender, recovers the signature with ECDSA and requires it to equal whitelistChecker, an immutable set in the constructor (line 50) with no setter. It then requires the presale window and 0.25 ETH and mints one token. The window ended at 1668967200 (2022-11-20); totalSupply is 53, the 53 tokens minted in the constructor, so no presale mint happened. changePresaleTime (lines 90-97, onlyOwner) can set a new window, and the owner is an account without code at the block. ownerMintForSell (lines 136-143) lets the owner mint the rest of the 888 after the window without any signature. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: presaleMint compares the recovered address only (lines 67-72).
- Ruled out: a closed path: the owner 0x7871c92a3ae64ce419a6acaa062af3e5693d0298 has no code and can call changePresaleTime to reopen the presale.
- Ruled out: locked funds: the contract holds no ETH at the block, and the owner mints the remaining supply without a signature (ownerMintForSell).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
