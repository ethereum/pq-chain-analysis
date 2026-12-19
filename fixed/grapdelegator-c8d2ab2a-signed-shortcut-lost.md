---
id: grapdelegator-c8d2ab2a-signed-shortcut-lost
format: 2
title: GRAP holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed delegation only by moving its account to real code; nothing is locked,
  the direct call works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  name: GRAPDelegator
  code: verified
  code_url: https://etherscan.io/address/0x68ae2feff965fa2d6caf234359ac3ad15b9b977f#code
  proxy_of: '0x68ae2feff965fa2d6caf234359ac3ad15b9b977f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdcc8a38a3a1f4ef4d0b4984dcbb31627d0952c28'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: symbol()(string)
  is: GRAP
  says: the token at this address answers symbol() with GRAP
  for:
  - what
- id: supply
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: totalSupply()(uint256)
  is: 90341926383606138780076583672698768730676119615727198
  says: the token has its supply at this address
  for:
  - what
- id: gov-balance
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdcc8a38a3a1f4ef4d0b4984dcbb31627d0952c28'
  is: 90341926383606138780076583560827627056620665311070543
  says: the governor holds nearly all of the GRAP supply
  for:
  - notes
- id: sig
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 414
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-zero
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 415
  has: 'require(signatory != address(0), "GRAP::delegateBySig: invalid signature");'
  says: a signature that recovers no address is refused
  for:
  - action
  - evidence-1
  - what
- id: sigdel
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 418
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: votes
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 489
  has: _moveDelegates(currentDelegate, delegatee, delegatorBalance);
  says: _delegate moves the holder's votes to the delegatee
  for:
  - justification
  - what
- id: direct
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 366
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xdcc8a38a3a1f4ef4d0b4984dcbb31627d0952c28'
  is: []
  says: a direct delegate call from the governor succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: runs-sig
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'GRAP::delegateBySig: invalid signature'
  says: a signature that recovers nothing reverts with this contract's error
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  has: 1626ba7e
  absent: true
  says: the proxy code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  has: 20c13b0b
  absent: true
  says: the proxy code holds no legacy isValidSignature selector
  for:
  - what
- id: impl
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: implementation()(address)
  is: '0x68ae2feff965fa2d6caf234359ac3ad15b9b977f'
  says: the implementation getter names the GRAPDelegate code
  for:
  - evidence-3
  - proxy_of
- id: impl-slot
  storage: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  slot: '0x10'
  is: '0x68ae2feff965fa2d6caf234359ac3ad15b9b977f'
  says: storage slot 0x10 holds the implementation address
  for:
  - proxy_of
- id: forward
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 1390
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: calls are forwarded to the stored implementation by delegatecall
  for:
  - evidence-3
  - proxy_of
- id: impl-string
  bytecode: '0x68ae2feff965fa2d6caf234359ac3ad15b9b977f'
  has: 475241503a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: the implementation code carries delegateBySig's error text
  for:
  - evidence-3
- id: setimpl
  source: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  file: GRAPDelegator.sol
  line: 1048
  has: 'require(msg.sender == gov, "GRAPDelegator::_setImplementation: Caller must be gov");'
  says: only gov can replace the implementation
  for:
  - admin
  - upgradeable
- id: gov
  call: '0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db'
  fn: gov()(address)
  is: '0xdcc8a38a3a1f4ef4d0b4984dcbb31627d0952c28'
  says: gov is the address that can replace the implementation
  for:
  - admin
  - upgradeable
- id: gov-code
  code: '0xdcc8a38a3a1f4ef4d0b4984dcbb31627d0952c28'
  is: empty
  says: gov holds no code at the block, so it can call the setter
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c8d2ab2a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GRAP''s delegateBySig accepts only an ECDSA recovery, so a holder whose account takes real code has
    its signed delegation refused, while the direct delegate call with msg.sender remains. PQ-19 and INFORMATIONAL
    fit: only the signed shortcut is lost, and nothing is locked. The proxy runs GRAPDelegate at 0x68ae2fef and
    the government key 0xdcc8... has no code, so one key can swap the implementation; the card states proxy_of,
    upgradeable and admin itself. Refuter agreed, proving the signed path live with the signer''s nonce overridden
    and the direct call from an address with code.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig accepts only an ECDSA recovery while the direct delegate call remains, so a holder whose account takes real code loses only the signed shortcut. PQ-19 and INFORMATIONAL fit."
  claims: "8bbd79bb4c1ecc6d0753043ea0cbbd75ccc7bde13c021fad0f49a757b9b2b645"
related: []
---

## What happens

GRAP records each holder's delegate, which carries its votes; a holder sets it by an ECDSA signature anyone can submit or by a direct call. A holder whose account takes real code has its signed delegation refused; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db#code) recovers the signer with ecrecover, refuses a zero address and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0xc8d2ab2a6fdebc25432e54941cb85b55b9f152db#code) delegates the caller's own votes; a call from the governor returns with no signature.
- The token runs the code at [this implementation](https://etherscan.io/address/0x68ae2feff965fa2d6caf234359ac3ad15b9b977f#code), which carries delegateBySig and its error text.

## Reviewer notes

### Mechanism

This address is a GRAPDelegator: it keeps the token's state and forwards calls by delegatecall to the code in its implementation slot (0x10), which only gov may replace (GRAPDelegator.sol, lines 1048 and 1390). The code that runs is GRAPDelegate at 0x68ae2feff965fa2d6caf234359ac3ad15b9b977f. delegateBySig (lines 378-419) builds the EIP-712 digest over the delegatee, nonce and expiry, recovers the signatory with ecrecover (line 414), requires it to be non-zero (line 415), checks nonce and expiry, and calls _delegate(signatory, delegatee) (line 418), which writes _delegates[signatory] and moves that holder's votes (lines 480-489). delegate (lines 365-366) calls _delegate(msg.sender, delegatee) with no signature. Under EIP-8151 ecrecover returns no address for an account with real code, so that holder's signed delegation stops at line 415 while its direct call keeps working; a 7702 delegation still recovers. At the block the token's state is here (totalSupply, symbol and gov answer at this address), gov is an EOA that holds nearly all of the supply, and it has delegated its votes to 0x785B9BcBBe35aff183CAbf60Eb4e14962b7100BE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-checking path for holders with real code: neither isValidSignature selector is in the proxy's code or the implementation's, and delegateBySig has no such branch (lines 414-418).
- Ruled out: another signed function on this token: ecrecover appears once in the whole source, in delegateBySig; there is no permit, and approve and transfer act for the caller only.
- Ruled out: a fixed gas amount on the recovery: the call is Solidity's ecrecover builtin, which forwards the gas the transaction gives it; no replay of this row exists to cite.
- Ruled out: the implementation being the contract in use: the token's state and supply are at this address (totalSupply, symbol and gov answer here) and implementation() names 0x68ae2fef, so the card is about this address and the implementation alone is not used on its own.
- Ruled out: the direct path needing a signature or a code-free caller: delegate from the governor returns without reverting at the block, and it takes only msg.sender.
- Ruled out: a rating above INFORMATIONAL: nothing is locked or taken; the holder keeps the direct call, so what stops is a gasless relay, not funds.
- Ruled out: a different root issue: the recovery is Solidity's ecrecover builtin (no fixed gas), the recovered address is compared with nothing rather than a stored key, and it acts for itself, so this is a signed shortcut beside a direct call.
- Ruled out: a claim about how often holders use delegateBySig: the card makes none, and no logs were read for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
