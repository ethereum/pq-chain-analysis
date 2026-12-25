---
id: xenomining-388f4781-signer-upgrade-only
format: 2
title: XenoMining claims stop if its distributor's account takes real code
status: candidate
severity: HIGH
justification: "If the distributor's account takes real code, claimants aren't paid unless the live admin upgrades the contract."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x388f478199f45a67db6765ffcbe07f0197623678'
  name: XenoMining
  code: verified
  code_url: https://etherscan.io/address/0xf0143e8d187ddda30295d13f28069f10d29854d2#code
  proxy_of: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  copies: 2
  family: f84243d83716ac530f07ceec95651cf5
  upgradeable: 'yes'
  admin: '0x8a8e23a99a8b79aeaf580c7e0fe0ee275ef44c0b'
value:
  usd: 9837
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Upgrade to a version that can replace the distributor, and replace it, before the distributor's account takes real code.
evidence_level: source
checks:
- id: claimer
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 109
  has: if(_claimer != msg.sender) revert ProofError(INVALID_CLAIMER);
  says: the claimant named in the voucher sends the claim, not the distributor
  for: [what, justification]
- id: recover
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 142
  has: address signer = ecrecover(keccak256(_voucher), _signature.v, _signature.r, _signature.s);
  says: the voucher's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 144
  has: return signer == distributor;
  says: the recovered address must equal the stored distributor
  for:
  - evidence-1
  - what
- id: claimcheck
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 104
  has: if(!_isVerified(_signature, _voucher)) revert ProofError(INVALID_SIGNATURE);
  says: claim refuses a voucher whose signer is not the distributor
  for:
  - what
- id: startcheck
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 92
  has: if(!_isVerified(_signature, _proof)) revert ProofError(INVALID_SIGNATURE);
  says: starting a new cycle needs the same distributor signature
  for:
  - what
- id: pay
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 118
  has: token.transfer(_receiver, _amount);
  says: claim sends the claimed tokens to the receiver
  for:
  - what
- id: setonce
  source: '0xf0143e8d187ddda30295d13f28069f10d29854d2'
  file: contracts/XenoMining.sol
  line: 59
  has: distributor = _distributor;
  says: the distributor is written in initialize, the function that runs once at deployment
  for:
  - action
  - what
- id: dist
  call: '0x388f478199f45a67db6765ffcbe07f0197623678'
  fn: distributor()(address)
  is: '0x59e510cd26775d476e7f6fa1aa2dd2d3bddb3bf0'
  says: the stored distributor at the block
  for:
  - evidence-1
  - justification
- id: dist-eoa
  code: '0x59e510cd26775d476e7f6fa1aa2dd2d3bddb3bf0'
  is: empty
  says: the distributor is an account with no code today
  for:
  - justification
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x388f478199f45a67db6765ffcbe07f0197623678'
  is: '15301197'
  says: the contract holds 0.15301197 WBTC
  for:
  - what
- id: admin-slot
  storage: '0x388f478199f45a67db6765ffcbe07f0197623678'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008a8e23a99a8b79aeaf580c7e0fe0ee275ef44c0b'
  says: the proxy's admin is the contract at 0x8a8e23a9
  for:
  - evidence-2
- id: owner
  call: '0x8a8e23a99a8b79aeaf580c7e0fe0ee275ef44c0b'
  fn: owner()(address)
  is: '0x9ce83b5525643bcc2e33fe61113ea5a1169a83e7'
  says: the proxy admin's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x9ce83b5525643bcc2e33fe61113ea5a1169a83e7'
  is: empty
  says: that owner is an account with no code
  for:
  - evidence-2
  - justification
- id: upgrade-fn
  selector: '0x8a8e23a99a8b79aeaf580c7e0fe0ee275ef44c0b'
  fn: upgrade(address,address)
  says: the proxy admin has the ProxyAdmin upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cycle-now
  call: '0x388f478199f45a67db6765ffcbe07f0197623678'
  fn: cycle()(uint256)
  is: '7'
  says: the contract is on cycle 7 at the pinned block
  for:
  - what
- id: cycle-early
  call: '0x388f478199f45a67db6765ffcbe07f0197623678'
  fn: cycle()(uint256)
  is: '7'
  at: 24300000
  says: 'it was already on cycle 7 at block 24,300,000 (about ten months earlier): no new cycle since'
  for:
  - what
- id: wbtc-early
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x388f478199f45a67db6765ffcbe07f0197623678'
  is: '15301197'
  at: 24300000
  says: 'its WBTC balance was already 0.15301197 at block 24,300,000: no claim has paid out since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-388f4781, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks as if the contract is running; cycle() and the WBTC balance are unchanged
    since block 24,300,000 and there were 0 transactions in 90 days, so the card must state the contract is dormant
    (a live distributor or manager could restart it) with the checks cycle-early and wbtc-early; rechecked-later:
    could not check whether claimants hold off-chain vouchers they acted on (would make this PQ-15) (the card was
    edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: XenoMining (proxy): claims and new cycles need a voucher signed by one stored distributor key, set
    once at initialization; only an upgrade (proxy admin''s owner, a no-code account) can replace it: signer-upgrade-only,
    funds-locked; the refuter objected that the card read as running: it is idle (cycle 7 and the WBTC balance unchanged
    since block 24.3M): I added the sentence with its checks. Off-chain vouchers could make it PQ-15 if someone
    acted on one irrevocably; neither chain nor dossier can show that. INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source lines 104/92/142/144/59 ok: voucher signer must equal distributor set only in initialize; proxy admin owner EOA has upgrade()"
  claims: "2fe2ce1b103d2cb8d11c83442c954c45334f4d9332e11492c60dcbca23ad872d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (XenoMining.sol 102-118) pays only on a voucher whose ecrecover equals the stored distributor (142-144), and requires the claimant named in it to send the call (109), so the distributor's wallet would have to vouch in a transaction it does not send: unfixed third-party holds. The distributor is written only in initialize (59); replacing it takes an upgrade through the proxy admin, whose owner is an account without code, which the lead and owner ruled is not a setter (#3437). Every check re-read ok at the block; INFORMATIONAL migration notice; the card's text matches the amended EIP-8151."
  claims: "e7c765ef3de555b2cd55e976b72ce499fbd6da7dc4eb8880422d87b2acf646ab"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: claimants lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "ed354ab1cca1ad12290d7c48cce720da53d9aa5697da689bcf969523fa44c257"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: claimants' WBTC locks; the live proxy admin owner can upgrade to replace the distributor; checks re-ran at the block."
  claims: "ed354ab1cca1ad12290d7c48cce720da53d9aa5697da689bcf969523fa44c257"
related: []
---

## What happens

XenoMining pays tokens, such as the WBTC it holds, to a claimant who sends a voucher signed by one stored distributor key. If that key's account takes real code, claims and new cycles fail: the claimant sends the call and cannot make the distributor vouch. Only an upgrade replaces the key.

## Evidence

- [_isVerified](https://etherscan.io/address/0xf0143e8d187ddda30295d13f28069f10d29854d2#code) recovers the voucher's signer with ecrecover and requires it to equal the stored distributor.
- [The proxy admin](https://etherscan.io/address/0x8a8e23a99a8b79aeaf580c7e0fe0ee275ef44c0b) is owned by an account with no code, which can upgrade the proxy.

## Reviewer notes

### Mechanism

claim (XenoMining.sol line 102) and startCycle (line 68) both call _isVerified, which recovers the signer of the voucher with ecrecover (line 142), reverts on the zero address, and returns signer == distributor (line 144). distributor is a plain storage variable (line 35) written once, in initialize (line 59, modifier initializer, so not callable again); no other function in XenoMining.sol or ManagementUpgradeable.sol writes it. There is no ERC-1271 path and no owner shortcut: claim also needs msg.sender to equal the claimer named in the voucher (line 109), and tokens leave only through token.transfer in claim (line 118). Under EIP-8151 an ecrecover whose signer has real code returns nothing, so the zero-address revert fires. Replacing the distributor therefore takes an implementation upgrade through the proxy admin, a ProxyAdmin whose owner is an account without code (an upgrade call is in the proxy admin's code). Study data show no calls in the last 90 days and 342 recoveries from block 18,046,821 to 24,227,461, all of the distributor; the cycle counter is unchanged since then. At the block the contract is unpaused and the distributor is an account without code.

### Checks

- Amended EIP-8151: the claimant must send claim itself (line 109), so the distributor's wallet would have to vouch in a
  transaction it does not send; an upgrade by the proxy admin's live owner is not a setter (lead and owner, #3437,
  2026-12-19), so the card stays a finding with unfixed: third-party.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path for a distributor with code: _isVerified has none (lines 141-145), so no.
- Ruled out: an owner or manager shortcut that does the same act without a signature: MANAGER_ROLE can only setToken, pause and manage roles (XenoMining.sol 123-125, ManagementUpgradable.sol 40-66); none moves tokens or sets the distributor.
- Ruled out: this address is the proxy in use; the implementation 0xf0143e8d187ddda30295d13f28069f10d29854d2 is its code. The study lists one other address with the same code; it is not part of this card.
- Ruled out: a replay under EIP-8151 alone: the study has none for this address, and nothing here fails without a migration.

### Questions

- Whose is the WBTC it holds? It pays claimants who hold a voucher for a past cycle, but no check shows whether the
  balance is owed to them or is the operator's unallocated pool, so value.whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3437: kept in findings/ with unfixed: third-party; claimants send, and only an upgrade replaces the key; a
  candidate until whose is shown.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): claimants lose; only the live admin's upgrade prevents it.
