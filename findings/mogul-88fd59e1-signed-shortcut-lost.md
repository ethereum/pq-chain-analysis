---
id: mogul-88fd59e1-signed-shortcut-lost
format: 2
title: MOGUL relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path breaks, and only once a holder moves to real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  name: MOGUL
  code: verified
  code_url: https://etherscan.io/address/0x88fd59e1dd3715a98bb66149da9c944d9e795c12#code
  copies: 1
  upgradeable: 'no'
  admin: '0x365bc1720eb0a31629629ac41881080792f8da27'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Send transfers and approvals directly, not as signed relayed calls, from any account that moves to real
  code.
evidence_level: source
checks:
- id: meta
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: contracts/matic/BasicMetaTransaction.sol
  line: 27
  has: function executeMetaTransaction(
  says: the relayed entry point that runs a call for a named user
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: contracts/matic/BasicMetaTransaction.sol
  line: 86
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: contracts/matic/BasicMetaTransaction.sol
  line: 88
  has: return (owner == signer);
  says: the recovered address must equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: contracts/MOGUL.sol
  line: 138
  has: return msgSender();
  says: the token acts for the relayed user or the caller
  for:
  - what
  - whose
- id: direct
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: contracts/matic/BasicMetaTransaction.sol
  line: 103
  has: return msg.sender;
  says: a direct call acts for msg.sender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 113
  - 115
  has: address owner = _msgSender();
  says: transfer moves the caller's own tokens
  for:
  - action
  - evidence-2
  - what
  - whose
- id: not-paused
  call: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  fn: owner()(address)
  is: '0x365bc1720eb0a31629629ac41881080792f8da27'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0x365bc1720eb0a31629629ac41881080792f8da27'
  is: 810
  says: the owner account has sent 810 transactions
  for:
  - notes
- id: self-held
  call: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  is: '10000000000000000000000000'
  says: the contract holds 10,000,000 of its own tokens
  for:
  - notes
- id: approve
  source: '0x88fd59e1dd3715a98bb66149da9c944d9e795c12'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88fd59e1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MOGUL token: executeMetaTransaction relays a call only on an ECDSA signature of the named user,
    with no ERC-1271 path; direct transfer, approve and owner functions stay open, and the token is not paused.
    A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed by the msgSender
    and transfer source checks. Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5f668e01e14633093becc3c4006c5db48f29b45215ca5e01d7ad613e18513c29"
related: []
---

## What happens

The MOGUL token runs any of its functions for a user when a relayer brings that user's ECDSA signature. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps it. Direct calls such as transfer and approve still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x88fd59e1dd3715a98bb66149da9c944d9e795c12#code) recovers the signer with ecrecover and requires it to equal the user named in the call.
- A direct call acts for msg.sender in the [verified source](https://etherscan.io/address/0x88fd59e1dd3715a98bb66149da9c944d9e795c12#code), so transfer and approve need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (BasicMetaTransaction.sol, lines 27-60) calls verify (lines 74-89), which recovers the signer of a personal_sign hash of nonce, contract, chain id and calldata with ecrecover (line 86) and returns owner == signer (line 88). On success the contract calls itself with the calldata plus the user's address appended; msgSender (lines 91-105) reads that address when msg.sender is the contract and returns msg.sender otherwise (line 103). MOGUL overrides _msgSender with it (MOGUL.sol line 138), so ERC20 transfer and approve (ERC20.sol lines 113-139) and onlyOwner act for msg.sender on a direct call. No ERC-1271 path. The ecrecover is a Solidity builtin with all gas forwarded, so no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: verify has none (lines 74-89).
- Ruled out: a lost function: every function the relayed path reaches is also callable directly, since _msgSender returns msg.sender for any caller other than the contract itself (line 103).
- Ruled out: a stored or fixed key: the recovered address is compared with the user named in the call, not a stored signer.
- Ruled out: a fixed gas amount: ecrecover is the builtin, not a staticcall with constant gas.
- Ruled out: state at the block: not paused; owner 0x365b...da27 is an account without code with nonce 810, so owner functions stay directly callable.
- Ruled out: the contract's own balance: it holds 10,000,000 of its own MOGUL tokens at the block; that is not caused by EIP-8151 and is not on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
