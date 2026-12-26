---
id: fogdistributor-c6355578-fixed-signer
format: 2
title: FOG claims stop if the fixed verifier's account takes real code
status: confirmed
severity: CRITICAL
justification: Receivers send the fixed verifier's signature; only the verifier's own account can vouch, and nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  name: FOGDistributor
  code: verified
  code_url: https://etherscan.io/address/0xc6355578905e5954d8f85e44a5b33d18c7fdf775#code
  copies: 2
  family: 8a30918dd4be45d946e0cdee8d5a46d5
  upgradeable: 'no'
  admin: '0xf782cb0cfe0e973ae6017bc0988b5064b7e26f78'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Deploy a new distributor with a replaceable verifier and move any tokens there before the verifier account
  takes real code.
evidence_level: source
checks:
- id: immut
  source: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  file: contracts/FOGDistributor.sol
  line: 14
  has: address public immutable verifier;
  says: the verifier is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  file: contracts/FOGDistributor.sol
  line: 37
  has: verifier = verifier_;
  says: the verifier is set only in the constructor
  for:
  - justification
- id: recover
  source: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  file: contracts/FOGDistributor.sol
  line: 57
  has: address signer = ECDSA.recover(digest, signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  file: contracts/FOGDistributor.sol
  line: 59
  has: if (signer != verifier) revert InvalidSignature();
  says: a claim reverts unless the recovered signer is the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  file: contracts/FOGDistributor.sol
  line: 62
  has: token.transfer(receiver, amount);
  says: a valid claim transfers tokens to the receiver
  for:
  - what
- id: open
  source: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  file: contracts/FOGDistributor.sol
  lines: [40, 45]
  has: ') external nonReentrant {'
  says: claim has no caller check, so the receiver sends the verifier's signature in its own transaction
  for:
  - justification
  - what
- id: token
  call: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  fn: token()(address)
  is: '0x67CEe2159c5aE5400b0598E9a2bEEED3B4C25A11'
  says: the distributed token
  for:
  - what
- id: vcode
  code: '0xf780529c69b0868d204131d37a54620e0b14b3fd'
  is: delegation
  says: the verifier account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: vaddr
  call: '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  fn: verifier()(address)
  is: '0xF780529C69B0868d204131d37A54620e0b14B3fD'
  says: the verifier at the block
  for:
  - what
- id: bal
  call: '0x67cee2159c5ae5400b0598e9a2beeed3b4c25a11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc6355578905e5954d8f85e44a5b33d18c7fdf775'
  is: '0'
  says: the distributor holds no FOS at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c6355578, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FOGDistributor pays FOS to a receiver when its immutable verifier (an EIP-7702-delegated account,
    which still recovers) signs the claim with ECDSA; no setter, no ERC-1271 path, no rescue. Re-rated MEDIUM ->
    INFORMATIONAL PQ-17 (migration notice: breaks only if the verifier moves its account to real code; it holds
    no FOS at the block). Fix: a new distributor with a new verifier before the verifier migrates. Refuter agreed
    on every attempt; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA.recover == immutable verifier (FOGDistributor.sol 14,37,57,59); claim is the only function, no ERC-1271 or setter"
  claims: "52d98967f5fda292771bf71d00917548ce81d975834c57eecf1c4898fd36f9bb"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (FOGDistributor.sol:40-65) pays the receiver only if ECDSA.recover equals the immutable verifier (14, 37, 59); no setter or rescue, so receivers lose and cannot make it vouch"
  claims: "77e8c7dfba1e0a1dcb508caf1a87d524d50225b9e3bd96ffc0eb850e84bec6ca"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "87859a0aa1f52fdee5bcf1c3a5bec4d79c9677e762312a178f3c7e84d3b95000"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks and header facts re-ran ok, no other card covers this issue; the verifier is immutable and the contract has no setter or upgrade: CRITICAL by R3/R4."
  claims: "87859a0aa1f52fdee5bcf1c3a5bec4d79c9677e762312a178f3c7e84d3b95000"
related: []
---

## What happens

The distributor pays FOS to a receiver on a claim signed by a verifier fixed in the code; any caller may send it, so receivers send it themselves. If the verifier's account takes real code, claims fail: a warm signer does not help, and only the verifier's own account can vouch. It holds no FOS now.

## Evidence

- [claim](https://etherscan.io/address/0xc6355578905e5954d8f85e44a5b33d18c7fdf775#code) recovers the signer with ECDSA and reverts unless it equals the immutable verifier.

## Reviewer notes

### Mechanism

claim (lines 40-65) builds an EIP-712 digest of receiver, amount and deadline, recovers it with ECDSA.recover and reverts InvalidSignature unless the result equals verifier, an immutable set in the constructor (lines 14, 37). On success it transfers the amount of the immutable token. There is no setter for verifier and no ERC-1271 path. The verifier 0xF780529C69B0868d204131d37A54620e0b14B3fD is an account with an EIP-7702 delegation (nonce 16), which still recovers under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path or a setter for the verifier: the contract has only claim (lines 40-65) and inherited Ownable2Step functions.
- Ruled out: a proxy or upgrade path: the tool found none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: receivers send the fixed verifier's signature, and only the verifier's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
