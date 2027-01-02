---
id: launchpadpool-6e31c365-fixed-signer
format: 2
title: "Launch pool buyers can't claim or get refunds once its fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Buyers who paid in could get neither their tokens nor a refund: both need the key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  name: LaunchPadPool
  code: verified
  code_url: https://etherscan.io/address/0x6e31c365de962bfc7a5848511cd5212b67b05a96#code
  copies: 2
  family: '04fd5bc507f864d2e2adea1aa8b79f08'
  upgradeable: 'no'
  admin: '0x19e56fc7fe6d312f444a6a744094278d5dba84ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay out or refund every open deposit, and open no new sale here, before the signing key takes real code."
evidence_level: source
checks:
- id: one-buyer
  call: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  data: '0x93f1a40b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007ad819fe79cf09238ed864e0b95a80a93f6cf04d'
  is: '0x00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "the one buyer paid 0.0001 ETH into the second sale and has not claimed"
  for: [notes]
- id: one-deposit
  tx: '0x4078e7db96b31b243bc0ddee9a464d51ab847dd2130dafa9fbc630bda519f1dd'
  to: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  ok: true
  says: "the only deposit ever made here: 0.0001 ETH, in March 2022"
  for: [notes]
- id: way-out-native
  source: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  file: LaunchPadPool.sol
  line: 2140
  has: "function withdrawEmergencyNative(address to , uint256 amount) public onlyOwner{"
  says: "the owner can also send the pool's ETH to an address it names"
  for: [notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6e31c365de962bfc7a5848511cd5212b67b05a96']
  is: '100000000000000'
  says: "the ETH the contract holds at the block"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: claim-after-end
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  line: 2065
  has: "require( pool.timeEnd <= block.timestamp, \"waiting for end\");"
  says: "claim runs once the sale is over; it has no last date"
  for: [what, justification, notes]
- id: claim-once
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  line: 2069
  has: "require( user.claimed == false, \"user has claimed\");"
  says: "each buyer can claim once"
  for: [what, justification, notes]
- id: recover
  source: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  file: LaunchPadPool.sol
  line: 2088
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "LaunchPadPool: Invalid signer");'
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  file: LaunchPadPool.sol
  line: 1972
  has: cSigner = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6e31c365de962bfc7a5848511cd5212b67b05a96'
  fn: cSigner()(address)
  is: '0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa'
  says: A signer fixed at deployment is 0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  line: 2086
  has: "keccak256(abi.encode(LAUNCHPAD_CALL_HASH_TYPE, msg.sender, _pid, _rewardAmount, _refundAmount))"
  says: "claim acts for its sender: depositors send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  lines: [2136, 2138]
  has: "function withdrawEmergency(address tokenaddress,address to) public onlyOwner{"
  says: "the owner can send a token's whole balance to an address it names"
  for:
  - what
  - notes
- id: pays-in
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  line: 2050
  has: "TransferHelper.safeTransferFrom( address(pool.payToken), msg.sender, address(this), _amount);"
  says: "a buyer's deposit goes into the pool before any claim"
  for: [what, justification, notes]
- id: refund
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  lines: [2106, 2108]
  has: "TransferHelper.safeTransfer( address(pool.payToken), msg.sender , _refundAmount );"
  says: "a refund is paid in the signed claim, after the signature check"
  for: [what, justification, notes]
- id: next-sale
  source: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  file: "LaunchPadPool.sol"
  lines: [1976, 1981]
  has: "public onlyGovernor {"
  says: "a governor can add a new sale at any time"
  for: [what, notes]
- id: sale2
  call: "0x6e31c365de962bfc7a5848511cd5212b67b05a96"
  fn: "launchPadInfo(uint256)(uint8,address,address,uint256,uint256)"
  args: ["1"]
  is: [1, "0xdac17f958d2ee523a2206206994597c13d831ec7", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", 1648626480, 1648712880]
  says: "the last of its two sales ended on 31 March 2022"
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match fixed signer, unclaimed 0.0001 ETH, open claim and owner exits."
  claims: "d4f53d94ea354590dbc5e4b1c2bb6d49d832d44d4321b8785efaa3d1bf460c35"
related: []
---

## What happens

Buyers pay into this launch pool and get tokens and refunds back only by a claim that one fixed key signed with ECDSA. If its account takes real code, every claim reverts, nothing replaces the key, and buyers have no other way to their money. Its past sales ended in 2022; a governor can add another.

## Evidence

- [claim](https://etherscan.io/address/0x6e31c365de962bfc7a5848511cd5212b67b05a96#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6e31c365de962bfc7a5848511cd5212b67b05a96#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xb4b1…39fa](https://etherscan.io/address/0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa), an account without code.

## Reviewer notes

### Mechanism

claim (LaunchPadPool.sol, line 2061) recovers a signer on line 2088 and tests it on line 2088 against a signer fixed at deployment (cSigner() returns 0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa). Neither isValidSignature selector is in the code, so that account is never asked. cSigner is written on line 1972 of LaunchPadPool.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: depositors need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Money behind the signature: a buyer pays with deposit, and claim, the only function that gives a buyer tokens or a refund, needs the key. claimReward only releases what a signed claim granted before. The owner's withdrawEmergency sends a token's whole balance where the owner chooses, which buyers can't count on. No setter, no proxy: CRITICAL.

### Checks

- Holds at the block: 0.0001 ETH; no token was ever sent to it.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: claim wants the sale to be over (LaunchPadPool.sol line 2065) and has no last date. Only one deposit was ever made, 0.0001 ETH by 0x7ad819fe, and that buyer has not claimed. It can still claim today, and only with the key's signature.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: buyers pay before they get the signature, nothing replaces the key, and an owner who may sweep the money is no way out for them (the census on #6055).
- 2026-12-28: #6034: whether claims can still run was read after a reader's objection (batch 4): they have no last date.
- 2026-12-28: #6034: a check reads what it holds.
