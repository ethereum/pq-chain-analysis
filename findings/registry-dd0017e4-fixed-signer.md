---
id: registry-dd0017e4-fixed-signer
format: 2
title: 'Paid checks return no result if the registry''s fixed signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Users pay for a check whose result needs the fixed signer; they can''t make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  name: Registry
  code: verified
  code_url: https://etherscan.io/address/0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: 'Move to a registry with a new result signer, and stop taking requests here, before the signer''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  file: src/Registry.sol
  line: 581
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(attestationDigest(a), v, r, s);
  says: _check recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  file: src/Registry.sol
  line: 582
  has: if (err != ECDSA.RecoverError.NoError || signer == address(0) || signer != attester) return 2;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  file: src/Registry.sol
  line: 234
  has: attester = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  fn: attester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: A signer fixed at deployment is 0x5598aa9146215bc13eb26f2c692ad1461fd32982 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x62ae440aba951eafc873c7f81ab85f7c6b195f68f608830efe67122e549c8576'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  file: 'src/Registry.sol'
  line: 501
  has: 'if (msg.sender != address(intake)) revert NotIntake();'
  says: 'only the intake contract sends the result'
  for:
  - what
  - justification
  - notes
- id: user-pays
  source: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  file: 'src/Registry.sol'
  line: 672
  has: 'imd.safeTransferFrom(msg.sender, address(this), price);'
  says: 'the caller pays the price when it asks'
  for:
  - what
  - justification
  - evidence-1
- id: missed
  source: '0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb'
  file: 'src/Registry.sol'
  lines: [510, 515]
  has: 'emit Missed(requestId, p.traitId, reason);'
  says: 'a refused result is marked missed and nothing is stored'
  for:
  - what
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user pays in requestSharedFact, and onResult marks a result missed unless the constructor-set attester signed it, with no refund"
  claims: "19c97498174679f3bba745b5af812abd08ae5281a3c76815dc80efa21da5ef93"
related: []
---

## What happens

Users pay this registry in IMD tokens to have a fact checked, and it stores the result only when a key set at deployment signed it. If that key's account takes real code, each result is discarded as missed: the user has paid and gets nothing. Users can't make the key vouch.

## Evidence

- [requestSharedFact](https://etherscan.io/address/0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb#code) takes the price from the caller up front and sends it on with the request.
- [onResult](https://etherscan.io/address/0xdd0017e40f1a5fe514d15d108ce01eb52f2a5edb#code) recovers the result's signer with ECDSA; another signer, or none, marks the request missed and stores nothing.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code; no function replaces it.

## Reviewer notes

### Mechanism

requestSharedFact pulls the price in IMD from its caller (line 672) and _request forwards it to the intake contract. The intake calls onResult (500-524), which clears the pending request, then calls _check (562-582): it recovers the attestation's signer with ECDSA.tryRecover and returns reason 2 unless it equals attester (line 582), written only in the constructor (line 234). Any reason emits Missed and returns with nothing stored and no refund. The user may ask again and pays again. Under EIP-8151 ecrecover returns nothing for an account with real code, so every result is missed; an EIP-7702 delegation still recovers. The intake, not the signer, sends the call, and nothing calls the signer, so its code cannot run first and vouch: third-party. No proxy, no owner function that writes attester.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: users lose and cannot make the key vouch, and no direct call replaces it.
