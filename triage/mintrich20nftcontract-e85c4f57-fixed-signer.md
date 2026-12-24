---
id: mintrich20nftcontract-e85c4f57-fixed-signer
format: 2
title: MintRich token's reward fees lock if its fixed rewards signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Claimers submit a signature of a key fixed in the code and cannot make its account vouch; the clone is fixed.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xe85c4f574d1db7947e0df640210ae8dee9bacdb9"
  name: "MintRich20NFTContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe85c4f574d1db7947e0df640210ae8dee9bacdb9#code
  proxy_of: "0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 396
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Pay out pending reward fees before the rewards signer's account takes real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: ecr
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  line: 242
  has: require(_verfySigner(recipient, totalRewards, _v, _r, _s) == REWARDS_SIGNER, "Invalid signer");
  says: a claim needs the recovered signer to equal REWARDS_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  lines:
  - 248
  - 255
  has: recipient.sendValue(toClaim);
  says: a valid claim sends the claimer's share of the unclaimed fees
  for:
  - action
  - evidence-1
  - what
  - whose
- id: signer
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRichCommonStorage.sol
  line: 23
  has: address internal constant REWARDS_SIGNER = 0xD23430aA3546c245c03eC1d3a2ab5D80CD98607E;
  says: the rewards signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0xd23430aa3546c245c03ec1d3a2ab5d80cd98607e'
  is: empty
  says: the rewards signer is an ordinary key at the block
  for:
  - action
- id: sellgate
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  line: 42
  has: require(salePhase == SalePhase.PUBLIC, "Public sale ended");
  says: buy and sell stop once the sale is closed
  for:
  - what
- id: routergate
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  line: 239
  has: require(msg.sender == ROUTER_ADDRESS, "Invalid caller");
  says: only the router may call claimRewards
  for:
  - what
- id: router
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRichCommonStorage.sol
  line: 84
  has: address internal constant ROUTER_ADDRESS = 0x6441D3675d4D04722A1e8D512B7863Da85b88294;
  says: the router is a constant
  for:
  - notes
- id: routerimpl
  storage: '0x6441d3675d4d04722a1e8d512b7863da85b88294'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000da63b27cb5ff2cbbbf8779e9e8c9a83be4b3de2e'
  says: the router proxy runs MintRichRewardsRouter 0xda63b27c at the block
  for:
  - notes
- id: routerclaim
  source: '0xda63b27cb5ff2cbbbf8779e9e8c9a83be4b3de2e'
  file: src/router/MintRichRewardsRouter.sol
  lines:
  - 44
  - 49
  has: CLAIM_REWARDS_SELECTOR, msg.sender, claimInfo.totalRewards,
  says: anyone calls claimAllRewards, which claims for the caller with the signature the caller supplies
  for:
  - justification
  - what
- id: clone
  bytecode: '0xe85c4f574d1db7947e0df640210ae8dee9bacdb9'
  has: 363d3d373d3d3d363d738daaebb56a513bf51b87749a69f8a9fe8c5a34f7
  says: the address is an EIP-1167 clone of 0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7, fixed in its code
  for:
  - evidence-2
  - justification
  - what
- id: phase
  call: '0xe85c4f574d1db7947e0df640210ae8dee9bacdb9'
  fn: salePhase()(uint8)
  is: '0'
  says: the sale is PUBLIC
  for:
  - what
- id: pool
  call: '0xe85c4f574d1db7947e0df640210ae8dee9bacdb9'
  fn: totalFees()(uint256)
  is: '103431867775430882'
  says: reward fees collected
  for:
  - what
  - evidence-2
- id: claimed
  call: '0xe85c4f574d1db7947e0df640210ae8dee9bacdb9'
  fn: claimedFees()(uint256)
  is: '5229432876021100'
  says: reward fees already claimed
  for:
  - what
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe85c4f574d1db7947e0df640210ae8dee9bacdb9'
  is: '261234046215724431'
  says: the contract holds 0.2612 ETH
  for:
  - what
  - evidence-2
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- mintrich20nftcontract-0c0c75cc-fixed-signer
---

## What happens

This MintRich token's sale is open, and 0.0982 ETH of its trading fees wait to be claimed. A claimer takes a share through the router with a signature of one key fixed in the code. If that key's account takes real code, claims fail: only its own code can vouch, and the claimer sends the claim.

## Evidence

- [claimRewards](https://etherscan.io/address/0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7#code) requires the recovered signer to equal the constant REWARDS_SIGNER before sending fees.
- [This clone](https://etherscan.io/address/0xe85c4f574d1db7947e0df640210ae8dee9bacdb9) runs that code; it holds 0.2612 ETH, and 0.0982 ETH of its collected fees are unclaimed.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7, the code of the card mintrich20nftcontract-0c0c75cc-fixed-signer. claimRewards, callable only by the constant router 0x6441d367, recovers an EIP-712 signature with ECDSA.recover and requires the constant REWARDS_SIGNER (0xd23430aa, no code), then pays the claimer up to totalFees - claimedFees by sendValue. The router's claimAllRewards claims for msg.sender with the signature it supplies. The claimer sends the transaction and loses if the check fails; only the signer's own code could vouch, and nothing replaces a constant: unfixed third-party. At the block salePhase is 0, totalFees 103431867775430882, claimedFees 5229432876021100, balance 261234046215724431 wei.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Routescan for 0xe85c4f574d1db7947e0df640210ae8dee9bacdb9: verified, name MintRich20NFTContract
- Sourcify for 0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7: verified, name MintRich20NFTContract
- value at block 26,690,000: 0.26 ETH + 0 priced tokens = $396
- Not settled: whose the ETH is, as the balance does not match the unclaimed fees.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of mintrich20nftcontract-0c0c75cc-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
