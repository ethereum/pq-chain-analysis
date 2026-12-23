---
id: diamondmarketv2-78032cbe-rotate-signer-before-migrating
format: 2
title: 'DiamondMarketV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The treasurer cannot pay for one signed sale. Funding the treasury can restore sales."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  name: DiamondMarketV2
  code: verified
  code_url: https://etherscan.io/address/0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  file: DiamondMarketV2.sol
  line: 2020
  has: address addr = digest.recover(signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  file: DiamondMarketV2.sol
  line: 2021
  has: return addr == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  file: DiamondMarketV2.sol
  line: 1939
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  fn: signer()(address)
  is: '0x1d4f4c4c1247063593256cfa0845a9181d6731b6'
  says: The signer it keeps in storage is 0x1d4f4c4c1247063593256cfa0845a9181d6731b6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1d4f4c4c1247063593256cfa0845a9181d6731b6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  file: DiamondMarketV2.sol
  line: 1992
  has: quantity * sellPrice
  says: 'Verified condition: quantity * sellPrice'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  file: DiamondMarketV2.sol
  line: 1993
  has: ransferFrom(treasurer, recipient, amount)
  says: 'Verified condition: ransferFrom(treasurer, recipient, amount)'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  file: DiamondMarketV2.sol
  line: 1944
  has: public onlyOwner
  says: 'Verified condition: public onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  fn: sellPrice()(uint256)
  is: 100000
  says: The smallest positive quantity costs one unit price
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  fn: treasurer()(address)
  is: '0x5c2f4549ea428012e4aca86a89993032ec822a0d'
  says: The wallet used for sales
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  fn: USD()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: The token used for sales
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c2f4549ea428012e4aca86a89993032ec822a0d'
  is: 2468
  says: The balance is less than one unit price
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5c2f4549ea428012e4aca86a89993032ec822a0d'
  - '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  is: 49996923300000
  says: One sale is approved
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b'
  fn: owner()(address)
  is: '0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (line 2020-2021) recovers with ECDSA and compares to stored signer; setSigner (1939) is onlyOwner; signer 0x1d4f\u202631b6 has no code; no 1271 selectors; owner is a live EOA."
  claims: "7db9a08a282a78658e58b7f908a028d6cd2493e18b869ce46a09764fb819efb2"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The treasurer cannot pay for one signed sale. Funding the treasury can restore sales."
  claims: "4492c3ff0a796b3afeeb8c223357d766703064410f4ad8c71ead6f10e02b493a"
related: []
---

## What happens

The treasurer holds less than the price of one unit, so a signed sale cannot pay out. Funding the treasurer can restore payouts. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [Signed sales](https://etherscan.io/address/0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b#code) draw the quantity times the unit price from the treasurer.
- [setSigner](https://etherscan.io/address/0x78032cbe0d311d83c9c42e3bbe1820c0c3961b0b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1d4f…31b6](https://etherscan.io/address/0x1d4f4c4c1247063593256cfa0845a9181d6731b6), an account without code.

## Reviewer notes

### Mechanism

verify (DiamondMarketV2.sol, line 2015) recovers a signer on line 2020 and tests it on line 2021 against the signer it keeps in storage (signer() returns 0x1d4f4c4c1247063593256cfa0845a9181d6731b6). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (DiamondMarketV2.sol, line 1939) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The token allowance covers one sale; the balance does not.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
