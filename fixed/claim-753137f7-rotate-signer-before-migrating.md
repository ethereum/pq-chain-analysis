---
id: claim-753137f7-rotate-signer-before-migrating
format: 2
title: Reward claim signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x753137f7e4df6292d622e508e8a9ff12d05a8444#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  file: Claim.sol
  line: 3083
  has: address recoveredAddress = ECDSA.recover(messageHash, signature);
  says: claim recovers the voucher's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  file: Claim.sol
  line: 3084
  has: require(recoveredAddress == signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  file: Claim.sol
  line: 3088
  has: require(token.transfer(user, amount), "Token transfer failed");
  says: a valid voucher pays the reward token to the user
  for:
  - what
- id: setter
  source: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  file: Claim.sol
  lines:
  - 3113
  - 3117
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sweep
  source: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  file: Claim.sol
  lines:
  - 3105
  - 3110
  has: function recoverAllTokens() external onlyOwner {
  says: the owner withdraws the whole token balance without a signature
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  fn: owner()(address)
  is: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: signer
  call: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  fn: signer()(address)
  is: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  says: the signer at the block is the owner's account
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
- id: token
  call: '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  fn: token()(address)
  is: '0xc821ad2f9deab857a210db68079d8096031f5342'
  says: the reward token
  for:
  - evidence-3
- id: symbol
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: symbol()(string)
  is: LT
  says: the reward token's symbol is LT
  for:
  - evidence-3
- id: balance
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: balanceOf(address)(uint256)
  args:
  - '0x753137f7e4df6292d622e508e8a9ff12d05a8444'
  is: '100997900000000000000000'
  says: the contract holds 100,997.9 LT
  for:
  - evidence-3
- id: tname
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: name()(string)
  is: Library Test
  says: the reward token's name is Library Test
  for:
  - evidence-3
- id: decimals
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-753137f7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claim: rewards need a voucher signed by the stored signer; the live owner can replace it or withdraw
    the tokens. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims need the stored signer's ECDSA signature; the live owner replaces it and can withdraw the tokens: PQ-17, INFORMATIONAL."
  claims: "0d62ca4f3df5ef58a8e05873cfd99bb30660dd814e443bec35dadedb9e4eac84"
related: []
---

## What happens

It pays reward tokens to a user who shows a voucher signed with ECDSA by one stored signer key. If the signer's account moves to real code, vouchers stop working; an EIP-7702 delegation still works. The owner, the same account, can set a new signer and withdraw the tokens.

## Evidence

- [claim](https://etherscan.io/address/0x753137f7e4df6292d622e508e8a9ff12d05a8444#code) recovers the voucher's signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x753137f7e4df6292d622e508e8a9ff12d05a8444#code) lets the owner replace the signer; owner and signer are one account without code.
- It holds [100,997.9 Library Test (LT)](https://etherscan.io/token/0xc821ad2f9deab857a210db68079d8096031f5342?a=0x753137f7e4df6292d622e508e8a9ff12d05a8444), which the owner can withdraw.

## Reviewer notes

### Mechanism

claim (Claim.sol, lines 3065-3092) checks the deadline and that the caller is the user, builds an eth_sign hash of user, amount, questionId, deadline and nonce, recovers it with OpenZeppelin ECDSA.recover (line 3083) and requires the result to equal the stored signer (line 3084), then transfers the reward token to the user. setSigner (lines 3113-3117) is onlyOwner and replaces the signer. recoverTokens and recoverAllTokens (lines 3099-3110) let the owner withdraw the reward token without any signature. At block 26,438,999 the signer and the owner are both 0xa32edbfea3f4d8749e463ab0ec70d635c28198fc, an account without code; the reward token is 0xc821ad2f9deab857a210db68079d8096031f5342 (Library Test, LT) and the contract holds 100,997.9 LT. If that account moves to real code, ECDSA.recover returns nothing useful and claims revert; the owner's own functions check msg.sender and keep working, so it can set a new signer or withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim compares only the ECDSA result with the stored signer (lines 3083-3084).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA calls ecrecover with all gas (line 365).
- Ruled out: locked funds: recoverAllTokens (lines 3105-3110) lets the owner withdraw the whole token balance by a direct call.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no upgrade function; the code cannot change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
