---
id: rng-27f86204-fixed-gas-recovery
format: 2
title: Randomness proof check gives signature recovery a fixed 3,000 gas
status: confirmed
severity: LOW
justification: Fixed 3,000 gas on the recovery; the owner can switch the contract to the second callback path with
  a setting.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  name: RNG
  code: verified
  code_url: https://etherscan.io/address/0x27f86204b9280a5b77c9f6d013555c867aba9a6c#code
  copies: 1
  admin: '0x974655285b84a7042513b99714e3907991ab7aab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: The owner should switch to the second callback path (setUseOraclize/setRandao) before EIP-8151 activates.
evidence_level: source
checks:
- id: name
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1395
  has: contract RNG is usingOraclize, Ownable, Whitelist {
  says: the contract is called RNG
  for:
  - name
- id: gas
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1251
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery call to precompile 1 gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1116
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: the proof's signature is recovered through that call
  for:
  - what
- id: no-proxy
  storage: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: set-oraclize
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1470
  has: function setUseOraclize(bool _useOraclize) public onlyOwner {
  says: setUseOraclize can be called by the owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-randao
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1474
  has: function setRandao(address _randao) public onlyOwner {
  says: setRandao can be called by the owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1324
  has: require(msg.sender == owner, "");
  says: onlyOwner requires the caller to be owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-branch
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1449
  has: if (!useOraclize) {
  says: update takes the non-Oraclize branch when useOraclize is false
  for:
  - action
  - justification
  - what
- id: second-cb
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1436
  has: if (msg.sender != randao) revert("");
  says: the second callback accepts only the randao address
  for:
  - what
- id: owner
  call: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  fn: owner()(address)
  is: '0x974655285b84a7042513B99714E3907991ab7Aab'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x974655285b84a7042513b99714e3907991ab7aab'
  is: 19
  says: the owner has sent 19 transactions
  for:
  - action
- id: owner-code
  code: '0x974655285b84a7042513b99714e3907991ab7aab'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: cb-guard
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 1424
  has: if (msg.sender != oraclize_cbAddress()) revert("");
  says: the proof callback reverts for any sender other than oraclize_cbAddress()
  for:
  - evidence-3
  - what
- id: cb-return
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 821
  has: return oraclize.cbAddress();
  says: oraclize_cbAddress returns the stored oraclize contract's cbAddress
  for:
  - evidence-3
  - what
- id: oar-assign
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 280
  has: oraclize = OraclizeI(OAR.getAddress());
  says: the guard first sets oraclize to what the resolver's getAddress returns
  for:
  - evidence-3
  - what
- id: oar-decl
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 252
  has: OraclizeAddrResolverI OAR;
  says: OAR is the stored resolver
  for:
  - what
- id: oraclize-decl
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 251
  has: OraclizeI oraclize;
  says: oraclize is the stored Oraclize contract
  for:
  - what
- id: slot-oar
  storage: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: storage slot 1 holds the resolver address
  for:
  - what
- id: oar-code
  code: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  is: contract
  says: the resolver address holds code
  for:
  - what
- id: oar-get
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dBDc81a6edc94c720B0B88FB65dBD7e395fDcf6'
  says: the resolver names the Oraclize contract
  for:
  - what
- id: cb-zero
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: that contract names no callback address at the block
  for:
  - evidence-3
  - what
- id: oar-skip
  source: '0x27f86204b9280a5b77c9f6d013555c867aba9a6c'
  file: RNG.sol
  line: 276
  has: if ((address(OAR) == address(0)) || (getCodeSize(address(OAR)) == 0)) {
  says: the network is re-set only when the resolver is zero or has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-14
reviews:
- who: r-0x27f86204, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: PQ-14 CRITICAL (candidate): the recovery gets a constant 3,000 gas and no upgrade path was found,
    which the rating rule counts as dead for good whatever it holds today; the proof path is dormant now (callback
    sender reads zero); the first refuter''s disagreement on the rating was answered by a rewrite and the second
    refuter agreed.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Chain settled: __callback guard (RNG.sol:1424) -> oraclize_cbAddress under oraclizeAPI (276-280) -> resolver 0x1d3b names 0x3dBD, whose cbAddress reads 0; setters owner-only."
  claims: "405858f69257617e7e3247b72569723cd7ac57b65dc9c38cb582940c1a9ec725"
related: []
---

## What happens

The proof check recovers signatures with a constant 3,000 gas call. Its callback accepts only the address Oraclize's resolver names, which reads zero, so the proof path cannot run today. The owner can switch to a second callback path.

## Evidence

- [The recovery](https://etherscan.io/address/0x27f86204b9280a5b77c9f6d013555c867aba9a6c#code) calls the precompile with a constant 3,000 gas.
- [The setters](https://etherscan.io/address/0x27f86204b9280a5b77c9f6d013555c867aba9a6c#code) setUseOraclize and setRandao are owner-only.
- [The callback guard](https://etherscan.io/address/0x27f86204b9280a5b77c9f6d013555c867aba9a6c#code) compares its sender with the callback address of Oraclize's contract.

## Reviewer notes

### Mechanism

gas: the recovery call has a constant gas amount. verify: the proof's signature goes through it. cb-guard to oar-skip: the callback compares its sender with the callback address of the contract the resolver names, which reads zero. set-oraclize, set-randao, only-owner, owner: owner-only settings; update-branch and second-cb: the other path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-proxy and no-upgrade: the address is no proxy and has no upgrade function, but the owner's settings are an update path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
