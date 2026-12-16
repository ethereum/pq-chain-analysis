---
id: fanc-9d370574-signed-shortcut-lost
format: 2
title: Delegation by signature recovers the signer with ECDSA
status: candidate
severity: INFORMATIONAL
justification: The signed delegation recovers with ecrecover and the holder's direct delegate call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d37057489ec025234d365287afa6df80869059a'
  name: FANC
  code: verified
  code_url: https://etherscan.io/address/0x9d37057489ec025234d365287afa6df80869059a#code
  copies: 3
  family: fc3df8f921f1e22ada062431e7f08de0
  upgradeable: 'no'
  admin: '0x5c1d42a33b00554ffc6d3458b9bdf6a9b576ac2c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: contract-name
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  line: 2739
  has: contract FANC is NBUNIERC20 {
  says: the contract declaration
  for:
  - name
- id: sig-head
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  line: 2831
  has: function delegateBySig(
  says: the signed delegation function's header
  for:
  - what
- id: sig-whole
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  lines:
  - 2831
  - 2872
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole body of delegateBySig recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  line: 2867
  has: address signatory = ecrecover(digest, v, r, s);
  says: the recovery line
  for:
  - evidence-1
  - justification
  - what
- id: act-sig
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  line: 2871
  has: return _delegate(signatory, delegatee);
  says: the recovered address is the delegator
  for:
  - evidence-1
  - justification
  - what
- id: direct-head
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  line: 2818
  has: function delegate(address delegatee) external {
  says: the direct delegate function's header
  for:
  - justification
  - what
- id: direct-act
  source: '0x9d37057489ec025234d365287afa6df80869059a'
  file: FANC.sol
  line: 2819
  has: return _delegate(msg.sender, delegatee);
  says: the direct call delegates for the caller
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x9d37057489ec025234d365287afa6df80869059a'
  says: the ERC-1271 selector bytes are not in the runtime code
  has: 1626ba7e
  absent: true
  for:
  - what
- id: owner
  call: '0x9d37057489ec025234d365287afa6df80869059a'
  fn: owner()(address)
  is: '0x5c1D42a33b00554FFC6d3458b9bdF6a9b576aC2C'
  says: owner() reads this address
  for:
  - what
- id: direct-call
  call: '0x9d37057489ec025234d365287afa6df80869059a'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x5c1D42a33b00554FFC6d3458b9bdF6a9b576aC2C'
  is: ''
  says: a direct delegate call from that address returns
  for:
  - what
- id: sig-ok
  call: '0x9d37057489ec025234d365287afa6df80869059a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '4102444800'
  - '28'
  - '0x594c905a9c8103102c86108893634ffa920a645c5a21d6917d63befe5465336d'
  - '0x5eccb9671b3cdab4923af478df952473f2f421ad17070aeafb3704f8ab267053'
  is: ''
  says: a signature of a throwaway key over nonce 0 returns
  for:
  - what
- id: sig-bad
  call: '0x9d37057489ec025234d365287afa6df80869059a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '28'
  - '0x594c905a9c8103102c86108893634ffa920a645c5a21d6917d63befe5465336d'
  - '0x5eccb9671b3cdab4923af478df952473f2f421ad17070aeafb3704f8ab267053'
  reverts_with: 'CORE::delegateBySig: invalid nonce'
  says: the same call with nonce 1 reverts
  for:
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
- who: Re138Z5x9d370574, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed delegation recovers with ecrecover and the holder''s direct delegate
    call is declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (FANC.sol:2867) and delegates for the signatory (2871); delegate() does it for msg.sender (2819); sig-ok returns, so the path is live at the block."
  claims: "45318af2d17aff7399b5499a8976180bcefde6be8fad6d116c1bb1e35932c48f"
related: []
---

## What happens

delegateBySig recovers the signer with ecrecover and delegates that address's votes. The runtime code lacks the ERC-1271 selector. A direct delegate call returns when sent from the address owner() reads. A call with a valid signature returns; with a changed nonce it reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x9d37057489ec025234d365287afa6df80869059a#code) recovers the signer with ecrecover and delegates for it.

## Reviewer notes

### Mechanism

sig-head and sig-whole read the whole delegateBySig body; ecrecover reads the recovery line and act-sig the line that passes the recovered address to the internal delegate function. direct-head and direct-act read the direct delegate function and its act line. no-1271 reads the runtime code without the ERC-1271 selector. sig-ok and sig-bad are one call with a throwaway key's signature and the same call with the nonce changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: sig-ok returns for a signature over nonce 0 and sig-bad reverts for nonce 1, so the signed path accepts a valid signature at the block; the deadline argument is the caller's and is not read.

### Questions

- The expiry argument of delegateBySig is chosen by the caller, so whether any real signature is still within its expiry is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
