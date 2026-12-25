---
id: withdrawcontract-1a545792-fixed-signer
format: 2
title: WithdrawContract users lose their vouchers if the fixed signer takes code
status: confirmed
severity: CRITICAL
justification: Users submit the fixed signer's vouchers; a signer with real code cannot vouch, and the key has no
  setter.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  name: WithdrawContract
  code: verified
  code_url: https://etherscan.io/address/0x1a5457923f466d967c5afa7a359ffee967973a3a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have the signer move to a new contract with a fresh key before its account takes real code; users cannot
  act alone.
evidence_level: source
checks:
- id: ctor
  source: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  file: t.sol
  line: 34
  has: signer = _signer;
  says: the signer is written in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  source: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  file: t.sol
  line: 98
  has: require(nonce == nonces[msg.sender], "Invalid nonce");
  says: withdraw keeps a nonce per msg.sender
  for:
  - evidence-1
  - what
- id: verify
  source: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  file: t.sol
  line: 101
  has: require(verify(messageHash, signature), "Invalid signature");
  says: withdraw requires a valid signer signature
  for:
  - evidence-1
  - what
- id: withdraw-pay
  source: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  file: t.sol
  line: 104
  has: require(safeTransfer(token, msg.sender, amount), "Token transfer failed");
  says: withdraw sends the tokens to the user (msg.sender)
  for:
  - whose
- id: compare
  source: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  file: t.sol
  line: 125
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: verify requires the recovered signer to equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  file: t.sol
  line: 130
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: recoverSigner calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: signer-call
  call: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  fn: signer()(address)
  args: []
  is: '0xbdd4b06ee66f6ce60325e60ced83f45b11e44412'
  says: signer() returns the stored signer at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0xbdd4b06ee66f6ce60325e60ced83f45b11e44412'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1a5457923f466d967c5afa7a359ffee967973a3a'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a545792, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WithdrawContract (verified source): withdraw checks the user nonce and requires the recovered signer
    to equal the stored signer set in the constructor; no setter. Users submit the backend signer voucher, so a
    signer with real code blocks withdrawals and cannot vouch. PQ-17 INFORMATIONAL, funds-locked, unfixed third-party,
    whose users. Author and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "914ed98456277b1790569c246cd369a84de6aeaa66e5423361522ea3ca986648"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "510ae5738676a301b76a7baf4d6a1e0ecb9ee95f90e39c6b1ab334549c3d2e47"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and header facts re-ran ok, no other card covers this issue; the signer is written only in the constructor and no function replaces it: CRITICAL by R3/R4."
  claims: "510ae5738676a301b76a7baf4d6a1e0ecb9ee95f90e39c6b1ab334549c3d2e47"
related: []
---

## What happens

WithdrawContract pays a user's withdrawal only when the signature recovers to its stored signer. The user submits the voucher; if the signer's account takes real code, recovery returns nothing and the withdrawal fails, locking the balance. The signer is fixed; an EIP-7702 delegation still works.

## Evidence

- [withdraw](https://etherscan.io/address/0x1a5457923f466d967c5afa7a359ffee967973a3a#code) checks the user nonce and requires the recovered signer to equal the stored signer.
- [signer()](https://etherscan.io/address/0x1a5457923f466d967c5afa7a359ffee967973a3a#code) returns 0xBdd4b06eE66F6CE60325e60Ced83F45b11E44412, an account with no code, set only in the constructor.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

withdraw (t.sol 89-109) requires nonce == nonces[msg.sender] and transferTime + 600 > block.timestamp, hashes the user, token, amount, nonce, time and strings, and requires verify(messageHash, signature). verify (123-126) compares recoverSigner (128-131, ecrecover at 130) with the stored signer. signer is written only in the constructor (34); no setter exists. The user sends the transaction with the backend signer voucher, so the signer account cannot vouch. No ERC-1271 selector is in the runtime code. The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: A setter: signer is written only in the constructor; no function replaces it
- Ruled out: A direct path: no function pays the user without the signer signature
- Ruled out: Re-checked signature (PQ-15): the voucher is checked in the same call that pays
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): recoverSigner calls the ecrecover builtin with all gas

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
