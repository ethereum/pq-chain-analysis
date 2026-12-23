---
id: mousegangnft-9acc194e-rotate-signer-before-migrating
format: 2
title: 'MouseGangNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Buying is shut: both the presale and the sale are off. The owner can turn one on; then a coded signer breaks buys.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  name: MouseGangNFT
  code: verified
  code_url: https://etherscan.io/address/0x9acc194ee16c3e804458d68ec60fbb1f6b88868b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94023d47c4d836cf055090dec71ef297018e27aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  file: src/contracts/MouseGangNFT.sol
  line: 62
  has: address signer = _getSigner(_msgSender(), timestamp, signature);
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  file: src/contracts/MouseGangNFT.sol
  line: 63
  has: require(signerAddress == signer, "MG_FORBIDDEN");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  file: src/contracts/MouseGangNFT.sol
  line: 165
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  fn: signerAddress()(address)
  is: '0x23bb980a09613f502b1346dac1f15c23e31bb386'
  says: The signer it keeps in storage is 0x23bb980a09613f502b1346dac1f15c23e31bb386 at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x23bb980a09613f502b1346dac1f15c23e31bb386'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: sale-condition
  source: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  file: src/contracts/MouseGangNFT.sol
  line: 54
  has: 'require(isPresale ? presale : sale, "MG_SALE_NOT_LIVE");'
  says: buy reverts unless the chosen sale is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  fn: presale()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-off
  call: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  fn: sale()(bool)
  is: false
  says: the sale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  file: src/contracts/MouseGangNFT.sol
  line: 108
  has: function toggleState(bool _presale, bool _sale) external onlyOwner {
  says: the owner can turn either sale on
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: minted
  call: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  fn: tokenCount()(uint256)
  is: 174
  says: 174 are minted, below the 10,000 cap
  for:
  - notes
- id: owner
  call: '0x9acc194ee16c3e804458d68ec60fbb1f6b88868b'
  fn: owner()(address)
  is: '0x94023d47c4d836cf055090dec71ef297018e27aa'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x94023d47c4d836cf055090dec71ef297018e27aa'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x94023d47c4d836cf055090dec71ef297018e27aa'
  min: 1
  says: the owner's account has sent transactions, so it can turn a sale on
  for:
  - what
  - action
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy compares the ECDSA-recovered signer with the stored signerAddress (lines 62-63), with no 1271 path; the owner-only setSignerAddress (line 165) replaces it; the signer has no code."
  claims: "5d6156af4ff11187917a6c9be921532f9189dc1b227575f78b2ef072dc1789ba"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: buy recovers ECDSA against stored signerAddress (lines 62-63), no 1271 selector; setSignerAddress (165) rotates the key; sales off but live owner's toggleState reopens"
  claims: "3b8c81e70865d8763599fbe7d429ff82778fe1d4c2ba855b2cee1d570f1640c8"
related: []
---

## What happens

MouseGangNFT checks the stored signer's ECDSA signature for buys, but buy is shut at the block: both the presale and the sale are off. The owner can turn either on; then a signer that takes real code breaks buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buy](https://etherscan.io/address/0x9acc194ee16c3e804458d68ec60fbb1f6b88868b#code) requires the presale or the sale to be on, then recovers the signature with ECDSA against the stored signer.
- [toggleState and setSignerAddress](https://etherscan.io/address/0x9acc194ee16c3e804458d68ec60fbb1f6b88868b#code) turn the sales on and replace the signer; only the owner can call them.
- Both flags are off at the block; the owner is [0x9402…27aa](https://etherscan.io/address/0x94023d47c4d836cf055090dec71ef297018e27aa), an account without code.

## Reviewer notes

### Mechanism

buy (src/contracts/MouseGangNFT.sol, line 53) recovers a signer on line 62 and tests it on line 63 against the signer it keeps in storage (signerAddress() returns 0x23bb980a09613f502b1346dac1f15c23e31bb386). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/contracts/MouseGangNFT.sol, line 165) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buy requires presale or sale, by the caller's choice (line 54), and presale() and sale() are both false at the block. The owner, an account without code that has sent transactions, can turn either on with toggleState (line 108); 174 of 10,000 are minted. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the closed sales and the owner's way to open them; migration notice and rating stand.
