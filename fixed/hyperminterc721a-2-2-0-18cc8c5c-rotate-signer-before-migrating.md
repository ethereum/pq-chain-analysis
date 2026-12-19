---
id: hyperminterc721a-2-2-0-18cc8c5c-rotate-signer-before-migrating
format: 2
title: Signed mints and transfers stop if the approval key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approval key's account moves to real code; the manager can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  name: HyperMintERC721A_2_2_0
  code: verified
  code_url: https://etherscan.io/address/0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173#code
  copies: 15
  family: 10754890688abe4b157fe91fdc286ced
  upgradeable: 'no'
  admin: '0xa7ada1475240eeeb74462567d5c99ff431e33b6c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the authorisation address with setAddresses before the account that holds that key moves to real
  code.
evidence_level: source
checks:
- id: recover-buy
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 290
  - 292
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress ) revert NotAuthorised();
  says: buyAuthorised reverts unless the recovered signer is the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: recover-transfer
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 396
  - 398
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress ) revert NotAuthorised();
  says: transferAuthorised reverts unless the recovered signer is the stored authorisation address
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 branch
  for:
  - what
- id: setter-sig
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 205
  - 207
  has: function setAddresses(Addresses calldata _addresses) external onlyContractManager
  says: only the contract manager can call setAddresses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  line: 219
  has: addresses = _addresses;
  says: setAddresses overwrites the stored addresses, the authorisation address among them
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authoriser
  call: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  fn: addresses()(address,address,address,address,address,address,address)
  is:
  - '0xa7ada1475240eeeb74462567d5c99ff431e33b6c'
  - '0xa7ada1475240eeeb74462567d5c99ff431e33b6c'
  - '0x736faa441c8827e641a59d202a092222e175c3d4'
  - '0x0000000000000000000000000000000000000000'
  - '0x62d516276381042016b38b65c89c05ea59ccb13b'
  - '0x8c6a0fb32dd1d81c78dc51ac23553000cf2e8a94'
  - '0x2a8c38b7a1e645d8902123945b23b2139cd0fa4c'
  says: the stored authorisation address is 0x736f...c3d4, set and not zero
  for:
  - what
- id: authoriser-code
  code: '0x736faa441c8827e641a59d202a092222e175c3d4'
  is: empty
  says: the authorisation address has no code, so its signatures count today
  for:
  - notes
- id: manager
  call: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  fn: contractManager()(address)
  is: '0x0c30a6ecaa456c4447fcc26ee3ebcf9d1b1129cd'
  says: the contract manager is 0x0c30...29cd
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager-code
  code: '0x0c30a6ecaa456c4447fcc26ee3ebcf9d1b1129cd'
  is: empty
  says: the manager is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: manager-nonce
  nonce: '0x0c30a6ecaa456c4447fcc26ee3ebcf9d1b1129cd'
  is: 4
  says: the manager has sent four transactions, a live key
  for:
  - evidence-2
- id: config
  call: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  fn: generalConfig()(string,string,string,string,bool,bool,bool,uint256,uint256,uint256,uint256)
  is:
  - Transmutation of Self
  - ELAB22
  - https://api.hypermint.com/metadata/e2e322db-1cda-41df-83f6-42fa3ef6f66b
  - https://api.hypermint.com/metadata/e2e322db-1cda-41df-83f6-42fa3ef6f66b/
  - false
  - true
  - true
  - 0
  - 0
  - 0
  - 1000
  says: allowBuy is false, allowPublicTransfer is true, publicSaleDate is 0
  for:
  - what
- id: buy-guard
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  line: 415
  has: if (!generalConfig.allowBuy) revert BuyDisabled();
  says: signed purchases revert while allowBuy is false
  for:
  - what
- id: transfer-guard
  source: '0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 430
  - 438
  has: if (!generalConfig.allowPublicTransfer) revert TransfersDisabled();
  says: the signed transfer only bypasses the public-transfer switch, which is on
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18cc8c5c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HyperMintERC721A 2.2.0 (verified): signed purchases and signed transfers compare a plain ecrecover
    result with the stored authorisation address, with no ERC-1271 path; the contract manager, an account without
    code that has sent transactions, replaces it with setAddresses. An authorisation key that takes real code stops
    those paths until replaced: PQ-17, INFORMATIONAL (was LOW), liveness. Dormant at the block: allowBuy is false
    and publicSaleDate is 0, so no purchase goes through, but the manager can reopen sales; public transfers are
    on. whose and project left empty. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAuthorised and transferAuthorised revert unless ECDSA.recover equals addresses.authorisationAddress (lines 290-292, 396-398); the manager can replace it via setAddresses"
  claims: "28338046bf8f9c4e869e752277d28fdcf5da14c2e5d13c26f6759a0298e84982"
related: []
---

## What happens

This NFT collection accepts signed purchases and transfers when the signature recovers to its stored authorisation address. If that account takes real code, they stop counting until the manager stores a new key; a delegation keeps working. Signed purchases are off now; public transfers are open.

## Evidence

- [buyAuthorised and transferAuthorised](https://etherscan.io/address/0x18cc8c5cb7296acc3a1fe27d7154dd52df97b173#code) compare the ECDSA signer with the stored authorisation address.
- The [contract manager](https://etherscan.io/address/0x0c30a6ecaa456c4447fcc26ee3ebcf9d1b1129cd), an account without code, can replace that address with setAddresses.

## Reviewer notes

### Mechanism

buyAuthorised (lines 268-300) and transferAuthorised (lines 374-401) hash the call's parameters with this address and the caller, recover the signer with OpenZeppelin ECDSA (ecrecover, no ERC-1271 branch) and revert NotAuthorised unless it equals addresses.authorisationAddress. setAddresses (lines 205-220, onlyContractManager) overwrites the whole Addresses struct, keeping only the recovery address fixed. At the block the authorisation address 0x736f...c3d4 has no code and has sent no transaction; who holds its key is not shown on chain. The manager 0x0c30...29cd has no code and nonce 4; the recovery address 0xa7ad...3b6c (also the owner) has no code and can take the manager role with recoverContract. allowBuy is false, so buyAuthorised reverts BuyDisabled until the manager calls setAllowBuy(true). transferAuthorised only lets an owner or approved caller skip the allowPublicTransfer flag, which is true at the block, so a lost signature changes nothing for transfers today. One token is minted.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the OpenZeppelin ECDSA recover used here calls ecrecover only (ECDSA.sol line 169).
- Ruled out: a path closed for good: buyAuthorised is off (allowBuy false) but the manager, an account without code, can turn it on with setAllowBuy; transferAuthorised has no such switch.
- Ruled out: a direct path for the approver: buy() is the unsigned path and needs publicSaleDate, which is 0, so the public sale is closed; the manager can set it with setDates.
- Ruled out: an unused implementation: the address is a standalone deployment, not a proxy, with its own configuration and one minted token.
- Ruled out: the value: the family's 180 USD sits at 0x22b757dca42dbb1bfc02105f3818e372dc66845f, another copy; this address holds nothing.
- Ruled out: the tx.origin gate on both signed functions is a separate matter and not filed on its own; the 14 other copies were not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
