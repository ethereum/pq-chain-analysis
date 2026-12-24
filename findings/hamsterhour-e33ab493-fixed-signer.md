---
id: hamsterhour-e33ab493-fixed-signer
format: 2
title: 'HamsterHour winners go unpaid if its fixed result signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Bettors need the fixed signer''s result to win; they can''t make it vouch. A timeout returns stakes only.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  name: HamsterHour
  code: verified
  code_url: https://etherscan.io/address/0xe33ab493249a2df0d8c4a71ac54f46d1f7778367#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 1084
impact: liveness
unfixed: third-party
action: 'Move betting to a contract with a new result signer before the current signer''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: src/HamsterHour.sol
  line: 541
  has: if (OracleAttestation.recover(attestationDigest(a), signature) != ATTESTER) revert BadSignature();
  says: _recordResult recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: src/HamsterHour.sol
  line: 257
  has: ATTESTER = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  fn: ATTESTER()(address)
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
  tx: '0x2cfb62935b4d56f9c71db8e1f4337a6618e32c41692bc261d2668ebecf14bb2a'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: 'src/HamsterHour.sol'
  lines: [503, 511]
  has: '_recordResult(k, w, a, signature);'
  says: 'settle is open to anyone: no caller check, only the signed result'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: timeout
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: 'src/HamsterHour.sol'
  lines: [600, 609]
  has: 'w.status = Status.TimedOut;'
  says: 'anyone can time a window out once the waiting time has passed'
  for:
  - what
  - justification
  - evidence-2
- id: refund
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: 'src/HamsterHour.sol'
  lines: [769, 771]
  has: 'binary = uint256(p.over) + p.under + p.yes + p.no;'
  says: 'after a timeout a bettor is owed its own stakes and ticket price'
  for:
  - what
  - justification
  - evidence-2
- id: stakes
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: 'src/HamsterHour.sol'
  line: 299
  has: '_pull(msg.sender, amount);'
  says: 'a bet pulls the token from the bettor'
  for:
  - what
  - whose
- id: team-share
  source: '0xe33ab493249a2df0d8c4a71ac54f46d1f7778367'
  file: 'src/HamsterHour.sol'
  line: 567
  has: 'team += pool * BINARY_TEAM_PCT / 100;'
  says: 'part of a settled pool goes to the team and other shares, so the balance is not all the bettors'''
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: the result needs the immutable ATTESTER; after timeout _entitlements returns stakes only, so winners lose their winnings and nothing locks"
  claims: "3f84d05f9cc45d116618291c88a19b3267477b7efa810664bd168a1e1fbf69e1"
related: []
---

## What happens

Bets here settle only on a result signed by a key set at deployment, which no function replaces. If that key's account takes real code, no result is accepted and winners lose their winnings: after a timeout everyone can take back only the stake. Bettors can't make the key vouch.

## Evidence

- [settle](https://etherscan.io/address/0xe33ab493249a2df0d8c4a71ac54f46d1f7778367#code) and the oracle callback record a result only when its ECDSA signature recovers to the fixed signer.
- [timeout](https://etherscan.io/address/0xe33ab493249a2df0d8c4a71ac54f46d1f7778367#code) can be called by anyone after the waiting time; bettors then claim back what they staked, with no winnings.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code; no function replaces it.

## Reviewer notes

### Mechanism

settle (src/HamsterHour.sol 503-511, external) and onOracleResult (474-479) call _recordResult (521-549), which recovers the attestation's signer and requires ATTESTER (541), written only in the constructor (257). On a match the window is Settled and claim (736-753) pays winners from both sides' stakes. With no accepted result, anyone can call timeout (600-610) once TIMEOUT has passed; _entitlements (764-778) then gives each bettor its own stakes and ticket price back, and no jackpot. So nothing locks, and impact stays liveness. Under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers. Anyone but the signer submits the result and the contract never calls the signer, so its code cannot run first and vouch: third-party. Not proxied.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: bettors lose and cannot make the key vouch, and no direct call replaces it.
