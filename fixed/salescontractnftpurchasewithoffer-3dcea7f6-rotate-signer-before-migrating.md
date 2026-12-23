---
id: salescontractnftpurchasewithoffer-3dcea7f6-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Offers cannot run at the block: no signer, rate or minter role. If the owner sets them, a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  name: SalesContractNftPurchaseWithOffer
  code: verified
  code_url: https://etherscan.io/address/0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSalesSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: src/SalesContractNft.sol
  line: 399
  has: address recoveredSigner = hash.recover(signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: src/SalesContractNft.sol
  line: 401
  has: return signer == recoveredSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: src/SalesContractNft.sol
  line: 338
  has: function setSalesSigner
  says: setSalesSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'src/SalesContractNft.sol'
  line: 385
  has: 'estTotal = estTotal * _exchangeRatePerOxcInUsd * 10 ** decimals() / getRateETH2USD();'
  says: 'the message purchaseWithOffer checks is built with the ETH/USD rate'
  for: [what, justification, notes]
- id: shut-condition-oracle
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'src/SalesContractNft.sol'
  lines: [122, 126]
  has: '(, int256 answer,, uint256 updatedAt,) = oracle.latestRoundData();'
  says: 'unless the fixed rate is switched on, the rate is read from the stored Chainlink address'
  for: [what, justification, notes]
- id: shut-condition-signer
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'src/SalesContractNft.sol'
  line: 393
  has: 'address signer = SalesSigner;'
  says: 'the signature is compared with the stored SalesSigner'
  for: [what, notes]
- id: shut-condition-recover
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: 'revert ECDSAInvalidSignature();'
  says: 'recover never returns the zero address: it reverts instead'
  for: [what, notes]
- id: shut-condition-minter
  source: '0x8741d5177fd068d31426a24fa3a9bd220f5766b5'
  file: 'src/NftMinter.sol'
  lines: [115, 117]
  has: 'onlyRole(MINTER_ROLE)'
  says: 'the NFT minter that purchaseWithOffer calls (line 472) mints only for a holder of MINTER_ROLE'
  for: [what, notes]
- id: shut-flag
  call: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  fn: 'getRateETH2USD()(uint256)'
  reverts: true
  says: 'the rate read reverts at the block: purchaseWithOffer is shut'
  for: [what, justification, evidence-3, notes]
- id: shut-flag-oracle
  storage: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  slot: 10
  is: '0x00000000000000000000015bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd00'
  says: 'the fixed rate is off and the Chainlink address is the owner''s account'
  for: [what, evidence-3, notes]
- id: shut-flag-signer
  storage: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  slot: 12
  is: 0
  says: 'no SalesSigner is set at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-minter
  call: '0x8741d5177fd068d31426a24fa3a9bd220f5766b5'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7']
  is: false
  says: 'the contract may not mint through the NFT minter at the block'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'src/SalesContractNft.sol'
  lines: [164, 166]
  has: '_addressChainlinkOracle = address_;'
  says: 'the owner can set the Chainlink address with setChainLinkOracle'
  for: [what, evidence-3, notes]
- id: shut-setter-fixed
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'src/SalesContractNft.sol'
  lines: [155, 156]
  has: 'function setuseexchangeRateETHUSDfixed(bool value) public onlyOwner { _useexchangeRateETHUSDfixed = value;'
  says: 'or switch to the fixed rate'
  for: [what, notes]
- id: shut-setter-signer
  source: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  file: 'src/SalesContractNft.sol'
  lines: [338, 341]
  has: 'SalesSigner = newSigner;'
  says: 'the owner can set a signer with setSalesSigner'
  for: [what, evidence-3, notes]
- id: shut-setter-minter
  call: '0x8741d5177fd068d31426a24fa3a9bd220f5766b5'
  from: '0x5bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000003dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  is: '0x'
  says: 'the owner can grant the contract MINTER_ROLE on the NFT minter (simulated grantRole succeeds)'
  for: [what, evidence-3, notes]
- id: shut-nft-mint
  call: '0x477f9a351db33a913bf0ba22c4e9a7051bed5e15'
  from: '0x8741d5177fd068d31426a24fa3a9bd220f5766b5'
  fn: 'safeMint(address,uint8,uint256)()'
  args: ['0x28c6c06298d514db089934071355e5743bf21d60', 3, 1000]
  is: []
  says: 'the NFT minter can still mint on the NFT contract (simulated)'
  for: [what, notes]
- id: shut-owner
  call: '0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7'
  fn: 'owner()(address)'
  is: '0x5bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd'
  says: 'the owner, who may call the three setters'
  for: [what, evidence-3, notes]
- id: shut-owner-admin
  call: '0x8741d5177fd068d31426a24fa3a9bd220f5766b5'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x5bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd']
  is: true
  says: 'the same account is an admin of the NFT minter'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0x5bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-owner-nonce
  nonce: '0x5bb4a199a22fa2fc7e8f0f6a0ea91a00d83a36dd'
  min: 1
  says: 'the owner has sent transactions'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature recovers via ECDSA (line 399) and compares to stored SalesSigner (line 401), no 1271 selector; owner-only setSalesSigner (line 338) rotates it, owner is a live EOA."
  claims: "198a713725fa23a428d98051d9b6c0bfb152695e100e21d1842cb1c71acb1b32"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (line 401) matches recover to stored SalesSigner, no 1271; unset signer, dead oracle and missing minter role are all reopenable by the live code-less owner"
  claims: "13014450676b5f227512e8ff537535b5808a1f0141aa69e2a8276ed4f3121e0c"
related: []
---

## What happens

purchaseWithOffer checks an ECDSA signature of a stored signer; at the block it is shut: no signer is set, the rate read reverts and it may not mint. The owner can fix all three; then a signer with real code breaks purchaseWithOffer. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSalesSigner](https://etherscan.io/address/0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7#code) changes the signer; only the owner can call it.
- At the block no signer is set, the rate source has no code and the contract lacks the minter role; the owner can fix them with [setChainLinkOracle](https://etherscan.io/address/0x3dcea7f6c7a5722bbc5f06a0ca17ec5b9bfb9fe7#code), setSalesSigner and grantRole.

## Reviewer notes

### Mechanism

verifySignature (src/SalesContractNft.sol, line 392) recovers a signer on line 399 and tests it on line 401 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSalesSigner (src/SalesContractNft.sol, line 338) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: purchaseWithOffer builds its message with getRateETH2USD (line 385), which reads latestRoundData from the stored Chainlink address (line 126); storage slot 10 holds the owner's account there with the fixed rate off, so the read reverts. SalesSigner (slot 12) is zero and recover never returns zero (ECDSA.sol line 167). The NFT minter's safeMintTs needs MINTER_ROLE (NftMinter.sol line 117), which the contract lacks. The owner, an account without code that has sent transactions and an admin of the NFT minter, can reopen it with setChainLinkOracle (line 164) or setuseexchangeRateETHUSDfixed (line 155), setSalesSigner (line 338) and grantRole (simulated, it succeeds); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
