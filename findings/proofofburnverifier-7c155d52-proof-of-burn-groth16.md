---
id: proofofburnverifier-7c155d52-proof-of-burn-groth16
format: 2
title: WORM burn verifier trusts a Groth16 setup a quantum attacker can break
status: confirmed
severity: HIGH
justification: "Forged burn proofs mint BETH that dilutes every holder; the key is fixed, so only a new WORM deployment fixes it."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c155d52b78799d4975417a3815cde8c5aec434f'
  name: ProofOfBurnVerifier
  project: worm
  code: verified
  code_url: https://etherscan.io/address/0x7c155d52b78799d4975417a3815cde8c5aec434f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 90
impact: funds-loss
action: Deploy a hash-based (STARK/FRI) proof-of-burn verifier and a new BETH that uses it, and move holders and
  pools to it.
evidence_level: source
checks:
- id: c1
  source: '0x7c155d52b78799d4975417a3815cde8c5aec434f'
  file: src/ProofOfBurnVerifier.sol
  line: 62
  has: function verifyProof(
  says: verifyProof is the public entry point.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x7c155d52b78799d4975417a3815cde8c5aec434f'
  file: src/ProofOfBurnVerifier.sol
  line: 153
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: The proof is accepted based on a BN254 pairing precompile call.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vk
  source: '0x7c155d52b78799d4975417a3815cde8c5aec434f'
  file: src/ProofOfBurnVerifier.sol
  has: uint256 constant deltax1 =
  line: 45
  says: The verifying key delta is a hard-coded constant.
  for:
  - evidence-2
  - what
- id: setup
  source: '0x7c155d52b78799d4975417a3815cde8c5aec434f'
  file: src/ProofOfBurnVerifier.sol
  has: worm-privacy/trusted-setup/releases/tag/final
  line: 22
  says: The key parameters come from WORM's trusted setup.
  for:
  - evidence-2
  - what
- id: beth-link
  call: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  fn: proofOfBurnVerifier()(address)
  is: '0x7c155d52b78799d4975417a3815cde8c5aec434f'
  says: BETH's proof-of-burn verifier is this address
  for:
  - evidence-1
  - what
- id: beth-check
  source: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  file: src/BETH.sol
  line: 222
  has: proofOfBurnVerifier.verifyProof(_mintParams.pA, _mintParams.pB, _mintParams.pC, [commitment]),
  says: BETH's mintCoin requires this verifier's proof before minting
  for:
  - evidence-1
  - what
- id: beth-mint
  source: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  file: src/BETH.sol
  lines:
  - 232
  - 236
  has: mintAndTransfer(
  says: after the proof check, mintCoin mints new BETH to the prover, broadcaster and receiver
  for:
  - what
  - whose
- id: beth-supply
  call: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  fn: totalSupply()(uint256)
  is: '80736329048278851299'
  says: BETH supply at the block, in raw token units (18 decimals)
  for:
  - notes
- id: no-reserve
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/18f308f2abcf81e2bc57ba744395746c21e5707c/beth-redemption/README.md'
  says: no contract was found that holds ETH or tokens and pays them out for BETH
  for:
  - justification
  - notes
- id: staking-reward
  call: '0x03d4702b51a98661b89df5fcbe8c4baef84c60b7'
  fn: rewardToken()(address)
  is: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  says: the Staking contract pays rewards in BETH
  for: [notes]
- id: staking-token
  call: '0x03d4702b51a98661b89df5fcbe8c4baef84c60b7'
  fn: stakingToken()(address)
  is: '0xfc9d98cdb3529f32cd7fb02d175547641e145b29'
  says: the Staking contract locks WORM as its staking token
  for: [notes]
- id: staking-beth
  call: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  fn: balanceOf(address)(uint256)
  args: ['0x03d4702b51a98661b89df5fcbe8c4baef84c60b7']
  is: 185848086096092723
  says: the Staking contract holds 0.186 BETH at the block
  for: [notes]
- id: staking-worm
  call: '0xfc9d98cdb3529f32cd7fb02d175547641e145b29'
  fn: balanceOf(address)(uint256)
  args: ['0x03d4702b51a98661b89df5fcbe8c4baef84c60b7']
  is: 86304394699520835026167
  says: the WORM balance is the stakers' locked principal
  for: [notes]
- id: staking-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x03d4702b51a98661b89df5fcbe8c4baef84c60b7']
  is: 0
  says: the Staking contract holds no ETH
  for: [notes]
- id: staking-release
  source: '0x03d4702b51a98661b89df5fcbe8c4baef84c60b7'
  file: src/Staking.sol
  line: 181
  has: 'require(msg.sender == stake.owner, "Only the owner can release!");'
  says: only the stake's owner can release their own WORM
  for: [notes]
- id: staking-claim
  source: '0x03d4702b51a98661b89df5fcbe8c4baef84c60b7'
  file: src/Staking.sol
  line: 204
  has: 'rewardToken.safeTransfer(msg.sender, totalReward);'
  says: the reward paid is the reward token, BETH
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: beth-link: BETH.proofOfBurnVerifier() is this address; mintCoin mints new BETH via mintAndTransfer (_mint, BETH.sol 112), so 0 USD held"
  claims: "6fbb4cacbc1703aded9092798fb8d03c5edb824a9ce4b0ed509189153159c6c9"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: after the proof check, mintCoin mints new BETH to the prover, broadcaster and receiver, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "130e4f006636a2f7dd286b04f6d09e3f1f865450add07b9d8fc1c1b248620fff"
- who: "skylenet:T-01a2d272-8df2-7066-b94c-c6175342f627, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,438,999: forged burn proofs mint BETH, no reserve pays out for BETH, and WORM's Staking pays only 0.186 BETH, the forged token itself; HIGH holds."
  claims: "f827c135fe7357963769d1d5224a34d6435013ba3f80ded5bfa5679e3cc71d51"
related: []
---

## What happens

This contract checks Groth16 proofs of ETH burns against a hard-coded verifying key with the BN254 pairing precompile. A quantum attacker who recovers the setup trapdoor can make proofs of burns that never happened verify, so BETH mints coins for them.

## Evidence

- [verifyProof](https://etherscan.io/address/0x7c155d52b78799d4975417a3815cde8c5aec434f#code) returns the result of a BN254 pairing check with precompile 8.
- The [verifying key](https://etherscan.io/address/0x7c155d52b78799d4975417a3815cde8c5aec434f#code) is compiled in as constants from the WORM trusted setup.

## Reviewer notes

### Mechanism

ProofOfBurnVerifier.verifyProof (line 62) takes pA, pB, pC and one public signal. It checks that the signal is in the field (line 163). checkPairing builds vk_x = IC0 + signal*IC1 with precompiles 7 and 6 (lines 84, 94). It then runs a pairing of -A,B / alpha,beta / vk_x,gamma / C,delta with precompile 8 (line 153) and returns success && result. The key constants (lines 35-54) come from the worm-privacy trusted setup (line 22). Anyone who knows that setup's toxic waste, for example recovered by solving discrete logs on BN254 with a quantum computer, can build proofs for any commitment. Per kev, BETH.mintCoin requires this verifier and mints up to 10 BETH per proof with fresh nullifiers. BETH holds the verifier as an immutable and has no admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The verifier holds no funds itself.
- Ruled out: The verifier is not upgradeable.
- Ruled out: a forged proof mints new BETH (beth-mint) rather than releasing a pot the contract already holds, and that is not the permit AGENTS.md's market-cap basis names, so the card stays $0 held; BETH's supply at the block is recorded (beth-supply) and BETH is not priced by tools/tokens.json.
- Rated HIGH (step 3, the census on #7302): a forged proof makes new BETH and releases no pooled value. Of the 22 contracts that BETH ever reached, none was found to pay out a reserve for it, and the four without source hold almost nothing (no-reserve). WORM's Staking 0x03d4702b51a98661b89df5fcbe8c4baef84c60b7 pays rewards only in BETH, its reward token: it holds 0.186 BETH at the block (staking-beth). Its WORM balance is the stakers' locked principal, released only to each stake's owner (staking-release), not a reward. The BETH pot is the forged token itself, which a forged proof can mint, so it is not value the forgery cannot create and does not make the card CRITICAL.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: re-checked for an escrow or market-cap value; kept $0 held, a mint has no pot and does not fit market-cap (active link to BETH.mintCoin added; BETH supply recorded, unpriced).
- 2026-12-12: value.whose set to users and backed by the source line that mints BETH to the prover and receiver (task #2225).
- 2027-01-01: CRITICAL to HIGH, step 3: a forged proof mints new BETH and releases no pooled value (#7302).
- 2027-01-01: census on #7302 (8290102592): the BETH reward pot is the forged token itself and does not make the card CRITICAL; the staking balances are recorded (staking-reward, staking-beth).
