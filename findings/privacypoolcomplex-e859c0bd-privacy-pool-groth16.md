---
id: privacypoolcomplex-e859c0bd-privacy-pool-groth16
format: 2
title: "0xbow's USDT privacy pool pays withdrawals on forgeable proofs"
status: confirmed
severity: MEDIUM
justification: "A forged Groth16 proof drains the pool's USDT; its verifier is fixed at construction, so the fix is a new pool."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  name: "PrivacyPoolComplex"
  project: 0xbow
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe859c0bd25f260baee534fb52e307d3b64d24572#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 6513747
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a replacement pool with a hash-based withdrawal verifier and have depositors move their notes across."
evidence_level: source
sources:
- who: "skylenet:T-01a274d6-aadc-767e-be17-bb5afe2baf00"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw pays on the immutable Groth16 verifier 0x022891f9 (PrivacyPool.sol 115; State.sol 46), BN254 pairing at 8; ragequit stays open to every depositor (135), so MEDIUM per #2636"
  claims: "af46f543b60f5e919225e23eaed2cb3c35e4f5e862531fc1e0511b7ff5972adc"
related:
- withdrawalverifier-022891f9-privacy-pool-groth16
- commitmentverifier-a45aca86-privacy-pool-groth16
checks:
- id: withdraw-verify
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  line: 115
  has: "if (!WITHDRAWAL_VERIFIER.verifyProof(_proof.pA, _proof.pB, _proof.pC, _proof.pubSignals)) revert InvalidProof();"
  says: withdraw checks the pool's withdrawal verifier before paying anything
  for: [what, evidence-1, justification]
- id: withdraw-pay
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  line: 124
  has: "_push(_withdrawal.processooor, _proof.withdrawnValue());"
  says: a withdrawal pays the amount in the proof's public signals to the processooor the transaction names
  for: [what, evidence-1]
- id: push-erc20
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/implementations/PrivacyPoolComplex.sol
  line: 66
  has: "IERC20(ASSET).safeTransfer(_recipient, _amount);"
  says: the payout is an ERC20 transfer out of the pool's own balance
  for: [what, evidence-1]
- id: withdrawal-immutable
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/State.sol
  line: 46
  has: "IVerifier public immutable WITHDRAWAL_VERIFIER;"
  says: the withdrawal verifier is immutable and set in the constructor
  for: [what, justification, action]
- id: ragequit-immutable
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/State.sol
  line: 48
  has: "IVerifier public immutable RAGEQUIT_VERIFIER;"
  says: the ragequit verifier is immutable too
  for: [notes]
- id: ragequit-path
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  lines: [132, 147]
  has: "_push(msg.sender, _proof.value());"
  says: ragequit pays the original depositor the value in its proof once a ragequit proof passes
  for: [notes, whose]
- id: verifier-getter
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "WITHDRAWAL_VERIFIER()(address)"
  is: "0x022891f938ae7fdc8ab9ead0fbf50aba8c897d6d"
  says: the pool's withdrawal verifier is the Groth16 verifier 0x022891f9
  for: [what, evidence-2]
- id: ragequit-getter
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "RAGEQUIT_VERIFIER()(address)"
  is: "0xa45aca8604a73d80c551faad6355a5c3a5565ec6"
  says: the ragequit verifier is 0xa45aca86
  for: [notes]
- id: asset
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "ASSET()(address)"
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the pool pays out USDT
  for: [what, evidence-3, whose]
- id: entrypoint
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "ENTRYPOINT()(address)"
  is: "0x6818809eefce719e480a7526d76bd3e561526b46"
  says: the pool's deposits and its association-set root come from the 0xbow Entrypoint
  for: [notes]
- id: pairing
  source: "0x022891f938ae7fdc8ab9ead0fbf50aba8c897d6d"
  file: src/contracts/verifiers/WithdrawalVerifier.sol
  line: 184
  has: "let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)"
  says: the verifier's Groth16 check ends in the BN254 pairing precompile at address 8
  for: [what, evidence-2, justification]
- id: deposits
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "nonce()(uint256)"
  is: 625
  says: 625 deposits have been recorded, so the pool is in use
  for: [evidence-3]
- id: tree
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "currentTreeSize()(uint256)"
  is: 2063
  says: 2,063 commitments sit in the pool's state tree
  for: [notes]
- id: dead
  call: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  fn: "dead()(bool)"
  is: false
  says: the pool is not wound down, so deposits are open
  for: [what, notes]
- id: balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  is: "6516476818496"
  says: the pool holds 6,516,476.82 USDT, the money a false proof releases
  for: [evidence-3, whose]
- id: ragequit-depositor
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  line: 135
  has: "if (depositors[_label] != msg.sender) revert OnlyOriginalDepositor();"
  says: ragequit's only caller gate is the original depositor, with no ASP root and no pause
  for: [notes, whose]
- id: asp-on-withdraw
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  line: 59
  has: "if (_proof.ASPRoot() != ENTRYPOINT.latestRoot()) revert IncorrectASPRoot();"
  says: the ASP root check sits in validWithdrawal, which only withdraw uses
  for: [notes]
- id: dead-deposits
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  line: 88
  has: "if (dead) revert PoolIsDead();"
  says: winding the pool down stops only deposits
  for: [notes]
- id: depositor-is-sender
  source: "0x15e355024de1cdc74addea7ebdf98418ba5b1a2c"
  file: src/contracts/Entrypoint.sol
  line: 336
  has: "_commitment = _pool.deposit{value: _nativeAssetValue}(msg.sender, _amountAfterFees, _precommitment);"
  says: the Entrypoint records the account that deposited as the depositor, so every depositor can ragequit
  for: [notes, whose]
- id: winddown-owner
  source: "0x15e355024de1cdc74addea7ebdf98418ba5b1a2c"
  file: src/contracts/Entrypoint.sol
  line: 256
  has: "function windDownPool(IPrivacyPool _pool) external onlyRole(_OWNER_ROLE) {"
  says: the Entrypoint's owner role can wind a pool down, which is the only pool setting anyone controls
  for: [notes]
- id: team
  source: "0xe859c0bd25f260baee534fb52e307d3b64d24572"
  file: src/contracts/PrivacyPool.sol
  line: 6
  has: "Made with ♥ for 0xBow by"
  says: the verified source names 0xBow as the team the pool was built for
  for: [project]
---

## What happens

This is 0xbow's USDT privacy pool: it takes deposits through the Entrypoint and pays a withdrawal when a Groth16 proof over BN254 verifies. The proof is checked by a verifier fixed in the code, so with the setup trapdoor a quantum computer could forge a withdrawal of every note and take the USDT.

## Evidence

- [withdraw](https://etherscan.io/address/0xe859c0bd25f260baee534fb52e307d3b64d24572#code) checks the pool's verifier and then pays the amount in the proof's public signals to the address the transaction names.
- The [withdrawal verifier](https://etherscan.io/address/0x022891f938ae7fdc8ab9ead0fbf50aba8c897d6d#code) accepts a proof only when the BN254 pairing precompile returns one.
- [The pool](https://etherscan.io/address/0xe859c0bd25f260baee534fb52e307d3b64d24572) is in use: 625 deposits are recorded and it holds 6,516,477 USDT.

## Reviewer notes

### Mechanism

A deposit goes through the Entrypoint (onlyEntrypoint, PrivacyPool.sol line 86) and inserts a Poseidon commitment. withdraw (line 110) first runs validWithdrawal: the caller must be the processooor the withdrawal names, the proof's context must hash the withdrawal and the pool's scope, the state root must be known, and the proof's ASP root must equal the Entrypoint's latest (line 59). It then calls WITHDRAWAL_VERIFIER.verifyProof (line 115), spends the old nullifier, inserts the new commitment and pays _proof.withdrawnValue() to the processooor (line 124) as an ERC20 transfer from the pool (PrivacyPoolComplex line 66). The verifier is the snarkjs Groth16 verifier over BN254 whose pairing check is one staticcall to precompile 8 (WithdrawalVerifier.sol line 184). Note membership and ownership are proved inside the circuit, so whoever holds the setup trapdoor satisfies the pairing equation for arbitrary public signals and can name any recipient. Both verifiers are immutable (State.sol lines 46 and 48) and written only in the constructor; the pool is not a proxy, so no key can swap them and a fix is a new pool. The exit that does not go through a withdrawal proof is ragequit (lines 132-147): only the original depositor may call it (line 135, set to the depositing account by the Entrypoint, Entrypoint.sol 336), with no ASP root and no pause, and windDown stops only deposits (line 88), so every depositor can leave. With the trapdoor, ragequit is a second forged path: a depositor with a small note proves any value against its own commitment and is paid it.

### Checks

- Every read is at block 26,620,000. Header facts from the scaffold.
- Value: the pool's USDT balance, 6,516,476.82 USDT (raw 6,516,476,820,288); the scaffold prices it at $6,513,747.
- Ruled out a verifier setter: WITHDRAWAL_VERIFIER and RAGEQUIT_VERIFIER are immutable, set in the constructor (State.sol 79-94), and no function writes them.
- Ruled out a proxy: the EIP-1967, EIP-1822, beacon and ZeppelinOS slots are empty and the code is not an EIP-1167 clone.
- Who can change anything: no verifier setter; the Entrypoint (an ERC-1967 proxy whose owner role upgrades it) can wind the pool down and remove it from its registry, and the ASP postman's root gates withdraw only; none of these releases funds.
- Not read: which depositors the ASP's set currently admits, which decides who can withdraw rather than who can forge.
- The withdrawal and ragequit verifiers are carded separately (related); this card is the pool that holds the money.

### History

- 2026-12-14: filed at block 26,620,000 for #2636 (SNARK verifiers outside rollups that release value). Rated MEDIUM at step 3: the verifiers cannot be swapped in the pool, so the fix is a new pool that depositors move to.
- 2026-12-14: confirmed for #2664: ragequit's gates, the Entrypoint's depositor and windDown read; MEDIUM kept per the #2636 ruling.
