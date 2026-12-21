---
id: chillbears-c7b76846-rotate-signer-before-migrating
format: 2
title: ChillBears mint passes stop working if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a reopened presale breaks, and only once the owner moves to real code; ownership can move first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  name: ChillBears
  code: verified
  code_url: https://etherscan.io/address/0xc7b76846de3db54db45c8b5debcabff4b0834f78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0c2b14e62251c7d154c15166bde72f540bd85a0f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Transfer ownership to a key that signs mint passes before moving the owner account to real code, if a presale
  reopens.
evidence_level: source
checks:
- id: wl
  source: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  file: ChillBears.sol
  lines:
  - 1074
  - 1079
  has: ) == owner();
  says: _isWhitelisted recovers the presale pass with ECDSA and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: og
  source: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  file: ChillBears.sol
  lines:
  - 1067
  - 1072
  has: abi.encodePacked(_wallet, "OG")
  says: _isOG recovers the OG pass with ECDSA and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  file: ChillBears.sol
  lines:
  - 64
  - 67
  has: function transferOwnership(address newOwner) external virtual onlyOwner
  says: the owner can hand ownership, and so the pass key, to another address
  for:
  - action
  - evidence-2
  - justification
- id: setsupply
  source: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  file: ChillBears.sol
  lines:
  - 980
  - 985
  has: function setPreMintSupply(uint supply) external onlyOwner
  says: the owner can set a new presale supply
  for:
  - what
- id: toggle
  source: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  file: ChillBears.sol
  lines:
  - 1122
  - 1124
  has: _onlyWhitelist = !_onlyWhitelist;
  says: the owner can switch the presale on
  for:
  - what
- id: withdraw
  source: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  file: ChillBears.sol
  lines:
  - 1113
  - 1116
  has: 'payable(msg.sender).call{value: address(this).balance, gas: 2600}'
  says: the sale's ETH goes to the owner
  for:
  - whose
- id: owner
  call: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  fn: owner()(address)
  is: '0x0c2b14e62251c7d154c15166bde72f540bd85a0f'
  says: the owner whose signature the passes need
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x0c2b14e62251c7d154c15166bde72f540bd85a0f'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x0c2b14e62251c7d154c15166bde72f540bd85a0f'
  min: 54
  says: the owner has sent transactions
  for:
  - notes
- id: status
  call: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  fn: getSalesStatus()(bool,bool,bool)
  is:
  - false
  - false
  - false
  says: the OG sale, the presale and the public sale are all off
  for:
  - justification
  - what
- id: supply
  call: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  fn: getMintingInfo()(uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - 0
  - 0
  - 60000000000000000
  - 60000000000000000
  - 60000000000000000
  - 750
  says: the presale and public supplies left are zero
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: no1271
  bytecode: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271s
  bytecode: '0xc7b76846de3db54db45c8b5debcabff4b0834f78'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7b76846, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ChillBears: presale and OG mint passes must be ECDSA-signed by owner() (no ERC-1271); the owner,
    a plain account, can hand the role over with transferOwnership. Mint dormant (sales off, supplies 0), reopenable
    by the owner. PQ-17, INFORMATIONAL, impact liveness (withdraw''s fixed 2,600 gas is not the owner''s only exit:
    transferOwnership needs no signature, and the contract holds 0 ETH). Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isWhitelisted and _isOG compare the ECDSA recovery with owner() (ChillBears.sol:1067-1079); sales off and supplies zero at the block, reopenable by setPreMintSupply/togglePresale"
  claims: "38bdcc9d05d7637fd3fcd6cd523481373d71773f044dedd4c64d1bc39de53d91"
related: []
---

## What happens

Presale and OG mints need a pass signed with ECDSA by the owner. All sales are closed and both supplies are zero, but the owner can reopen them. If the owner moves its account to real code, its passes stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xc7b76846de3db54db45c8b5debcabff4b0834f78#code) recovers each mint pass with ECDSA and requires the owner's address.
- The [owner](https://etherscan.io/address/0x0c2b14e62251c7d154c15166bde72f540bd85a0f) is a plain account and can hand ownership to a new key.

## Reviewer notes

### Mechanism

preMint (lines 1040-1048) requires _onlyWhitelist and _isWhitelisted, which recovers the pass for the caller with ECDSA and compares it with owner() (lines 1074-1079). ogMint goes through _ogMint and _isOG, the same check on (caller, 'OG') (lines 1062-1072). mintFunc requires the sale supply to be above zero. At the block getSalesStatus is (false, false, false), _preMintSupply and _publicSaleSupply are 0 and totalSupply is 5556. The owner can reopen the presale with setPreMintSupply (sum of supplies at most 5555) and togglePresale, and can hand ownership over with transferOwnership. The owner is an account without code with nonce 54.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the source has none, and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: path closed for good: the sales are off and supplies zero, but the live owner can reopen them with setPreMintSupply and togglePresale, so the path is dormant, not closed.
- Ruled out: a direct path for the owner: mintFromReserve requires totalSupply < 1 and is closed; the public mint needs no pass but is a different sale, not a whitelist the owner can grant without signing.
- Ruled out: something breaking with nobody migrating: the recovery uses Solidity's ecrecover with all gas, and no real recovery by this address is in the dossier after block 14,526,784.
- Ruled out: withdraw sends the balance to the owner with 2,600 gas; an owner with real code may not accept it, but the contract holds 0 ETH at the block, and ownership can move first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
