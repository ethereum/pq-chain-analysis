---
id: registry-0da26790-fixed-signer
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
  address: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  name: Registry
  code: verified
  code_url: https://etherscan.io/address/0x0da2679000ea5380d1361cc3cca7d4e8c881f766#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 90
impact: liveness
unfixed: third-party
action: 'Move to a registry with a new result signer, and stop taking requests here, before the signer''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  file: src/Registry.sol
  line: 423
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(attestationDigest(a), signature);
  says: _check recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  file: src/Registry.sol
  line: 424
  has: if (err != ECDSA.RecoverError.NoError || signer == address(0) || signer != attester) return 2;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  file: src/Registry.sol
  line: 112
  has: attester = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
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
  tx: '0xdf3bcb9f194a73bbcc7ed4ee3d89a1c700f8c3b22e22708d383f6c04c600fa1b'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  file: 'src/Registry.sol'
  lines: [404, 412]
  has: 'uint8 reason = _check(p, a, signature);'
  says: 'settle is open to anyone and checks only the signed result'
  for:
  - what
  - justification
  - notes
- id: user-pays
  source: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  file: 'src/Registry.sol'
  line: 280
  has: 'IERC20(imd).safeTransferFrom(msg.sender, address(this), price);'
  says: 'the caller pays the price when it asks'
  for:
  - what
  - justification
  - evidence-1
- id: missed
  source: '0x0da2679000ea5380d1361cc3cca7d4e8c881f766'
  file: 'src/Registry.sol'
  lines: [382, 387]
  has: 'emit Missed(id, p.traitId, reason);'
  says: 'a refused result closes the request and stores nothing'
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
  note: "tools/verify_card.py, another model, from --prepare: the user pays in _request, and _check refuses any result whose signer is not the constructor-set attester, so the paid result is lost"
  claims: "f3fa051e67ceb39cf33c20c4758e5fe747213c346786cf57c0b6b10096406810"
related: []
---

## What happens

Users pay this registry in IMD tokens to have a fact checked, and it stores the result only when a key set at deployment signed it. If that key's account takes real code, no result is accepted: the user has paid and gets nothing. Users can't make the key vouch.

## Evidence

- [A request](https://etherscan.io/address/0x0da2679000ea5380d1361cc3cca7d4e8c881f766#code) takes the price from the caller up front and sends it on to the oracle's intake.
- [onResult and settle](https://etherscan.io/address/0x0da2679000ea5380d1361cc3cca7d4e8c881f766#code) recover the result's signer with ECDSA; another signer, or none, is refused and nothing is stored.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code; no function replaces it.

## Reviewer notes

### Mechanism

_request (src/Registry.sol 271-315) pulls the price in IMD from its caller (280) and forwards it to the intake. The intake calls onResult (375-389), which closes the request (382) and then runs _check (414-443): it recovers the attestation's signer with ECDSA.tryRecover (423) and returns reason 2 unless it equals attester (424), written only in the constructor (112). A reason emits Missed and stores nothing, with no refund. settle (404-412) lets anyone bring a completed result for a request still open and has the same check. Under EIP-8151 ecrecover returns nothing for an account with real code, so every result is refused; an EIP-7702 delegation still recovers. The intake or anyone else sends the call, and nothing calls the signer, so its code cannot run first and vouch: third-party. No proxy, no function that writes attester.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: users lose and cannot make the key vouch, and no direct call replaces it.
