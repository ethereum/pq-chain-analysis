---
id: erc20bridge-2a5a5358-fixed-signer
format: 2
title: 'Bridge users can''t withdraw if the fixed validator takes real code'
status: confirmed
severity: CRITICAL
justification: 'Users need the fixed validator''s signature to withdraw; they can''t make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  name: ERC20Bridge
  code: verified
  code_url: https://etherscan.io/address/0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d#code
  copies: 2
  family: 4e86c9ebe9d82c10a77a7bd6abd54991
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 50
impact: funds-locked
unfixed: third-party
action: 'Deploy a bridge with a new validator and settle open withdrawals before the validator''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  file: ERC20Bridge.sol
  line: 30
  has: require(recoverSigner(messageHash, signature) == validator, "Invalid signature");
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  file: ERC20Bridge.sol
  line: 17
  has: validator = _validator;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  fn: validator()(address)
  is: '0x474085d097dc03dfd67847ab2b43ec361c26b7e1'
  says: A signer fixed at deployment is 0x474085d097dc03dfd67847ab2b43ec361c26b7e1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x474085d097dc03dfd67847ab2b43ec361c26b7e1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x6f44d82f847963abb31eefc4ebed88a0d30d763330118fe750be8546c9ba44a9'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  file: 'ERC20Bridge.sol'
  line: 29
  has: 'getMessageHash(msg.sender, amount, nonce)'
  says: 'the signed hash names the caller, so the user sends the withdrawal'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: pays-out
  source: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  file: 'ERC20Bridge.sol'
  line: 32
  has: 'token.transfer(msg.sender, amount)'
  says: 'withdraw pays the token to the caller'
  for:
  - what
  - evidence-1
- id: held
  call: '0x23d7ff057c696fee679c60cef61fee6614218f04'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  is: '0'
  says: 'the bridge holds none of its token at the block'
  for:
  - evidence-3
  - notes
- id: token
  call: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  fn: 'token()(address)'
  is: '0x23d7ff057c696fee679c60cef61fee6614218f04'
  says: 'the token the bridge moves'
  for:
  - what
  - notes
- id: name
  source: '0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d'
  file: 'ERC20Bridge.sol'
  line: 7
  has: 'contract ERC20Bridge {'
  says: 'the verified source names the contract ERC20Bridge'
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw pays msg.sender only on the constructor-set validator's signature, and nothing else moves tokens out, so users lose and deposits would lock"
  claims: "1686d0480c289847d42a7c83065383168dfb0af4f96d5a4abf797ed0a32d73c2"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "fae68fda7c59e9ca3bf3c44bba04e1bed6e1e07eb48f9baf5b6f71219d82e38d"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and header facts re-ran ok, no other card covers this issue; the validator is set only in the constructor and no other function moves tokens: CRITICAL by R3/R4."
  claims: "fae68fda7c59e9ca3bf3c44bba04e1bed6e1e07eb48f9baf5b6f71219d82e38d"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and header facts re-ran ok; the name ERC20Bridge is backed by the verified contract line: CRITICAL by R3/R4."
  claims: "24cc8ef10db939419de69508771aab54b857e20f78df586c8a58ab5b22c471b0"
related: []
---

## What happens

This bridge takes deposits of one token and pays withdrawals only on a signature of a validator set at deployment, which no function replaces. If the validator's account takes real code, withdrawals fail, and tokens held here have no other way out. Users send the withdrawal and can't make it vouch.

## Evidence

- [withdraw](https://etherscan.io/address/0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d#code) recovers the signature with ECDSA, requires the validator and pays the caller; no other function sends tokens out.
- The validator is written [at deployment](https://etherscan.io/address/0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d#code); no function writes it afterwards, and the code never asks that account.
- The validator at the block is [0x4740…b7e1](https://etherscan.io/address/0x474085d097dc03dfd67847ab2b43ec361c26b7e1), an account without code. The bridge holds none of its token at the block.

## Reviewer notes

### Mechanism

deposit (ERC20Bridge.sol) pulls the token from its caller and emits an event. withdraw (line 27) hashes msg.sender, the amount and a nonce, requires recoverSigner to return validator (line 30), marks the nonce and pays msg.sender. validator is written only in the constructor (line 17). The contract has no other function that moves tokens, no owner, no proxy and no delegatecall. Under EIP-8151 ecrecover returns nothing for an account with real code, so withdraw reverts; an EIP-7702 delegation still recovers. The user sends the call and the contract never calls the validator, so its code cannot run first and vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: users lose and cannot make the key vouch, and no direct call replaces it.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
