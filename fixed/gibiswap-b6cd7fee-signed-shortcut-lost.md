---
id: gibiswap-b6cd7fee-signed-shortcut-lost
format: 2
title: GIBI holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  name: GibiSwap
  code: verified
  code_url: https://etherscan.io/address/0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 101
  basis: held
activity:
  txs_90d: 1255
impact: liveness
action: Tell GIBI holders that permit stops once their account takes real code; they can still call approve directly.
evidence_level: source
checks:
- id: name
  call: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  fn: name()(string)
  is: Gibi Swap
  says: the token's name is Gibi Swap
  for:
  - what
- id: symbol
  call: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  fn: symbol()(string)
  is: GIBI
  says: the token's symbol is GIBI
  for:
  - what
- id: supply
  call: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  fn: totalSupply()(uint256)
  is: '12266302000000000000000000'
  says: 12,266,302 GIBI exist at the block
  for:
  - what
- id: permit-recover
  source: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recent-tx
  tx: '0x3890a15eca32c7532641308f9b5a72e78470d50b6e375496f2c7ea09f2d62762'
  ok: true
  says: this transaction in block 26,425,514 succeeded
  for:
  - evidence-3
- id: recent-transfer
  logs: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26424000
  to: 26425999
  min: 1
  says: GIBI moved in blocks 26,424,000-26,425,999
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  is: '101498000'
  says: the token's own address holds 101.498 USDT
  for:
  - notes
- id: recoverer
  call: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  fn: recoverer()(address)
  is: '0xa3989c6fd1283972f09f1eda4a19837ff46f8419'
  says: the recoverer is 0xa3989c6f...8419
  for:
  - notes
- id: recoverer-eoa
  code: '0xa3989c6fd1283972f09f1eda4a19837ff46f8419'
  is: empty
  says: the recoverer is a plain account
  for:
  - notes
- id: recover-src
  source: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  file: project/contracts/SwapToken.sol
  lines:
  - 54
  - 60
  has: IERC20(tokenAddress).safeTransfer(recoverer, balance);
  says: recoverERC20 sends a stray token's whole balance to the recoverer
  for:
  - notes
- id: src-inherit
  source: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  file: project/contracts/SwapToken.sol
  line: 14
  has: contract GibiSwap is ERC20, ERC20Burnable, ERC20Permit {
  says: the token inherits no upgradeable or ownable base
  for:
  - upgradeable
- id: eip1967-impl-zero
  storage: '0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation is set
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b6cd7fee, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header shows ''Upgradeable: not established''; set contract.upgradeable to ''no''
    (and admin ''none''), backed by a source check of SwapToken.sol line 14 (''contract GibiSwap is ERC20, ERC20Burnable,
    ERC20Permit {'') and the zero EIP-1967 implementation slot, with `for` naming upgradeable (the card was edited
    after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GibiSwap (GIBI, OpenZeppelin 5.6.1): permit ECDSA only beside approve, no admin, not upgradeable;
    in use. LOW -> INFORMATIONAL PQ-19, liveness, whose unset (USDT at the token''s own address). Refuter''s upgradeable:
    no fix applied by the reader with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

The Gibi Swap (GIBI) token lets a holder approve a spender by an ECDSA signature (permit) or by calling approve itself. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb6cd7fee2daa8a2e7e4c0e194468af0f08be527d#code) sets the caller's own allowance and takes no signature.
- [A GIBI transfer](https://etherscan.io/tx/0x3890a15eca32c7532641308f9b5a72e78470d50b6e375496f2c7ea09f2d62762) in block 26,425,514: the token is in use.

## Reviewer notes

### Mechanism

GibiSwap (SwapToken.sol) is an OpenZeppelin 5.6.1 ERC20 with ERC20Burnable and ERC20Permit, plus a recoverer that sweeps other ERC20 tokens sent to it. permit (ERC20Permit.sol 42-65) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 59; ecrecover at ECDSA.sol 190, a zero result reverts) and requires it to equal the owner named in the call (line 60), then sets the allowance (64). approve (ERC20.sol 120-122) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that holder; approve keeps working. The contract has no admin and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code; permit calls only ECDSA.recover.
- Ruled out: another signed function: SwapToken.sol adds only recoverERC20 (recoverer only) and a non-zero transfer rule, with no recovery.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses Solidity's ecrecover with no gas amount set in code.
- Ruled out: the held value as the holders' money: the 101.498 USDT sits at the token's own address, where the recoverer, a plain account, can sweep it to itself; a sweep shows control, not ownership, so whose is left unset.
- Ruled out: an address not in use: 12,266,302 GIBI exist, the study counts 1,255 transactions in the 90 days before the block, and a Transfer is in block 26,425,514.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
