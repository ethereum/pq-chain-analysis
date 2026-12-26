---
id: mintrich20nftcontract-0c0c75cc-fixed-signer
format: 2
title: MintRich token's reward fees lock if its fixed rewards signer takes real code
status: confirmed
severity: CRITICAL
justification: Claimers submit a signature of a key fixed in the code and cannot make its account vouch; the clone is
  fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  name: MintRich20NFTContract
  project: mintrich
  code: verified
  code_url: https://etherscan.io/address/0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7#code
  proxy_of: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  copies: 25
  family: f156689abcea35e180b070976a99163a
  upgradeable: 'no'
value:
  usd: 578
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
unfixed: third-party
action: Pay out pending reward fees before the rewards signer's account takes real code; an EIP-7702 delegation keeps
  working.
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
- id: clone
  code: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone with a fixed implementation
  for:
  - justification
  - what
- id: closed
  call: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  fn: salePhase()(uint8)
  is: '1'
  says: the sale is CLOSED
  for:
  - what
- id: sellgate
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  line: 42
  has: require(salePhase == SalePhase.PUBLIC, "Public sale ended");
  says: buy and sell stop once the sale is closed
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  is: '320137066880418211'
  says: the contract holds 0.32 ETH
  for:
  - what
- id: pool
  call: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  fn: totalFees()(uint256)
  is: '341736750831884209'
  says: fees collected; minus claimedFees 0.0216 ETH this equals the balance
  for:
  - what
  - whose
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
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0c0c75cc, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintRich20 NFT clone, sale closed: its 0.32 ETH of fees leave only through reward claims signed
    by the constant REWARDS_SIGNER, so they lock if that key''s account takes real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection (claims also pass through a live router, which changes nothing).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewards (232-256) checks the constant REWARDS_SIGNER and the router's claimAllRewards lets any claimer send, so claimers cannot make the key vouch; third-party per the 2026-12-19 ruling"
  claims: "8cc0c2567c3f03b2e24b2f872948dc31ecb94c409f48e776ef4254158299854c"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "baa549b936cc74a9e1aaff6f3ca0ebe0d8c800489a133fe01213619004ec24dd"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and header facts re-ran ok, no other card covers this issue; the admin spends only saleBalance, not the fee pool, and the signer is a constant: CRITICAL by R3/R4."
  claims: "baa549b936cc74a9e1aaff6f3ca0ebe0d8c800489a133fe01213619004ec24dd"
related: []
---

## What happens

This MintRich token's sale is closed and it holds 0.32 ETH of trading fees. A claimer takes a share through the router with a signature of one key fixed in the code. If that key's account takes real code, claims fail: only its own code can vouch, and the claimer sends the claim.

## Evidence

- [claimRewards](https://etherscan.io/address/0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7#code) requires the recovered signer to equal the constant REWARDS_SIGNER before sending fees.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x8daaebb5. claimRewards (MintRich20NFTContract.sol 232-256), callable only by the router 0x6441d367, recovers an EIP-712 signature with ECDSA.recover and requires it to equal REWARDS_SIGNER, a constant (MintRichCommonStorage.sol 23), then pays claimer up to totalFees - claimedFees by sendValue (all gas). The router 0x6441d367 (ERC-1967 proxy to the verified MintRichRewardsRouter 0xda63b27c) has claimAllRewards open to anyone, claiming for msg.sender with the signature it supplies (44-49). Under the amended EIP-8151 the claimer sends the transaction and loses if the check fails; warming the signer (3,000 gas, not 5,900) does not make it pass, and only the signer's own code can vouch. At the block salePhase is CLOSED, so buy and sell (checkSalePhase) revert; processSaleClosed is admin-only and spends saleBalance(), not the fee pool. The ETH balance (0.32 ETH) matches totalFees - claimedFees to within a few thousand wei, so it is the reward fee pool.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: ECDSA.recover only (line 265).
- Ruled out: a setter or upgrade for REWARDS_SIGNER: it is a constant in a fixed clone; the router's upgrade cannot change the clone's check.
- Ruled out: the ERC-20 permit: holders can approve directly, a separate shortcut, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
