---
id: aynistaking-f490b0ba-rotate-signer-before-migrating
format: 2
title: Staking stops claims if its backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf490b0ba7b5f6f5079b5a7543c15d97c16e06f5c'
  name: AyniStaking
  code: verified
  code_url: https://etherscan.io/address/0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d#code
  proxy_of: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1b31bcffc29614cb82accbfea0467689edd0e546'
value:
  usd: 639
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner, then remove the old one, before moving the current signer's account to
  real code.
evidence_level: source
checks:
- id: claim-ecdsa
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  lines:
  - 424
  - 425
  has: if (!isSigner[signer]) revert InvalidSigner();
  says: claim recovers the signature with ECDSA and reverts unless the recovered address is a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: stake-ecdsa
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  lines:
  - 216
  - 217
  has: address signer = ECDSA.recover(digest, _signature);
  says: stakeExternal recovers the signature with ECDSA and checks it against the stored signers
  for:
  - evidence-1
  - what
- id: virtual-ecdsa
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  lines:
  - 319
  - 320
  has: if (!isSigner[signer]) revert InvalidSigner();
  says: stakeVirtual recovers the signature with ECDSA and checks it against the stored signers
  for:
  - evidence-1
  - what
- id: backend
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  line: 368
  has: Backend-generated EIP712 signature authorizing the claim.
  says: the signature comes from the team's backend
  for:
  - evidence-1
  - what
- id: reward-out
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  line: 440
  has: rewardToken.safeTransfer(destinationAddress, rewards);
  says: a claim pays the reward to the stake's claim address
  for:
  - what
  - whose
- id: principal-back
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  line: 446
  has: stakingToken.safeTransfer(userStake.staker, userStake.amount);
  says: the final claim returns the staked tokens to the staker
  for:
  - what
  - whose
- id: add-signer
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  lines:
  - 465
  - 469
  has: isSigner[_signer] = true;
  says: the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-signer
  source: '0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d'
  file: contracts/AyniStaking.sol
  lines:
  - 479
  - 483
  has: isSigner[_signer] = false;
  says: the owner removes a signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0xf490b0ba7b5f6f5079b5a7543c15d97c16e06f5c'
  fn: owner()(address)
  is: '0x1b31bcffc29614cb82accbfea0467689edd0e546'
  says: the owner that can add and remove signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0x1b31bcffc29614cb82accbfea0467689edd0e546'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
  - what
- id: safe-version
  call: '0x1b31bcffc29614cb82accbfea0467689edd0e546'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner runs Safe 1.4.1
  for:
  - evidence-2
  - what
- id: signer-set
  call: '0xf490b0ba7b5f6f5079b5a7543c15d97c16e06f5c'
  fn: isSigner(address)(bool)
  args:
  - '0x41d0ddef8c3e17a69d8ec8d331a849c8cd578c12'
  is: 'true'
  says: 0x41d0…8c12 is a signer at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x41d0ddef8c3e17a69d8ec8d331a849c8cd578c12'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-2
- id: ayni-held
  call: '0x9d70bae2944ffa477f37bae227fd981e6eb31982'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf490b0ba7b5f6f5079b5a7543c15d97c16e06f5c'
  is: '5704126050295969231922723'
  says: the contract holds about 5.7 million staked AYNI
  for:
  - whose
- id: reward-token-paxg
  call: '0xf490b0ba7b5f6f5079b5a7543c15d97c16e06f5c'
  fn: rewardToken()(address)
  is: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  says: the reward token is PAXG (0x4580...)
  for:
  - whose
- id: paxg-held
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf490b0ba7b5f6f5079b5a7543c15d97c16e06f5c'
  is: '168359059338956472'
  says: the contract holds 0.168 PAXG, the priced holding
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f490b0ba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $639 held is the PAXG reward pool (operator-funded), while the staked AYNI principal
    is users'' and unpriced; whose should be mixed, not users (the card was edited after this answer)'
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AyniStaking (the proxy running implementation 0x45d4ad70, removed earlier as never used alone):
    claim, stakeExternal and stakeVirtual check a backend ECDSA signature against isSigner; the owner, a 3-of-4
    Safe, can addSigner and removeSigner first. A migration notice (PQ-17), INFORMATIONAL. The refuter objected
    that whose was users: the only priced holding (0.168 PAXG, $639) is the reward token the operator tops up and
    that is paid to claimants, while the 5.7M staked AYNI that belongs to users is unpriced. The reader changed
    whose to mixed, with the refuter''s checks.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim and both stake functions revert unless ECDSA.recover gives an isSigner (AyniStaking.sol:216-217,319-320,424-425); addSigner (465) is onlyOwner; owner Safe 3-of-4, signer has no code."
  claims: "c215e6a4b96b2e71b7c8126e8b320496a151c149d3ca320db3c42c50f59ad438"
related: []
---

## What happens

Stakes and claims here need a backend signature that recovers an address the owner set as signer; a claim pays rewards and returns the stake. If the signer's account takes real code, both stop until the owner, a 3-of-4 Safe, adds a new signer.

## Evidence

- [claim](https://etherscan.io/address/0x45d4ad700e1c1e961e55b4b5363c3c571435bc7d#code) recovers the backend signature with ECDSA and reverts unless it is a stored signer; both stake functions do the same.
- The [owner](https://etherscan.io/address/0x1b31bcffc29614cb82accbfea0467689edd0e546), a Safe that needs 3 of 4 keys, adds and removes signers; the signer at the block is an account without code.

## Reviewer notes

### Mechanism

stakeExternal, stakeVirtual and claim (AyniStaking.sol, lines 156-458) build an EIP-712 digest, recover it with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas, and revert InvalidSigner unless isSigner[recovered] is true. addSigner and removeSigner (lines 465-485) are onlyOwner. claim pays rewardToken (PAXG) to the stake's claim address and, after the last month and endTime, returns the staked AYNI to the staker (lines 440-447). The owner is a Safe 1.4.1 proxy with threshold 3 of 4. At block 26,438,999 the proxy is not paused and 0x41d0ddef8c3e17a69d8ec8d331a849c8cd578c12 is a signer (no code, nonce 0); the two earlier signers (0xa3c4…9a33, 0xc742…5b2e) are no longer signers. Public SignerAdded/SignerRemoved events of this address (Blockscout) show three signers added and two removed before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the three signed functions only check isSigner[ECDSA.recover(...)] (lines 216-217, 319-320, 424-425).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: a direct path for stakers: no function returns a stake or pays a reward without the signer's signature; the owner can still move tokens out with emergencyWithdraw (lines 507-519) and can add a signer, so nothing is locked for good.
- Ruled out: a signature relied on later (PQ-15): each signature is checked in the same call that uses it.
- Ruled out: the implementation 0x45d4ad70 used alone: its constructor disables initializers (line 63); this proxy is the address in use (owner set, not paused).
- Ruled out: the Safe owner's own keys are ECDSA keys; that is the Safe's own matter, not this contract's notice. Claims seen on chain arrive through the ERC-4337 entry point, whose operations carry their own gas limits; not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
