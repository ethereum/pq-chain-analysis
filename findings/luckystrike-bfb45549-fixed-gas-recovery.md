---
id: luckystrike-bfb45549-fixed-gas-recovery
format: 2
title: 'LuckyStrike: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code
  copies: 2
  family: 1ab8a524d80fff349ff9eb286a2362cb
  upgradeable: 'no'
  admin: '0x0bbab60c495413c870f8cabf09436bee9fe3542f'
value:
  usd: 2070
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Tell players not to bet: a draw pays only if Provable answers again and warms the signer; the code cannot change.'
evidence_level: source
checks:
- id: gas
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 1326
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 1160
  has: if (address(sha3(pubkey)) == signer) return true;
  says: the proof's signatures are accepted only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 2141
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Oraclize callback sender delivers a draw
  for:
  - justification
  - what
- id: fail
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 2147
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: a failed proof check takes the failure branch, which pays nothing
  for:
  - evidence-2
  - justification
  - what
- id: zero
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 2195
  has: lastJackpotSumWon[jackpotType] = lastJackpotSumWon[jackpotType].add(sum[jackpotType]);
  says: only the success branch moves the jackpot pool to the winner
  for:
  - evidence-2
  - what
- id: s1
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 1
  is: '5500000000000000'
  says: daily jackpot pool
  for:
  - whose
- id: s2
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 2
  is: '3480000000000000'
  says: weekly jackpot pool
  for:
  - whose
- id: s3
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 3
  is: '58380000000000000'
  says: monthly jackpot pool
  for:
  - whose
- id: s4
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 4
  is: '382320000000000000'
  says: yearly jackpot pool, from players' tickets
  for:
  - whose
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-bfb45549-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: an Oraclize-dependent card must say the oracle has looked silent since early 2022; it
    does not; action: What the team can do is empty; it should say nothing in the contract can change the check
    and the pools have no other exit (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by gas (line 1326), cb (line 2141), fail (line 2147), zero (line 2195) and s1-s4 (0.44968 ETH): players lose; only Provable's callback sender could warm the signer."
  claims: "eab80d2958a4f04b77c608477661603aa93b715f96ff4eaa38a500569686a234"
related: []
---

## What happens

LuckyStrike's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and the jackpot pools are never paid. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) treats a failed proof as a failed draw; only a passing draw moves the jackpot pool to a winner.

## Reviewer notes

### Mechanism

__callback (lines 2139-2222) requires the Oraclize callback sender, then oraclize_randomDS_proofVerify__returnCode verifies the Ledger proof through verifySig (lines 1139-1165), which calls safer_ecrecover; that function calls address 1 with gas 3000 (line 1326). Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call fails, verifySig returns false and __callback takes the failure branch (line 2147): it counts the failure and clears jackpotPlayIsRunning, but sum[jackpotType] stays. Only the success branch moves sum[1..4] (lines 2195, 2215). At block 26,438,999 the four pools hold 0.4497 ETH. The contract has no proxy and no upgrade path. The Oraclize senders are dormant, so draws have not happened lately anyway.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an owner exit for the jackpot pools: withdrawFromMarketingFund pays only sum[6]; withdrawJackpotPrize pays prizes already won (lastJackpotSumWon), which this change does not touch.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): covered by this card, since no recovery succeeds while the signer is left cold.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
