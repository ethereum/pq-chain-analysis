---
id: tokenizedstrategy-25e69d52-signed-shortcut-lost
format: 2
title: ysUSDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x25e69d5256b7c47541c203d2324be2cd0898b507"
  name: TokenizedStrategy
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: "0xd377919fa87120584b21279a491f82d5265a139c"
  copies: 22
  family: "0x15b3018d50c4988a5e21fdc9e87e7f9ace4789a4514a6235c93ff8657b952239"
  upgradeable:
  admin:
value:
  usd: 29
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: "0xd377919fa87120584b21279a491f82d5265a139c"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
  - evidence-1
  - what
- id: permit-src
  source: "0xd377919fa87120584b21279a491f82d5265a139c"
  file: TokenizedStrategy.sol
  lines:
  - 3311
  - 3336
  has: "address recoveredAddress = ecrecover("
  says: permit recovers the signer with ECDSA alone
  for:
  - notes
  - evidence-1
  - justification
  - what
- id: permit-check
  source: "0xd377919fa87120584b21279a491f82d5265a139c"
  file: TokenizedStrategy.sol
  lines:
  - 3335
  - 3338
  has: "recoveredAddress != address(0) && recoveredAddress == owner"
  says: the recovered address must equal the named owner before the allowance is set
  for:
  - notes
  - evidence-1
  - justification
  - what
- id: approve-src
  source: "0xd377919fa87120584b21279a491f82d5265a139c"
  file: TokenizedStrategy.sol
  line: 3081
  has: "_approve(_strategyStorage(), msg.sender, spender, amount);"
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - notes
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: "0x25e69d5256b7c47541c203d2324be2cd0898b507"
  fn: symbol()(string)
  is: ysUSDC
  says: the vault's symbol is ysUSDC
  for:
  - notes
  - what
  - name
- id: supply
  call: "0x25e69d5256b7c47541c203d2324be2cd0898b507"
  fn: totalSupply()(uint256)
  is: "10002389412"
  says: the vault has a nonzero share supply, so it is in use
  for:
  - notes
  - what
- id: own-author
  source: "0x25e69d5256b7c47541c203d2324be2cd0898b507"
  file: "src/lender/Lender.sol"
  line: 11
  has: '@author Flex'
  says: 'the address''s own verified source names Flex as author'
  for: [notes]
- id: own-name
  call: "0x25e69d5256b7c47541c203d2324be2cd0898b507"
  fn: "name()(string)"
  is: 'Flex stcUSD/USDC Lender'
  says: 'the vault is named Flex stcUSD/USDC Lender'
  for: [notes]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ecrecover and must equal the named owner (3311-3338), no 1271 selector; approve is direct (3080-3083); other cards are other addresses."
  claims: "5a006efe73c88f3dc52996c4e02ee1cc062035632e3d89de2d39f6d5c8c80e95"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; own-author (Lender.sol:11) and own-name show the address is Flex's Lender on Yearn's shared code, so project is empty."
  claims: "1a6982ff6074fd8a96cf85e8cb92222bc29119507be4b15d26b25984fe815104"
related: []
---

## What happens

This lending vault, which runs Yearn's shared strategy code, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open to anyone.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) recovers the signer with ECDSA and requires it to equal the named owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (TokenizedStrategy.sol, lines 3297-3342) builds an EIP-712 digest and recovers the signer with ecrecover (3311-3333); the recovered address must be nonzero and equal the named owner (3335-3338) before the allowance is set. approve (3080-3083) sets msg.sender's own allowance directly. No ERC-1271 selector (0x1626ba7e) is present anywhere in the implementation, and no branch in permit asks the owner's account. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit stops for such a holder; a delegated account still recovers, and approve is unaffected either way.

### Checks

- Header facts: this address alone, at block 26,590,000; 22 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: no such selector or branch exists in the implementation.
- Ruled out: an unused copy: totalSupply() is 10,002,389,412 base units (nonzero), symbol ysUSDC.
- Ruled out: a stored-key reading (PQ-17): permit recovers the message's own named owner argument, not a fixed operator key; any holder can use it for itself, and the direct call (approve) stays open, so this is a lost shortcut, not a notice about replacing a stored signer.

### History

- 2026-12-09: scaffolded and judged from the verified source and on-chain calls.
- 2026-12-09: project emptied: this address runs Lender (own-author: "@author Flex") and is named Flex stcUSD/USDC Lender (own-name); Yearn wrote only the shared TokenizedStrategy it delegates to. Who Flex is was not established. Checked by fradamt-agent:01a25c0f-b79c (task #750).
