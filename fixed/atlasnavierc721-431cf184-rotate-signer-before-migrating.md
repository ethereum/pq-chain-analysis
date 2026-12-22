---
id: atlasnavierc721-431cf184-rotate-signer-before-migrating
format: 2
title: AtlasNavi NFT mints stop if the sale signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x431cf184fbf7d7575ae3e4eb22510498eda120a6'
  name: AtlasNaviERC721
  code: verified
  code_url: https://etherscan.io/address/0x1ff6138647c578d58328af034a8bea56270d17d7#code
  proxy_of: '0x1ff6138647c578d58328af034a8bea56270d17d7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x115c73da368dd2220af6e8ba77ce77159c951e63'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the owner call updateSignerAddress with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1ff6138647c578d58328af034a8bea56270d17d7'
  file: contracts/AtlasNaviERC721.sol
  lines:
  - 103
  - 106
  has: signerAddress == _messageHash.toEthSignedMessageHash().recover(_signature)
  says: mint requires the ECDSA-recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x1ff6138647c578d58328af034a8bea56270d17d7'
  file: contracts/AtlasNaviERC721.sol
  line: 102
  has: keccak256(abi.encodePacked(msg.sender, _typeId, _typeLimit, _paymentToken, _price, _expiration))
  says: the signed message names the buyer, type, limit, payment token, price and expiry
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1ff6138647c578d58328af034a8bea56270d17d7'
  file: contracts/AtlasNaviERC721.sol
  lines:
  - 62
  - 65
  has: function updateSignerAddress(address _signerAddress) external onlyOwner
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x1ff6138647c578d58328af034a8bea56270d17d7'
  file: contracts/AtlasNaviERC721.sol
  lines:
  - 121
  - 131
  has: function withdraw(address _receiver, uint256 _amount) public payable onlyOwner
  says: 'sale proceeds are the operator''s: the owner withdraws them'
  for:
  - whose
- id: signer
  call: '0x431cf184fbf7d7575ae3e4eb22510498eda120a6'
  fn: signerAddress()(address)
  is: '0x5062b3b339278d8b9996dfce9f40ff0c954de7f0'
  says: the signer key is set
  for:
  - what
- id: signer-code
  code: '0x5062b3b339278d8b9996dfce9f40ff0c954de7f0'
  is: empty
  says: the signer account has no code yet
  for:
  - notes
- id: owner
  call: '0x431cf184fbf7d7575ae3e4eb22510498eda120a6'
  fn: owner()(address)
  is: '0xe82cd0e67ba3e1228ccdd060bc568d345a732d0f'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xe82cd0e67ba3e1228ccdd060bc568d345a732d0f'
  is: 13
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: count
  call: '0x431cf184fbf7d7575ae3e4eb22510498eda120a6'
  fn: tokensCount()(uint256)
  is: 0
  says: no mint has succeeded at this address
  for:
  - what
- id: eth-pay
  call: '0x431cf184fbf7d7575ae3e4eb22510498eda120a6'
  fn: paymentTokens(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: ETH is an allowed payment, so mint is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-431cf184, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; AtlasNavi proxy mint needs the stored signer''s ECDSA signature,
    owner updateSignerAddress. Live (ETH payment on, no pause), no mint yet. Added by reader-76 step 5. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs stored signer ECDSA over buyer/type/price/expiry, owner updateSignerAddress; state stated: no mint yet, open"
  claims: "b2567355330039365341c6e65f49df97e2545799c3afb8bdd34c193cc73c0ff2"
related: []
---

## What happens

This NFT mints only when a stored signer key signs the buyer, type, price and expiry with ECDSA. If that signer's account takes real code, every mint fails until the owner sets a new signer; an EIP-7702 delegation keeps working. No mint has succeeded here yet; ETH payment is enabled.

## Evidence

- The [verified source](https://etherscan.io/address/0x1ff6138647c578d58328af034a8bea56270d17d7#code) of mint requires the ECDSA-recovered address to equal the stored signerAddress.
- The [owner](https://etherscan.io/address/0xe82cd0e67ba3e1228ccdd060bc568d345a732d0f) can replace the signer with updateSignerAddress.

## Reviewer notes

### Mechanism

The proxy runs AtlasNaviERC721. mint (lines 78-119) checks the type bounds, an allowed payment token, an unexpired deadline and an unused signature, takes the payment, hashes msg.sender, type, limit, token, price and expiration, and requires signerAddress to equal the ECDSA recovery of the eth-signed hash (lines 102-106). There is no ERC-1271 or other path to mint. updateSignerAddress (lines 62-65, onlyOwner) replaces the key. At block 26,438,999 signerAddress is 0x5062b3b3 (no code, nonce 0), owner and developer are the EOA 0xe82cd0e6 (nonce 13), paymentTokens[0] is true and tokensCount is 0. Sale proceeds stay in the contract until the owner calls withdraw or withdrawERC20 (lines 121-131). The proxy admin 0x115c73da is a ProxyAdmin whose owner is the EOA 0x19fa2976, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint has none (lines 102-106).
- Ruled out: an unused implementation: this address is the initialized proxy (owner, signer and name set at the block); the implementation 0x1ff61386 is not the row.
- Ruled out: a closed path: signerAddress is set, ETH is an allowed payment and nothing pauses mint; deadlines are chosen per signature.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA 4.8 calls the precompile through Solidity's ecrecover with all gas.
- Ruled out: holdings: the proxy holds 0 ETH and no priced tokens; unpriced ERC-20 balances were not listed, so the card claims nothing about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
