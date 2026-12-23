---
id: oolongdelegator-ad082082-signed-shortcut-lost
format: 2
title: Oolong.Finance holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation stops for holders with real code; the direct delegate call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad0820827df41aa5e27b8b994db04837c0571540'
  name: OolongDelegator
  code: verified
  code_url: https://etherscan.io/address/0x450deff8cdc4349e984537429c16b553935b446d#code
  proxy_of: '0x450deff8cdc4349e984537429c16b553935b446d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd90010fe0bd036fbf854c6be16f2854cb6bfe7b6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate with a direct delegate call once their accounts take real code; delegateBySig refuses
  them.
evidence_level: source
checks:
- id: impl
  call: '0xad0820827df41aa5e27b8b994db04837c0571540'
  fn: implementation()(address)
  is: '0x450deFf8CdC4349e984537429c16B553935B446D'
  says: the token runs the implementation 0x450deff8
  for:
  - evidence-1
  - proxy_of
  - what
- id: fwd
  source: '0xad0820827df41aa5e27b8b994db04837c0571540'
  file: OolongDelegator.sol
  line: 731
  has: implementation.delegatecall(msg.data)
  says: the proxy forwards calls such as delegateBySig and delegate to its implementation by delegatecall
  for:
  - proxy_of
  - what
- id: sig
  source: '0x450deff8cdc4349e984537429c16b553935b446d'
  file: OolongDelegate.sol
  lines:
  - 398
  - 402
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover, refuses a zero result and delegates the signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x450deff8cdc4349e984537429c16b553935b446d'
  file: OolongDelegate.sol
  lines:
  - 349
  - 350
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own-balance
  source: '0x450deff8cdc4349e984537429c16b553935b446d'
  file: OolongDelegate.sol
  line: 468
  has: uint256 delegatorBalance = _yamBalances[delegator];
  says: the votes delegated are those of the holder's own balance
  for:
  - whose
- id: setimpl
  source: '0xad0820827df41aa5e27b8b994db04837c0571540'
  file: OolongDelegator.sol
  lines:
  - 396
  - 404
  has: 'require(msg.sender == gov, "YAMDelegator::_setImplementation: Caller must be gov");'
  says: gov can replace the implementation
  for:
  - admin
  - upgradeable
- id: gov
  call: '0xad0820827df41aa5e27b8b994db04837c0571540'
  fn: gov()(address)
  is: '0xd90010fe0bd036fbF854C6be16f2854Cb6bfe7B6'
  says: gov at the block is 0xd90010fe
  for:
  - admin
  - upgradeable
- id: nopermit
  selector: '0x450deff8cdc4349e984537429c16b553935b446d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the implementation has no EIP-2612 permit
  for:
  - notes
- id: supply
  call: '0xad0820827df41aa5e27b8b994db04837c0571540'
  fn: totalSupply()(uint256)
  is: '84000000000000000000000000'
  says: 'the proxy has its own state: 84,000,000 tokens'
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
- who: r-ad082082, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Oolong.Finance token proxy (84M supply) sends
    delegateBySig to implementation 0x450deff8, which checks it with ECDSA only (a zero recovery is rejected), with
    no ERC-1271 path; delegate works directly; there is no permit. Upgradeable through gov 0xd90010fe, a timelock
    with a 45,000 s delay. Holders and project not established. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover only (OolongDelegate.sol:398-402); delegate(msg.sender) stays direct (349-350); proxy forwards by delegatecall (OolongDelegator.sol:731)"
  claims: "e8b06dd53668a34eceb87740002d29db36b819b6ad079f7a4bd635db18c148b5"
related: []
---

## What happens

The Oolong.Finance token lets a holder delegate its votes by a direct call or by an ECDSA-signed message. A holder whose account takes real code can no longer delegate by signature; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x450deff8cdc4349e984537429c16b553935b446d#code) recovers the signer with ecrecover and delegates that signer's votes; it has no ERC-1271 path.
- [delegate](https://etherscan.io/address/0x450deff8cdc4349e984537429c16b553935b446d#code) delegates the caller's own votes with no signature.

## Reviewer notes

### Mechanism

The address is OolongDelegator, a YAM-style delegator: delegateBySig and delegate are forwarded by delegatecall (delegateAndReturn) to the implementation stored in `implementation`, 0x450deff8 (OolongDelegate). There, delegateBySig (lines 362-403) builds an EIP-712 digest, calls ecrecover, requires a non-zero signatory, checks and bumps nonces[signatory], checks expiry and calls _delegate(signatory, delegatee). Under EIP-8151 ecrecover returns zero for a signer with real code, so the call reverts with 'invalid signature'. delegate (lines 349-351) calls _delegate(msg.sender, delegatee), which a holder with real code can still call. _delegate moves the votes of the delegator's own balance (line 468). The token has no permit function. The proxy's own state at the block: name Oolong.Finance, symbol olo, totalSupply 84,000,000e18, yamsScalingFactor 1e18; gov is 0xd90010fe (a timelock contract whose admin() is 0x0f04dd...10c5, delay 45,000 s), which can replace the implementation through _setImplementation (line 397).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig (lines 398-402) has none, so signers with real code are refused rather than asked.
- Ruled out: a permit: the implementation's runtime code has no permit(address,address,uint256,uint256,uint8,bytes32,bytes32) selector.
- Ruled out: an unused address: the proxy holds its own initialized state (name, 84,000,000 supply, scaling factor 1e18) and points to 0x450deff8; the implementation alone is the uninitialized one.
- Ruled out: a rated issue: nothing breaks unless a holder moves its own account to real code; the recovery forwards all gas (Solidity ecrecover), and the contract holds no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
