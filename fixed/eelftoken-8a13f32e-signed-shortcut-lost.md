---
id: eelftoken-8a13f32e-signed-shortcut-lost
format: 2
title: ELF holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a13f32e2a556830f3a5e97a96ae941abfcb1d5c'
  name: EELFToken
  code: verified
  code_url: https://etherscan.io/address/0x481c8025c819f9a7c3792c3f543514001fb62ba3#code
  proxy_of: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8fb9aad9462a9eace45566e4e6d6178dbc4ff79b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x8a13f32e2a556830f3a5e97a96ae941abfcb1d5c'
  fn: symbol()(string)
  is: ELF
  says: the token's symbol is ELF
  for:
  - what
- id: supply
  call: '0x8a13f32e2a556830f3a5e97a96ae941abfcb1d5c'
  fn: totalSupply()(uint256)
  is: '5485325075307218852470054'
  says: 'the token has a supply of 5,485,325,075,307,218,852,470,054 base units at this address: it is in use here'
  for:
  - what
- id: permit-deadline
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 2085
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit is gated by its deadline
  for:
  - what
- id: permit-recover
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 2091
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 2092
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: vote-expiry
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 3509
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: delegateBySig is gated by its expiry
  for:
  - what
- id: vote-recover
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 3510
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vote-nonce
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 3516
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig consumes the signer's nonce
  for:
  - what
- id: vote-delegate
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 3517
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  lines:
  - 678
  - 680
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
  - what
- id: delegate-body
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  lines:
  - 3494
  - 3495
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  source: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  file: EELFToken.sol
  line: 3757
  has: contract EELFToken is Initializable, ERC20Upgradeable, ERC165, OwnableUpgradeable, ERC20PermitUpgradeable,
    ERC20VotesUpgradeable {
  says: the token inherits no pause
  for:
  - what
- id: no-1271
  bytecode: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x481c8025c819f9a7c3792c3f543514001fb62ba3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recent-transfers
  logs: '0x8a13f32e2a556830f3a5e97a96ae941abfcb1d5c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  count: 0
  says: no Transfer event from this token in the last 2,000 blocks before the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8a13f32e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (ELF token proxy running 0x481c8025): permit and delegateBySig are ECDSA-only, direct
    approve and delegate open; INFORMATIONAL notice, candidate with one question. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ae4fe91bd4a066b675618edbf3a845878be70466385ac90a0631e5f68d0d425b"
related: []
---

## What happens

The ELF token lets a holder approve a spender with an ECDSA-signed permit and delegate votes with delegateBySig; both are open, gated by an expiry and a nonce. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and direct approve and delegate calls still work.

## Evidence

- [permit](https://etherscan.io/address/0x481c8025c819f9a7c3792c3f543514001fb62ba3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x481c8025c819f9a7c3792c3f543514001fb62ba3#code) delegates the votes of whatever address ECDSA recovers; delegate does the same for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running EELFToken (OpenZeppelin 4.9 upgradeable ERC20Permit and ERC20Votes). permit (line 2076) checks the deadline (2085), recovers the signer with ECDSAUpgradeable.recover (2091), which calls ecrecover (1687), and requires it to equal the holder (2092) before setting the allowance. delegateBySig (3501) checks the expiry (3509), recovers the signer (3510), consumes its nonce (3516) and delegates its votes (3517). approve (678) sets the caller's own allowance; delegate (3494) delegates the caller's votes. EELFToken (3757) inherits no pause. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers. The implementation's code hash read at the block equals the dossier's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path: neither 1626ba7e nor 20c13b0b is in the implementation code, and permit and delegateBySig have no such branch.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas forwarded (line 1687), so nothing breaks by itself.
- Ruled out: an unused address: totalSupply() at this proxy is 5,485,325,075,307,218,852,470,054 base units, and name() and symbol() answer ELF.
- Ruled out: a lost right: approve (line 678) and delegate (line 3494) do the same acts by direct call.
- Ruled out: a pause that closes the path: EELFToken inherits no Pausable and permit and delegateBySig have no pause guard.

### Questions

- When were permit and delegateBySig last used here? No Transfer event from this token appears in the last 2,000 blocks before the block (nor in about 50,000 blocks the author read); Approval and DelegateChanged logs over its life are needed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
