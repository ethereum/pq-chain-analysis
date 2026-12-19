---
id: affiliate-5f8f2eae-rotate-signer-before-migrating
format: 2
title: 'Affiliate: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Signed USDT payouts lack funding. The owner can authorize a replacement broker before claims resume."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  name: Affiliate
  code: verified
  code_url: https://etherscan.io/address/0x5f8f2eae243ed92217b5985a06d42e4f40dd0337#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc181036a292d7ed27f002e5af08df72e64fdc094'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setBrokers so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  file: Affiliate.sol
  line: 1580
  has: address signer = keccak256(abi.encodePacked(msg.sender, _totalAmount, _nonce)).toEthSignedMessageHash().recove
  says: claimUsdt recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  file: Affiliate.sol
  line: 1581
  has: require(brokers[signer], "Invalid Signature");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  file: Affiliate.sol
  line: 1550
  has: function setBrokers
  says: setBrokers changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  file: Affiliate.sol
  line: 1585
  has: usdtToken.safeTransfer
  says: USDT claims spend the held token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  call: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  fn: usdtToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: The configured token is USDT
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  call: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  fn: isUsdtClaims()(bool)
  is: true
  says: USDT claims are enabled
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  is: 0
  says: The contract holds none of the required token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x5f8f2eae243ed92217b5985a06d42e4f40dd0337'
  fn: owner()(address)
  is: '0xc181036a292d7ed27f002e5af08df72e64fdc094'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The USDT transfer draws from a zero balance, and the owner can set an authorized broker for funded claims."
  claims: "82a3ed8b94c35b35aed3e06c6fdc233ba3fd7629ab668c42be89c40e9c029569"
related: []
---

## What happens

Affiliate has no USDT for its signed USDT claims. Once funded, each positive payout still needs a signature from an authorized broker. The owner can change the broker list. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [claimUsdt](https://etherscan.io/address/0x5f8f2eae243ed92217b5985a06d42e4f40dd0337#code) transfers a positive increment to the caller. USDT claims are enabled, but the contract holds no USDT.
- [setBrokers](https://etherscan.io/address/0x5f8f2eae243ed92217b5985a06d42e4f40dd0337#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

claimUsdt (Affiliate.sol, line 1577) recovers a signer on line 1580 and tests it on line 1581 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setBrokers (Affiliate.sol, line 1550) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- This verdict applies to claimUsdt. The separate claimToken method transfers a different asset.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
