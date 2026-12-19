---
id: contract-8a727d05-signed-shortcut-lost
format: 2
title: BENTO token holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed delegateBySig path; the direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  code: bytecode
  code_url: https://etherscan.io/address/0x8a727d058761f021ea100a1c7b92536ac27b762a#code
  proxy_of: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3adb1ba3b077e590947e33fd23fb7cb4d868b332'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to use delegate directly; the signed delegateBySig call stops
  working for them.
evidence_level: bytecode
checks:
- id: impl-code
  code: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  is: contract
  bytes: 12662
  says: the implementation address holds 12,662 bytes of contract code
  for:
  - evidence-1
- id: impl-call
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: implementation()(address)
  is: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  says: implementation() at this address returns the implementation
  for:
  - evidence-2
  - proxy_of
- id: impl-slot
  storage: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  slot: '0x10'
  is: '0x000000000000000000000000320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  says: slot 0x10 of this address stores the implementation
  for:
  - evidence-2
  - proxy_of
- id: name
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: name()(string)
  is: Sumo Protocol
  says: the token name at this address is Sumo Protocol
  for:
  - evidence-2
- id: symbol
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: symbol()(string)
  is: BENTO
  says: the token symbol at this address is BENTO
  for:
  - evidence-2
  - what
- id: decimals
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals at the block
  for:
  - evidence-2
- id: supply
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: totalSupply()(uint256)
  is: 10325000000000000000000000
  says: the token has a supply of 10,325,000 at the block
  for:
  - evidence-2
  - what
- id: holder
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89e83374cf8b08f060077591e212cabc4b5ae86c'
  is: 60226818823872984631778
  says: the incentivizer contract holds BENTO at the block
  for:
  - evidence-3
  - what
- id: bysig-impl
  selector: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-impl
  selector: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: delegate(address)
  says: the implementation code has a direct delegate function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes-fn
  selector: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: getCurrentVotes(address)
  says: the implementation code tracks delegated votes
  for:
  - what
- id: sig-effect
  call: '0x000000000000000000000000000000000000beef'
  data: '0x00000000'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x63c3cda52060e01b610140527f00000000000000000000000000000000000000000000000000000000000000aa610144526000610164527fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61018452601c6101a4527fc68e689314dbd78c885d7668d5bb409db9927f2e627054601bd82a21a57e1fd66101c4527f164cb44c485f1f322a3f3c995d8922f13ef9ec0514824b7025c4408b9132843a6101e4526000600060c46101406000738a727d058761f021ea100a1c7b92536ac27b762a5af15063587cde1e60e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf61014452602061020060246101406000738a727d058761f021ea100a1c7b92536ac27b762a5af150637ecebe0060e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf61014452602061022060246101406000738a727d058761f021ea100a1c7b92536ac27b762a5af1506040610200f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid delegateBySig records 0xaa as the signer's delegate and nonce 1
  for:
  - evidence-3
  - justification
  - what
- id: direct-effect
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x00000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x635c19a95c60e01b610140527f00000000000000000000000000000000000000000000000000000000000000aa610144526000600060246101406000738a727d058761f021ea100a1c7b92536ac27b762a5af15063587cde1e60e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf61014452602061020060246101406000738a727d058761f021ea100a1c7b92536ac27b762a5af150637ecebe0060e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf61014452602061022060246101406000738a727d058761f021ea100a1c7b92536ac27b762a5af1506040610200f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000'
  says: a direct delegate call records 0xaa as the caller's delegate and leaves the nonce 0
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: gov
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: gov()(address)
  is: '0x3adb1ba3b077e590947e33fd23fb7cb4d868b332'
  says: the token's governance address is 0x3adb1ba3b077e590947e33fd23fb7cb4d868b332
  for:
  - admin
  - upgradeable
- id: gov-code
  code: '0x3adb1ba3b077e590947e33fd23fb7cb4d868b332'
  is: empty
  says: the governance address holds no code at the block
  for:
  - upgradeable
- id: gov-nonce
  nonce: '0x3adb1ba3b077e590947e33fd23fb7cb4d868b332'
  min: 1
  says: the governance address has sent transactions and is live
  for:
  - upgradeable
- id: setimpl-gov
  call: '0x3adb1ba3b077e590947e33fd23fb7cb4d868b332'
  data: '0x555bcc4000000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x3adb1ba3b077e590947e33fd23fb7cb4d868b332':
      code: '0x366000600037600060003660006000738a727d058761f021ea100a1c7b92536ac27b762a5af150635c60da1b60e01b61014052602061020060046101406000738a727d058761f021ea100a1c7b92536ac27b762a5af1506020610200f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000aa'
  says: the gov account can change the implementation pointer to a new address
  for:
  - upgradeable
- id: setimpl-other
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: _setImplementation(address,bool,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - false
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Caller must be gov
  says: any other caller is refused when changing the implementation
  for:
  - upgradeable
- id: no-permit
  bytecode: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  has: d505accf
  absent: true
  says: the implementation code holds no EIP-2612 permit selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8a727d05, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BENTO token proxy at 0x8a727d058761f021ea100a1c7b92536ac27b762a stores implementation 0x320ec0432cbb4f5ddd755e9564c0eadf305f5723
    at slot 0x10 and implementation() returns it; it is unverified bytecode, so this is a candidate with bytecode
    evidence. delegateBySig recovers the signer with ecrecover and sets that signer''s delegate, beside a direct
    delegate call; no ERC-1271 selector is present. A holder whose account takes real code loses only the signed
    path, so this is INFORMATIONAL PQ-19 (liveness). The token has supply and holders at the block; the proxy is
    upgradeable by gov 0x3adb1b.... Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: the proxy stores the implementation at slot 0x10, delegateBySig and delegate are present, no ERC-1271 selector exists, and the token has supply and holders; the candidate PQ-19 notice from bytecode follows."
  claims: "fe40b6d0de56058318e4580cc66eb5ea6dbf5ba1762b99a45fe4365365472427"
related: []
---

## What happens

This BENTO token has a supply and holders; a holder delegates its votes with an ECDSA-signed delegateBySig call or with a direct delegate call. A holder whose account takes real code loses delegateBySig; an EIP-7702 delegation keeps working, and the direct delegate call still works.

## Evidence

- [Implementation code](https://etherscan.io/address/0x320ec0432cbb4f5ddd755e9564c0eadf305f5723#code): delegateBySig and delegate are present, and no ERC-1271 selector is in the 12,662-byte code.
- [Proxy](https://etherscan.io/address/0x8a727d058761f021ea100a1c7b92536ac27b762a#code): implementation() returns 0x320ec0432cbb4f5ddd755e9564c0eadf305f5723, slot 0x10 holds it; name Sumo Protocol, symbol BENTO, totalSupply 10,325,000, 18 decimals.
- [Token holders](https://etherscan.io/address/0x8a727d058761f021ea100a1c7b92536ac27b762a#code): the incentivizer contract holds BENTO; a valid delegateBySig sets the signer's delegate and a direct delegate call sets the caller's.

## Reviewer notes

### Mechanism

Address 0x8a727d058761f021ea100a1c7b92536ac27b762a is the BENTO token proxy: name Sumo Protocol, symbol BENTO, 18 decimals, totalSupply 10,325,000. Its slot 0x10 stores implementation 0x320ec0432cbb4f5ddd755e9564c0eadf305f5723 and implementation() returns it; token calls are delegated to that code. The implementation has delegateBySig (0xc3cda520) and delegate (0x5c19a95c), and no ERC-1271 selector. delegateBySig recovers the signer from an EIP-712 Delegation signature and sets delegates[signer] to the delegatee and increments nonces[signer]: a valid signature from key 0x7e5f... at the block records delegate 0xaa and nonce 1. delegate sets delegates[msg.sender]: a direct call from the same address records delegate 0xaa and leaves the nonce 0. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so delegateBySig fails for such a holder; the direct delegate call still works and nothing is locked. The proxy is upgradeable: gov 0x3adb... (an empty-code account with transactions) can call _setImplementation and change slot 0x10; other callers revert. The address holds no ETH and no priced tokens; BENTO holders rely on it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation code (no-1271, no-1271-legacy).
- Ruled out: Unused implementation: this address is the proxy in use; its name, symbol and totalSupply are set and the incentivizer holds BENTO (name, symbol, supply, holder).
- Ruled out: Direct path missing: delegate sets the caller's delegate at the block (direct-effect), beside the signed delegateBySig path (sig-effect).
- Ruled out: Path closed: a valid EIP-712 delegateBySig succeeds at the block and sets the signer's delegate and nonce (sig-effect); no pause or guard is on it.
- Ruled out: Fixed gas: the implementation's one STATICCALL to the ecrecover precompile forwards all gas; no replay or gas finding is claimed.
- Ruled out: Wrong code: this address is the proxy; its slot 0x10 and implementation() name 0x320ec..., and the signed and direct calls were run against this address (impl-slot, impl-call, sig-effect, direct-effect).
- Ruled out: No other signed shortcut: the implementation has one STATICCALL to precompile 0x01 (ecrecover) and no EIP-2612 permit selector (no-permit).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
