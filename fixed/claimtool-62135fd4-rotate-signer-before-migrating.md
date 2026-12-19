---
id: claimtool-62135fd4-rotate-signer-before-migrating
format: 2
title: 'ClaimTool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Token claims have no mint target. The owner can configure a compatible token and change the signer."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  name: ClaimTool
  code: verified
  code_url: https://etherscan.io/address/0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f1c37a502ad5d11016098f903d21fe6d7797f70'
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
  source: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  file: contracts/doggy/tools/ClaimTool.sol
  line: 67
  has: signer != address(0) && ECDSA.recover(digest, v, r, s) == signer,
  says: claimToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  file: contracts/doggy/tools/ClaimTool.sol
  line: 95
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  fn: signer()(address)
  is: '0x1cc08b296e6fb1d05966ab6a241a0837c0148a6f'
  says: The signer it keeps in storage is 0x1cc08b296e6fb1d05966ab6a241a0837c0148a6f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1cc08b296e6fb1d05966ab6a241a0837c0148a6f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  file: contracts/doggy/tools/ClaimTool.sol
  line: 70
  has: MintInterface(tokenAddress).mint
  says: The signed token claim calls the token target
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  file: contracts/doggy/tools/ClaimTool.sol
  line: 28
  has: public onlyOwner
  says: Only the owner can set the token target
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  file: contracts/doggy/tools/ClaimTool.sol
  line: 29
  has: tokenAddress = _tokenAddress
  says: The setter installs the target
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  file: contracts/doggy/tools/ClaimTool.sol
  line: 32
  has: setNFTAddress
  says: NFT claims have a separate target setting
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  fn: tokenAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: No token target is configured
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3'
  fn: owner()(address)
  is: '0x3f1c37a502ad5d11016098f903d21fe6d7797f70'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimToken (ClaimTool.sol:67) only accepts ECDSA.recover == stored signer, with no 1271 selector. The owner-only setSigner (line 95) replaces the signer, and the signer 0x1cc0\u20268a6f has no code."
  claims: "cfde5c9c80cb73ced501f15ec0329b9f600666b41f4acb5838226e309dfea4b5"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed token entry calls mint on its zero target, and the owner can set a compatible target independently of the NFT setting."
  claims: "dd38d0006eed13b637eb1a164bf635b3f3b0d08c0b8d73062687879f6a194267"
related: []
---

## What happens

ClaimTool cannot mint a token from a signed claim because its token address is zero. The owner can configure a token that authorizes ClaimTool to mint. NFT claims use a separate target. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [claimToken](https://etherscan.io/address/0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3#code) calls mint on the configured token. The token address is zero.
- [setSigner](https://etherscan.io/address/0x62135fd4102c52aeb92ac925ecd24be2f3acc8a3#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1cc0…8a6f](https://etherscan.io/address/0x1cc08b296e6fb1d05966ab6a241a0837c0148a6f), an account without code.

## Reviewer notes

### Mechanism

claimToken (contracts/doggy/tools/ClaimTool.sol, line 55) recovers a signer on line 67 and tests it on line 67 against the signer it keeps in storage (signer() returns 0x1cc08b296e6fb1d05966ab6a241a0837c0148a6f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/doggy/tools/ClaimTool.sol, line 95) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The token and NFT settings are independent. Changing the NFT target does not restore a token claim.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
