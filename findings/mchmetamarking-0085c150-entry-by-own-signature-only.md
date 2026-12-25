---
id: mchmetamarking-0085c150-entry-by-own-signature-only
format: 2
title: Land owners lose signed marks if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only an operator sends executeMarkMetaTx, so a land owner whose account takes real code cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  name: MCHMetaMarking
  code: verified
  code_url: https://etherscan.io/address/0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell land owners to submit their marks before their account takes real code; only an operator sends executeMarkMetaTx.
evidence_level: source
checks:
- id: mark
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  lines:
  - 184
  - 185
  has: external onlyOperator() {
  says: executeMarkMetaTx can be sent only by an operator
  for:
  - evidence-1
  - what
- id: op
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  lines:
  - 113
  - 115
  has: require(isOperator(msg.sender));
  says: onlyOperator requires the caller to be an operator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: encode
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  line: 187
  has: bytes32 encodedData = encodeData(_from, _markAt, _uid, _primeUntil, _landType, _nonce, msg.sender);
  says: the signed data includes the operator as relayer
  for:
  - what
- id: recover
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  lines:
  - 179
  - 182
  has: return ECDSA.recover(data, _sig);
  says: recover calls ECDSA.recover
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  line: 51
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-2
  - what
- id: cmp
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  line: 189
  has: require(signer == _from, "signer != _from");
  says: the recovered signer must equal the named from address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: force
  source: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  file: MCHMetaMarking.sol
  lines:
  - 195
  - 197
  has: function forceMark(address _user, int64 _markAt, uint32 _uid, int64 _primeUntil, uint8 _landType) external
    onlyOperator() {
  says: forceMark is operator-only too
  for:
  - evidence-3
  - what
- id: isop
  call: '0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa'
  fn: isOperator(address)(bool)
  args:
  - '0x51C36baAa8b0e6CF45e2E1A77E84E3c0D1713F97'
  is: true
  says: an operator is set at the block
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0085c150, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MCHMetaMarking, verified source: land owners sign marking data; executeMarkMetaTx is onlyOperator,
    recovers the signer with ECDSA and requires it to equal the named from (the signed data includes msg.sender,
    the operator); forceMark is operator-only too. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only
    an operator sends executeMarkMetaTx, so a land owner whose account takes real code cannot vouch; it loses the
    mark. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMarkMetaTx is onlyOperator and requires ecrecover to equal _from; checks pass."
  claims: "e2fecbb007efc1e4b5c4c38927ca0c0f85873287bbfd8c5d3c9b84c522b2ab28"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An operator sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "38ce2c2dfc1107706f7b11b96160487674eaeb1126a39872dcddd332390e9260"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mark and op show only an operator sends executeMarkMetaTx and nothing on the path pays it: no-vouch holds"
  claims: "38ce2c2dfc1107706f7b11b96160487674eaeb1126a39872dcddd332390e9260"
related: []
---

## What happens

Land owners sign marking data that an operator submits. executeMarkMetaTx is operator-only, recovers the signer with ECDSA and requires it to equal the named from address. A land owner whose account takes real code cannot vouch and loses the mark; forceMark is operator-only too.

## Evidence

- [executeMarkMetaTx](https://etherscan.io/address/0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa#code) is onlyOperator, recovers the signer with ECDSA and requires it to equal _from.
- [recover](https://etherscan.io/address/0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa#code) calls ECDSA.recover, which calls ecrecover.
- [forceMark](https://etherscan.io/address/0x0085c150c1eb0e084e50a80bea91bc414aa6cbaa#code) is operator-only too; an operator is set at the block.

## Reviewer notes

### Mechanism

executeMarkMetaTx carries onlyOperator (isOperator(msg.sender)). It requires nonces[_from]+1 == _nonce, encodes address(this), _from, the mark fields, nonce and _relayer = msg.sender, then calls recover(encodedData, _sig), which applies ECDSA.toEthSignedMessageHash and ECDSA.recover; the ECDSA library calls ecrecover. It requires signer == _from, records the mark and increments nonces[_from]. Only an operator can send executeMarkMetaTx, which records the mark and pays nobody, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The constructor adds 0x51C36baAa8b0e6CF45e2E1A77E84E3c0D1713F97 as an operator, and isOperator returns true for it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call to mark: forceMark is also onlyOperator, so the operator sends every mark.
- Ruled out: No funds are held at the address; the loss is the signed mark.
- Ruled out: State at the block: an operator is set and nonces[_from]+1 works for any account.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's sender ruling of 2026-12-23: an operator sends the call and earns nothing, so it stays no-vouch.
