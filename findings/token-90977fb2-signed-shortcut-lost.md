---
id: token-90977fb2-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this token's permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder moves its account to real code; that holder keeps approve and delegate.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90977fb2472e132b71f4333a8322bbdb693d387a'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xf7ad2fd33266ae18b74186210a082fffdced2a69#code
  proxy_of: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  copies: 2
  family: bcb08ab0819bb8fa6636d900a5bebd7d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account has real code; approve and delegate keep
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 4635
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 4636
  has: if (signer != owner) {
  says: permit requires the recovered address to be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 4640
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: dbs-recover
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  lines:
  - 5696
  - 5701
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: dbs-delegate
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 5703
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 1712
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  lines:
  - 693
  - 697
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  lines:
  - 5677
  - 5680
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-nopause
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 847
  has: function _approve(address owner, address spender, uint256 value, bool emitEvent) internal virtual {
  says: _approve carries no pause modifier
  for:
  - evidence-2
  - what
- id: delegate-nopause
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 5711
  has: function _delegate(address account, address delegatee) internal virtual {
  says: _delegate carries no pause modifier
  for:
  - evidence-2
  - what
- id: pause-only-update
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 7265
  has: whenNotPaused
  says: the token's pause check sits on _update (balance moves)
  for:
  - evidence-2
  - what
- id: upgrade-role
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  lines:
  - 7189
  - 7193
  has: onlyRole(UPGRADER_ROLE)
  says: an upgrade needs UPGRADER_ROLE
  for:
  - what
- id: upgrade-grant
  source: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  file: Token.sol
  line: 7145
  has: _grantRole(UPGRADER_ROLE, msg.sender);
  says: initialize grants UPGRADER_ROLE to its caller
  for:
  - notes
- id: impl-slot
  storage: '0x90977fb2472e132b71f4333a8322bbdb693d387a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  says: the proxy runs the Token implementation
  for:
  - what
- id: initialized
  storage: '0x90977fb2472e132b71f4333a8322bbdb693d387a'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy was initialized (version 1, not initializing)
  for:
  - what
- id: no-1271
  bytecode: '0xf7ad2fd33266ae18b74186210a082fffdced2a69'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector, plain or shifted
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-90977fb2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this token proxy''s permit and delegateBySig
    check ECDSA only; approve and delegate do the same directly. Live: the proxy is set up and the pause guards
    only transfers. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Token.sol:4618-4641) and delegateBySig (5685-5704) require ECDSA.recover to match the holder; approve (693) and delegate (5677) do the same acts; pause sits only on _update (7265)"
  claims: "f50cadafead61c307e7f2d78a71eab5fce25cae2c41a3940612bbdea1622b8b9"
related: []
---

## What happens

This upgradeable token lets a holder approve a spender or delegate votes by an ECDSA signature (permit, delegateBySig) or by calling approve or delegate itself. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. Both signed ways are open at the block.

## Evidence

- [permit](https://repo.sourcify.dev/1/0xf7Ad2FD33266AE18B74186210a082fFfdCeD2a69) and delegateBySig recover the signer with ECDSA and require it to be the holder; neither asks ERC-1271.
- [approve and delegate](https://repo.sourcify.dev/1/0xf7Ad2FD33266AE18B74186210a082fFfdCeD2a69) do the same acts for the caller, with no signature and no pause check.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running Token. permit (lines 4618-4641) checks the deadline, recovers the signer with ECDSA.recover (ecrecover, line 1712), requires it to equal owner, uses the owner's nonce and calls _approve. delegateBySig (lines 5685-5704) checks expiry, recovers the signer, checks its nonce and calls _delegate. Neither path passes through _update, the only function with whenNotPaused (line 7265), so pause does not stop them; their guards are per signature (deadline, nonce). approve (693-697) and delegate (5677-5680) do the same acts for msg.sender. Upgrades need UPGRADER_ROLE (7189-7193), granted at initialize to its caller (7145).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit and delegateBySig call ECDSA.recover only, and the implementation's code holds no ERC-1271 selector in either form.
- Ruled out: a pause on the signed paths: whenNotPaused sits only on _update (line 7265); _approve (line 847) and _delegate (line 5711) carry no modifier.
- Ruled out: not in use here: the proxy was initialized (version 1) and runs this implementation, so the card belongs to this address, not to the implementation.
- Ruled out: another address runs the same proxy code; it is not this row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
