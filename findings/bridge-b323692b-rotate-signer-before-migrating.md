---
id: bridge-b323692b-rotate-signer-before-migrating
format: 2
title: 'Bridge to TON: users'' unlocks stop if four oracles'' accounts take code'
status: confirmed
severity: CRITICAL
justification: Users submit six oracle signatures; oracles with code cannot vouch there, and the oracle vote needs them too.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 574602
  whose: users
  basis: held
activity:
  txs_90d: 81
impact: funds-locked
unfixed: third-party
action: Vote a new oracle set with voteForNewOracleSet, signed by six oracles, before any oracle's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/SignatureChecker.sol
  line: 36
  has: ecrecover(prefixedHash, v, r, s) == sig.signer,
  says: each oracle signature is recovered with ecrecover and must give the oracle named beside it; there is no
    other branch
  for:
  - evidence-1
  - justification
  - what
- id: isoracle
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  line: 64
  has: require(isOracle[signer], "Unauthorized signer");
  says: each signer must be in the stored oracle set
  for:
  - justification
  - what
- id: threshold
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  line: 56
  has: signatures.length >= (2 * oracleSet.length + 2) / 3,
  says: 'a vote needs signatures from (2n+2)/3 distinct oracles, sorted by address: six of nine'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: unlock
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  lines:
  - 104
  - 107
  has: _generalVote(_id, signatures);
  says: unlock pays tokens out only after the oracle vote passes
  for:
  - evidence-1
  - what
  - whose
- id: rotate
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  lines:
  - 112
  - 121
  has: function voteForNewOracleSet(
  says: voteForNewOracleSet installs a new oracle set after the same oracle vote
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  lines:
  - 150
  - 166
  has: isOracle[newOracles[i]] = true;
  says: the new set replaces the old one, which loses its rights
  for:
  - action
  - evidence-2
  - justification
- id: noowner
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  line: 17
  has: contract Bridge is SignatureChecker, ReentrancyGuard {
  says: the bridge inherits no owner or admin role; every state change outside lock goes through the oracle vote
  for:
  - what
- id: lock
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  line: 83
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: lock takes the caller's tokens into the bridge, to be credited on TON
  for:
  - evidence-3
  - whose
- id: ton
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/TonUtils.sol
  lines:
  - 6
  - 8
  has: bytes32 address_hash; // sender user address
  says: an unlock carries the TON transaction it answers
  for:
  - what
- id: set
  call: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  fn: getFullOracleSet()(address[])
  is:
  - '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  - '0x11703c63ad0edbd152bc963b1065d25a84915c1c'
  - '0x6d5e361f7e15eba73e41904f4fb2a7d2ca045162'
  - '0x43931b8c29e34a8c16695408cd56327f511cf086'
  - '0x7a0d3c42f795ba2db707d421add31deda9f1fec1'
  - '0x88352632350690ef22f9a580e6b413c747c01fb2'
  - '0xeb8975966daf0c86721c14b8bb7dfb89fcbb99ca'
  - '0x48bf4a783ecfb7f9aacab68d28b06fdaff37ac43'
  - '0x954ae64bb0268b06ffefbb6f454867a5f2cb3177'
  says: the bridge has nine oracles
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: allowlock
  call: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  fn: allowLock()(bool)
  is: false
  says: locking is switched off at the block; unlocks still run
  for:
  - notes
- id: direct-unlock
  call: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  data: '0xe84b5029000000000000000000000000350c296d70318b050e1e85c315f411c5c4cb1c7b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  reverts_with: Not enough signatures
  says: an oracle calling unlock itself without signatures is refused
  for:
  - evidence-1
  - what
- id: direct-vote
  call: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  data: '0x7ecd81a50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000350c296d70318b050e1e85c315f411c5c4cb1c7b00000000000000000000000011703c63ad0edbd152bc963b1065d25a84915c1c0000000000000000000000006d5e361f7e15eba73e41904f4fb2a7d2ca0451620000000000000000000000000000000000000000000000000000000000000000'
  from: '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  reverts_with: Not enough signatures
  says: an oracle calling voteForNewOracleSet itself without signatures is refused
  for:
  - evidence-2
- id: slot
  storage: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: the bridge is not a proxy'
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  is: '465923267915'
  says: the bridge holds 465,923.27 USDT
  for:
  - evidence-3
  - whose
- id: last
  tx: '0x7774616e6f8dbcd154c989d2ea96cf0513e9b9509e8cbad8d59b73166f86fbdc'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: the latest unlock in the dossier, in block 26,139,119, succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: c1
  code: '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  is: empty
  says: oracle 0x350c…1c7b has no code
  for:
  - evidence-2
  - justification
- id: n1
  nonce: '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  is: 0
  says: oracle 0x350c…1c7b has nonce 0
  for:
  - evidence-2
- id: c2
  code: '0x11703c63ad0edbd152bc963b1065d25a84915c1c'
  is: empty
  says: oracle 0x1170…5c1c has no code
  for:
  - evidence-2
  - justification
- id: n2
  nonce: '0x11703c63ad0edbd152bc963b1065d25a84915c1c'
  is: 0
  says: oracle 0x1170…5c1c has nonce 0
  for:
  - evidence-2
- id: c3
  code: '0x6d5e361f7e15eba73e41904f4fb2a7d2ca045162'
  is: empty
  says: oracle 0x6d5e…5162 has no code
  for:
  - evidence-2
  - justification
- id: n3
  nonce: '0x6d5e361f7e15eba73e41904f4fb2a7d2ca045162'
  is: 0
  says: oracle 0x6d5e…5162 has nonce 0
  for:
  - evidence-2
- id: c4
  code: '0x43931b8c29e34a8c16695408cd56327f511cf086'
  is: empty
  says: oracle 0x4393…f086 has no code
  for:
  - evidence-2
  - justification
- id: n4
  nonce: '0x43931b8c29e34a8c16695408cd56327f511cf086'
  is: 0
  says: oracle 0x4393…f086 has nonce 0
  for:
  - evidence-2
- id: c5
  code: '0x7a0d3c42f795ba2db707d421add31deda9f1fec1'
  is: empty
  says: oracle 0x7a0d…fec1 has no code
  for:
  - evidence-2
  - justification
- id: n5
  nonce: '0x7a0d3c42f795ba2db707d421add31deda9f1fec1'
  is: 0
  says: oracle 0x7a0d…fec1 has nonce 0
  for:
  - evidence-2
- id: c6
  code: '0x88352632350690ef22f9a580e6b413c747c01fb2'
  is: empty
  says: oracle 0x8835…1fb2 has no code
  for:
  - evidence-2
  - justification
- id: n6
  nonce: '0x88352632350690ef22f9a580e6b413c747c01fb2'
  is: 0
  says: oracle 0x8835…1fb2 has nonce 0
  for:
  - evidence-2
- id: c7
  code: '0xeb8975966daf0c86721c14b8bb7dfb89fcbb99ca'
  is: empty
  says: oracle 0xeb89…99ca has no code
  for:
  - evidence-2
  - justification
- id: n7
  nonce: '0xeb8975966daf0c86721c14b8bb7dfb89fcbb99ca'
  is: 0
  says: oracle 0xeb89…99ca has nonce 0
  for:
  - evidence-2
- id: c8
  code: '0x48bf4a783ecfb7f9aacab68d28b06fdaff37ac43'
  is: empty
  says: oracle 0x48bf…ac43 has no code
  for:
  - evidence-2
  - justification
- id: n8
  nonce: '0x48bf4a783ecfb7f9aacab68d28b06fdaff37ac43'
  is: 0
  says: oracle 0x48bf…ac43 has nonce 0
  for:
  - evidence-2
- id: c9
  code: '0x954ae64bb0268b06ffefbb6f454867a5f2cb3177'
  is: empty
  says: oracle 0x954a…3177 has no code
  for:
  - evidence-2
  - justification
- id: n9
  nonce: '0x954ae64bb0268b06ffefbb6f454867a5f2cb3177'
  is: 0
  says: oracle 0x954a…3177 has nonce 0
  for:
  - evidence-2
- id: open-unlock
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: 'contracts/Bridge.sol'
  lines: [101, 102]
  has: 'external nonReentrant'
  says: unlock has no sender check, only a reentrancy guard
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b323692b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Self-governing TON bridge (no owner, no upgrade; project not named in source). unlock and voteForNewOracleSet
    need ECDSA signatures of 6 of the 9 stored oracles (no ERC-1271); all nine have no code. Re-rated LOW -> INFORMATIONAL
    PQ-17 rotate notice, impact funds-locked: if four oracles take real code before a new set is voted, unlocks
    and oracle changes stop for good and the 465,923 USDT users locked stays locked; only the six-of-nine vote replaces
    oracles. Locking is off, unlocks still run (block 26,139,119). The filed TON bridge card 0x17d6e670 (pre-review,
    LOW) is the out-of-line one. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "c316563822132bec816253304c8792e3a9adcc56d62872db3d0e58bded26e7e7"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 36 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (voteForNewOracleSet), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "9ca6a6b52832740dd3f07037d7ac760c13d1ffb0adc66710ba968fd3f355a7dd"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 36 checks and header facts re-ran ok: ecrecover-only six-of-nine oracle vote for unlock and set changes, no owner or upgrade, 465,923 USDT held; no other card covers it."
  claims: "9ca6a6b52832740dd3f07037d7ac760c13d1ffb0adc66710ba968fd3f355a7dd"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 36 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (voteForNewOracleSet); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "7f2ad0371824a1ba526ce82cc3055621668aeec2827d1f7f8c6a43303a438c75"
related: []
---

## What happens

This bridge to TON releases locked tokens when six of nine oracles sign with ECDSA; anyone submits the unlock. Oracles whose accounts take real code recover nothing in that transaction, and the oracle-set vote needs the same signatures, so four such oracles end unlocks. EIP-7702 still works.

## Evidence

- [unlock](https://etherscan.io/address/0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5#code) needs ECDSA signatures from (2n+2)/3 oracles, six of nine; an oracle calling it alone is refused.
- [voteForNewOracleSet](https://etherscan.io/address/0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5#code) replaces the oracles with the same six-of-nine vote; all nine have nonce 0 and no code.
- The bridge holds 465,923 USDT that users locked; its [unlock](https://etherscan.io/tx/0x7774616e6f8dbcd154c989d2ea96cf0513e9b9509e8cbad8d59b73166f86fbdc) in block 26,139,119 succeeded.

## Reviewer notes

### Mechanism

unlock (Bridge.sol 101-110) hashes the swap data with the bridge address and chain id, then _generalVote (51-70) requires at least (2n+2)/3 signatures (six for the nine oracles at the block), each from a stored oracle, in ascending address order, and calls checkSignature (SignatureChecker.sol 7-39) for each: ecrecover of the eth_signed hash must equal the named signer, else the whole call reverts with Wrong signature. There is no ERC-1271 or code-size branch. The vote's digest is then marked finished and the tokens go to the receiver. voteForNewOracleSet (112-121), voteForSwitchLock and voteForDisableToken use the same vote; _updateOracleSet (150-166) clears the old set and stores the new one. The contract has no owner, admin or upgrade path (no Ownable, empty EIP-1967 slot), so the oracle vote is the only way to change it, and unlock is the only function that moves tokens out. A relayer can choose any six valid oracles, so up to three oracles with real code do not stop it; the six left can vote them out. With four or more, only five can sign, below six: unlocks, set changes and the lock switch stop for good and the locked tokens stay. Locking is off at the block (allowLock false); unlocks continue. Under the amended EIP-8151 the vouch does not help users: unlock takes any caller (open-unlock), and an oracle's account runs no code in that transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for oracles with code: checkSignature (SignatureChecker.sol 7-39) only calls ecrecover and is pure.
- Ruled out: a direct path: an oracle calling unlock or voteForNewOracleSet without signatures reverts with Not enough signatures; no owner or admin function exists (Bridge.sol 17-191).
- Ruled out: oracles already affected: all nine have no code and nonce 0 at the block.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas (no fixed amount); no replay is in the dossier, so a sender-gas-limits effect is not measured here.
- Ruled out: an unused address: the latest unlock in block 26,139,119 succeeded and the bridge holds 465,923 USDT; it is the only address with this code.
- Ruled out: a conflict with the filed card for 0x17d6e670ee8ef8464cafc098bf20668987012330 (another TON bridge contract with a voteForNewOracleSet oracle set): consistent, its oracles also rotate themselves; that card is a separate address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (voteForNewOracleSet).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
