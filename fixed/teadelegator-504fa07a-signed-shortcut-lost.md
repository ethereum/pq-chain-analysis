---
id: teadelegator-504fa07a-signed-shortcut-lost
format: 2
title: TEA holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and it can then still call delegate
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  name: TEADelegator
  code: bytecode
  code_url: https://etherscan.io/address/0x504fa07ad26bf82455bc67653e8aadb19d25fee3#code
  proxy_of: '0x4caad5339bd4189415d9b121a559003d0a1d356f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcb985171332809b0c38addea29e0bc3efb330af0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call delegate from the account itself instead of signing delegateBySig once the account takes real code.
evidence_level: bytecode
checks:
- id: sig
  source: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  file: TEADelegator.sol
  line: 413
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sigdel
  source: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  file: TEADelegator.sol
  line: 417
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  file: TEADelegator.sol
  lines:
  - 364
  - 365
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-call
  call: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: []
  says: a direct delegate call from an arbitrary account succeeds at the block
  for:
  - action
  - justification
  - what
- id: runs-sig
  call: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'TEA::delegateBySig: invalid signature'
  says: delegateBySig at this address runs the signature check of the verified code
  for:
  - evidence-2
  - what
- id: impl
  call: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  fn: implementation()(address)
  is: '0x4caad5339bd4189415d9b121a559003d0a1d356f'
  says: the token forwards to this implementation
  for:
  - evidence-2
  - proxy_of
- id: impl-str
  bytecode: '0x4caad5339bd4189415d9b121a559003d0a1d356f'
  has: 5445413a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: the implementation carries delegateBySig's revert text
  for:
  - evidence-2
- id: forward
  source: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  file: TEADelegator.sol
  line: 1370
  has: implementation.delegatecall(msg.data);
  says: calls are forwarded to the stored implementation by delegatecall
  for:
  - proxy_of
- id: setimpl
  source: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  file: TEADelegator.sol
  line: 1036
  has: 'require(msg.sender == gov, "TEADelegator::_setImplementation: Caller must be gov");'
  says: only gov can replace the implementation
  for:
  - admin
  - upgradeable
- id: gov
  call: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  fn: gov()(address)
  is: '0xcb985171332809b0c38addea29e0bc3efb330af0'
  says: gov is a timelock contract at the block
  for:
  - admin
  - upgradeable
- id: balances
  source: '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  file: TEADelegator.sol
  line: 660
  has: _teaBalances[msg.sender] = _teaBalances[msg.sender].sub(teaValue);
  says: balances and their votes belong to the holders, who move them themselves
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x504fa07ad26bf82455bc67653e8aadb19d25fee3'
  is: 0
  says: the token contract itself holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-504fa07a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TEA token (delegator proxy, implementation judged from bytecode): delegateBySig accepts only
    what ecrecover returns, no ERC-1271 selector; delegate works directly. LOW to INFORMATIONAL: a migration notice
    for holders, a candidate on bytecode. Corrected the old note: this address holds 0 TEA, not the supply. The
    refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig accepts only what ecrecover returns, a bad signature is rejected at that check, the implementation has no ERC-1271 selector, and delegate works by direct call. A candidate INFORMATIONAL notice fits bytecode evidence."
  claims: "f6462b3fc0d5348a637e62b3ee1575a9af79b1db5df6bec260474d2c2d58ee21"
related: []
---

## What happens

TEA lets a holder delegate its votes with an ECDSA signature that anyone can submit, or by calling delegate itself. A holder whose account takes real code can no longer sign; it still delegates by a direct call, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x504fa07ad26bf82455bc67653e8aadb19d25fee3#code) recovers the signer with ecrecover and moves its votes; delegate does the same for the caller.
- The token runs [this implementation](https://etherscan.io/address/0x4caad5339bd4189415d9b121a559003d0a1d356f#code), which answers a bad delegateBySig signature with this code's error.

## Reviewer notes

### Mechanism

The address is a TEADelegator: it keeps the token's state and forwards delegateBySig and delegate to the implementation stored in implementation (0x4caad533...) by delegatecall (lines 1282-1301, 1369-1370). The implementation's code carries the TEADelegate revert strings, and a call with a bad signature to this address reverts with 'TEA::delegateBySig: invalid signature'. delegateBySig (lines 377-418) builds the EIP-712 digest, recovers the signatory with ecrecover, checks the nonce and expiry and calls _delegate(signatory, delegatee). delegate (lines 364-366) calls _delegate(msg.sender, delegatee) with no signature, and a call from an arbitrary address succeeds at the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's signed delegation fails while its direct call keeps working. The votes feed a GovernorAlpha (0x6cd5c9c3...) whose tea() is this token and whose timelock (0xcb985171...) is this token's gov, the only caller of _setImplementation (line 1036).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: delegateBySig has none (lines 413-417).
- Ruled out: an unused implementation: this address holds its own initialized state (name() is TEA, implementation() set) and answers calls itself.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover builtin, which forwards the available gas; no replay or rated issue was found for this address.
- Ruled out: the old note's claim that the address holds the whole TEA supply: balanceOf(this address) is 0 and it holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
