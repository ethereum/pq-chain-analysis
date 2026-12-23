---
id: custodian-1789cca7-fixed-signer
format: 2
title: Dormant Gemini dollar ceiling custodian stalls if its signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until fewer than two fixed signers sign with plain keys; it guards a GUSD implementation no
  longer in use.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  name: Custodian
  project: gemini
  code: verified
  code_url: https://etherscan.io/address/0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb#code
  copies: 2
  family: 896bf7be63d1b53fd4f559ab048ff938
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Keep the three signer keys free of real code, or first move the old implementation's custodian (confirmCustodianChangeProxy).
evidence_level: source
checks:
- id: author
  source: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  file: Custodian.sol
  line: 21
  has: '@author  Gemini Trust Company, LLC'
  says: the verified source names Gemini Trust Company as author
  for:
  - project
  - what
  - whose
- id: rec1
  source: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  file: Custodian.sol
  lines:
  - 249
  - 250
  has: address signer1 = ecrecover(_requestMsgHash, _recoveryByte1, _ecdsaR1, _ecdsaS1);
  says: the first signature is recovered with ecrecover and must be in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  file: Custodian.sol
  lines:
  - 252
  - 254
  has: require(signer1 != signer2);
  says: the second signature is recovered with ecrecover, must be in the set and differ from the first
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  file: Custodian.sol
  line: 138
  has: signerSet[_signers[i]] = true;
  says: the signer set is written only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  source: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  file: Custodian.sol
  line: 275
  has: success = callbackAddress.call(callbackSelector, lockId);
  says: a completed unlock only calls back the co-operating contract
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  is: '0'
  says: the custodian holds no ETH
  for:
  - whose
- id: gas-all
  bytecode: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  has: 0191516020810390808403906000865af1
  says: the recovery CALL is given GAS, all remaining gas, not a constant
  for:
  - notes
- id: s1
  call: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  fn: signerSet(address)(bool)
  args:
  - '0xa94488c17686cefc08c1de70a4aeb6a2301599d9'
  is: 'true'
  says: 0xa94488c1 is a signer
  for:
  - notes
- id: s2
  call: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  fn: signerSet(address)(bool)
  args:
  - '0x3af7a2ff52c6e2388bac918b3776b82c99b5f268'
  is: 'true'
  says: 0x3af7a2ff is a signer
  for:
  - notes
- id: s3
  call: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  fn: signerSet(address)(bool)
  args:
  - '0x6ff0408efc41b2250c9e9ff820b9fac593f50191'
  is: 'true'
  says: 0x6ff0408e is a signer
  for:
  - notes
- id: s1-code
  code: '0xa94488c17686cefc08c1de70a4aeb6a2301599d9'
  is: empty
  says: signer 0xa94488c1 has no code
  for:
  - action
- id: s2-code
  code: '0x3af7a2ff52c6e2388bac918b3776b82c99b5f268'
  is: empty
  says: signer 0x3af7a2ff has no code
  for:
  - action
- id: s3-code
  code: '0x6ff0408efc41b2250c9e9ff820b9fac593f50191'
  is: empty
  says: signer 0x6ff0408e has no code
  for:
  - action
- id: pl-cust
  call: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  fn: custodian()(address)
  is: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  says: the print limiter names this custodian
  for:
  - evidence-2
  - what
- id: pl-ceiling
  source: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  file: PrintLimiter.sol
  line: 1155
  has: function confirmCeilingRaise(bytes32 _lockId) public onlyCustodian {
  says: only the custodian confirms a raise of the print limiter's supply ceiling
  for:
  - evidence-2
  - what
  - whose
- id: last-ceiling
  call: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  fn: lastCompletedIdxs(address,bytes4)(uint256)
  args:
  - '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  - '0x12460fdd'
  is: '9'
  says: request 9 completed confirmCeilingRaise on the print limiter
  for:
  - what
- id: pl-impl
  call: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  fn: erc20Impl()(address)
  is: '0x6704ba24b8640BCcEe6BF2fd276a6a1b8EdF4Ade'
  says: the print limiter prints through implementation 0x6704ba24
  for:
  - evidence-2
  - justification
  - what
- id: proxy-impl
  call: '0x056fd409e1d7a124bd7017459dfea2f387b6d5cd'
  fn: erc20Impl()(address)
  is: '0x483A1E7F16F46266400f1bAF7abdF445c8D140A2'
  says: the GUSD proxy now uses another implementation
  for:
  - evidence-2
  - justification
  - what
- id: store-impl
  call: '0xc42b14e49744538e3c239f8ae48a1eaaf35e68a0'
  fn: erc20Impl()(address)
  is: '0x483A1E7F16F46266400f1bAF7abdF445c8D140A2'
  says: the GUSD store now accepts only that other implementation
  for:
  - justification
  - what
- id: gusd-name
  call: '0x056fd409e1d7a124bd7017459dfea2f387b6d5cd'
  fn: name()(string)
  is: Gemini dollar
  says: the proxy is the Gemini dollar token
  for:
  - project
  - what
- id: cust-proxy
  call: '0x056fd409e1d7a124bd7017459dfea2f387b6d5cd'
  fn: custodian()(address)
  is: '0x39dC6ED3e8D762F69A84AaCBD31c4ee872b0699c'
  says: GUSD's custodian is account 0x39dc6ed3
  for:
  - what
- id: newcust-nonce
  nonce: '0x39dc6ed3e8d762f69a84aacbd31c4ee872b0699c'
  is: 2
  says: 'GUSD''s custodian has sent transactions: a live key'
  for:
  - what
- id: confirm-impl-proxy
  source: '0x056fd409e1d7a124bd7017459dfea2f387b6d5cd'
  file: .sol
  lines:
  - 223
  - 224
  has: erc20Impl = getImplChangeReq(_lockId);
  says: the GUSD proxy's custodian can install a proposed implementation
  for:
  - what
- id: confirm-impl-store
  source: '0xc42b14e49744538e3c239f8ae48a1eaaf35e68a0'
  file: ERC20Store.sol
  lines:
  - 223
  - 224
  has: erc20Impl = getImplChangeReq(_lockId);
  says: the GUSD store's custodian can install a proposed implementation
  for:
  - what
- id: only-custodian
  source: '0x056fd409e1d7a124bd7017459dfea2f387b6d5cd'
  file: .sol
  line: 83
  has: require(msg.sender == custodian);
  says: onlyCustodian lets only the current custodian confirm
  for:
  - what
- id: old-impl-cust
  call: '0x6704ba24b8640bccee6bf2fd276a6a1b8edf4ade'
  fn: custodian()(address)
  is: '0x72519fa6cd095C99d5d67e31ddc117409Bc5c047'
  says: the old implementation's custodian is the print limiter
  for:
  - what
- id: lim-cust
  call: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  fn: custodian()(address)
  is: '0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb'
  says: the print limiter's custodian is this contract
  for:
  - notes
- id: lim-base
  source: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  file: PrintLimiter.sol
  line: 1047
  has: contract PrintLimiter is LockRequestable {
  says: the limiter does not inherit CustodianUpgradeable
  for:
  - notes
- id: lim-no-change
  bytecode: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  has: 15b21082
  absent: true
  says: 'no requestCustodianChange in the limiter: its custodian cannot be changed'
  for:
  - action
- id: lim-proxy-fn
  source: '0x72519fa6cd095c99d5d67e31ddc117409bc5c047'
  file: PrintLimiter.sol
  line: 1222
  has: function confirmCustodianChangeProxy(bytes32 _lockId) public onlyCustodian {
  says: this custodian can confirm a custodian change of the old implementation
  for:
  - action
- id: old-has-change
  bytecode: '0x6704ba24b8640bccee6bf2fd276a6a1b8edf4ade'
  has: 15b21082
  says: the old implementation accepts custodian change requests
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1789cca7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: a new custodian cannot be installed on the print limiter (no custodian change); the card
    should say to keep the signers free of real code or, before any signer migrates, move the old implementation''s
    custodian off the limiter with confirmCustodianChangeProxy (the card was edited after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gemini dollar Custodian (verified; project backed by its @author Gemini Trust Company line):
    requests need 2 of 3 signers fixed in the constructor (all without code), recovered with all gas, no ERC-1271;
    it controls the old GUSD print limiter, which GUSD no longer uses (dormant; GUSD''s live custodian could switch
    back). Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter''s objection was accepted: the print limiter cannot
    change its custodian, so the action now says to move the old implementation''s custodian with confirmCustodianChangeProxy
    before a signer migrates, with the refuter''s checks added.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gemini dollar Custodian (verified; project backed by its @author Gemini Trust Company line): requests need 2 of 3 signers fixed in the constructor (all without code), recovered with all gas, no ERC..."
  claims: "f2bb9cf562b06d43954552ea1a6243068017d5dc14db6213816e3bab3e91fe95"
related: []
---

## What happens

This Gemini dollar custodian acts when two of its fixed signers sign. It raises the print ceiling for a GUSD implementation the token no longer uses. GUSD's custodian can restore that implementation. A signer whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [completeUnlock](https://etherscan.io/address/0x1789cca7430aacbdb7c89f9b5695a9c06e4764eb#code) recovers two signatures with ecrecover and accepts only signers set at deployment.
- The [print limiter](https://etherscan.io/address/0x72519fa6cd095c99d5d67e31ddc117409bc5c047#code) it controls raises its ceiling only on this custodian's call, for an implementation GUSD no longer uses.

## Reviewer notes

### Mechanism

requestUnlock (lines 165-210) stores a request with a callback; the primary 0xd24400ae8bfebb18ca49be86258a3c749cf46853 requests with the default time lock, anyone else pays 1 ether. completeUnlock (lines 228-283) recovers two signatures with ecrecover (lines 249, 252), requires both in signerSet and distinct, waits out the time lock, then calls the callback (line 275). signerSet is written only in the constructor (line 138); the creation arguments name three signers, all in the set, without code and with nonce 0. The print limiter 0x72519fa6 names this custodian; confirmCeilingRaise (line 1155) is onlyCustodian, and lastCompletedIdxs shows request 9 was a completed ceiling raise there. The limiter's erc20Impl is 0x6704ba24, whose custodian is the limiter, but the GUSD proxy and store now use 0x483a1e7f, whose custodian is another limiter. GUSD's custodian 0x39dc6ed3 (no code, nonce 2) can confirm an implementation change on the proxy and store (lines 223-224, onlyCustodian line 83); pointing them back at 0x6704ba24 would make this custodian decide GUSD's print ceiling again. If fewer than two signers still recover, completeUnlock reverts. The contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: both ecrecover calls pass GAS (all remaining gas) to CALL (bytecode check gas-all), so nothing breaks with nobody migrating; no fixed-gas-recovery row exists for this address.
- Ruled out: an ERC-1271 path or a signer setter: completeUnlock has none (lines 228-283) and signerSet is written only in the constructor (line 138).
- Ruled out: not-affected as unused: GUSD's current custodian, a live account, can point the token back at the implementation this custodian controls through the print limiter; a dormant path a live key could reopen keeps its notice.
- Ruled out: the copy with the same code, 0x9a7b5f6e453d0cda978163cb4a9a88367250a52d (the retired GUSD custodian), has its own card; this card covers this address only.
- Ruled out: requests 10 to 12 and other callback targets: their targets need logs; the confirmPrintProxy and confirmCustodianChangeProxy callbacks on the limiter were never completed (lastCompletedIdxs 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
