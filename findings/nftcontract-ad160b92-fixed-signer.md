---
id: nftcontract-ad160b92-fixed-signer
format: 2
title: Presale mints stop if the fixed presale authority takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed authority's account takes real code, buyers lose presale mints; they cannot make it vouch
  or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  name: NFTContract
  code: verified
  code_url: https://etherscan.io/address/0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b6af8b8fbbec3126909c7367f60c118fe8a1fa8'
value:
  usd: 27
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new sale with a replaceable presale authority before the authority's account takes real code.
evidence_level: source
checks:
- id: authority-const
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/NFTContract.sol
  line: 42
  has: '0x09B49f49767f44908ccD4c1F9A154DE3b30066d3'
  says: the presale authority is the constant 0x09b49f49; no direct call replaces it
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: presale-mint
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/NFTContract.sol
  line: 168
  has: function presaleMint(
  says: presaleMint is the signed presale entry point the buyer sends
  for:
  - justification
  - notes
  - what
- id: recover
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/NFTContract.sol
  line: 188
  has: ).toEthSignedMessageHash().recover(signature)
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/NFTContract.sol
  line: 186
  has: _PRESALE_AUTHORITY != keccak256(
  says: the recovered signer must equal _PRESALE_AUTHORITY
  for:
  - evidence-1
  - justification
  - what
- id: conf
  call: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  fn: conf()(uint64,uint64,uint64,uint64,uint64,uint64,uint8,uint8,uint8,bool)
  is:
  - 1702818000
  - 1702823400
  - 1702827000
  - 15000000000000000
  - 15000000000000000
  - 16000000000000000
  - 2
  - 3
  - 5
  - true
  says: the sale is paused with a December 2023 presale window at the block
  for:
  - evidence-2
  - what
- id: set-conf
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/NFTContract.sol
  lines:
  - 84
  - 87
  has: _checkOwner();
  says: the owner can replace the sale configuration with setConf
  for:
  - action
  - evidence-2
  - what
- id: sale-mint
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/NFTContract.sol
  line: 221
  has: function saleMint(uint256 amount) external payable {
  says: saleMint is an unsigned public-sale entry point
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x09b49f49767f44908ccd4c1f9a154de3b30066d3'
  is: empty
  says: the authority account has no code at the block
  for:
  - what
- id: owner-live
  nonce: '0x1b6af8b8fbbec3126909c7367f60c118fe8a1fa8'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - notes
- id: no-1271
  selector: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  is: '12798699999450000'
  says: the contract holds about 0.0128 ETH of sale proceeds
  for:
  - whose
- id: callers-owner
  call: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  fn: callers(address)(bool)
  args:
  - '0x1b6af8b8fbbec3126909c7367f60c118fe8a1fa8'
  is: true
  says: the owner is a caller allowed to distribute sale proceeds
  for:
  - whose
- id: share
  source: '0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe'
  file: contracts/SharesDistributor.sol
  line: 60
  has: function shareETHSalesPart() external
  says: the owner can distribute the contract's ETH sale proceeds
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad160b92, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified NFTContract 0xad160b92, not a proxy, no upgrade. _PRESALE_AUTHORITY is the private constant
    0x09B49f49 (NFTContract.sol 41-42); presaleMint (168-213) requires keccak256(msg.sender,isPhase1).toEthSignedMessageHash().recover(signature)
    == _PRESALE_AUTHORITY (186-189) with solady ECDSA only, no ERC-1271. At the block conf() has a December 2023
    presale window and mintPaused true; the live owner 0x1b6af8b8 (nonce 10) can setConf to reopen it, and the unsigned
    saleMint (221) remains. Authority has no code and nonce 0; the caller submits the signature, so unfixed: third-party.
    PQ-17 INFORMATIONAL migration notice, liveness: presaleMint reverts if the authority takes real code; the contract
    holds about 0.0128 ETH and a priced token of sale proceeds, whose operator (owner is a caller and shareETHSalesPart
    distributes them). Refuter r-ad160b92 agreed; no correction. Draft written by the reader session (subagent quota
    unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show the constant presale authority, ECDSA-only recovery, and the owner-reopenable paused presale; PQ-17 fits and no duplicate."
  claims: "92e082280e8f62629483d1b212404908f906b68084c45949d98f716c4311bacb"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _PRESALE_AUTHORITY is a constant (NFTContract.sol:42) and presaleMint requires its ECDSA signature; buyers lose the mint, the authority does not, and no direct call replaces it."
  claims: "a30d3b7df0f80aba30c8f1d4c83f787ed3c2d642dd38a3ee516210a37ab9309c"
related: []
---

## What happens

This sale's presaleMint needs constant authority 0x09B49f49's ECDSA signature, never asking its account. The owner can reopen it. If the authority takes real code, buyers lose the mint; it does not, they cannot make it vouch, and no direct call replaces it. The unsigned saleMint works.

## Evidence

- [NFTContract.sol](https://etherscan.io/address/0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe#code) declares _PRESALE_AUTHORITY as a constant and presaleMint recovers each signature against it with ECDSA.
- [The sale](https://etherscan.io/address/0xad160b92e5c27ee2e0aa1c9ab0379230b01a0dbe#code) is paused and its presale window closed at the block; the owner can setConf to reopen it, and saleMint needs no signature.

## Reviewer notes

### Mechanism

NFTContract is not a proxy and has no upgrade selector. _PRESALE_AUTHORITY is a private constant 0x09B49f49767f44908ccD4c1F9A154DE3b30066d3 (NFTContract.sol 41-42). presaleMint (168-213) rejects when mintPaused is true or block.timestamp is outside [presale1Start, saleStart), then requires keccak256(abi.encodePacked(msg.sender, isPhase1)).toEthSignedMessageHash().recover(signature) to equal _PRESALE_AUTHORITY (186-189), using solady ECDSA (ecrecover). No ERC-1271 path. At block 26,438,999 conf() returns presale1Start 1702818000, presale2Start 1702823400, saleStart 1702827000 (December 2023), prices 0.015/0.015/0.016 ETH, max mints 2/3/5 and mintPaused true; the owner 0x1b6af8b8 (live EOA, nonce 10) can call setConf (84-90) to set new times and unpause. saleMint (221-253) needs no signature. The authority 0x09b49f49 has no code and nonce 0. The contract holds 0.0127987 ETH and a priced token; the owner is a caller and can run shareETHSalesPart (SharesDistributor.sol 60-77) to distribute sale proceeds. Amended text: the buyer sends presaleMint with the constant authority's signature and loses the mint when the authority's account takes real code; the authority does not lose and the buyer cannot make it vouch. The authority is a constant and no direct call replaces it: unfixed third-party. The unsigned saleMint remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source and bytecode have no isValidSignature path; solady ECDSA.recover is the only check.
- Ruled out: A key setter or direct call replacing the authority: _PRESALE_AUTHORITY is a constant in the code; only a new deployment replaces it.
- Ruled out: A direct unsigned presale path: presaleMint always recovers and compares the signature; saleMint is a separate public-sale function.
- Ruled out: The path is dormant but reopenable: mintPaused is true and the window ended in 2023, but the live owner can setConf to reopen it.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the buyer sends presaleMint and loses the mint; the constant authority has no setter and cannot be made to vouch.
