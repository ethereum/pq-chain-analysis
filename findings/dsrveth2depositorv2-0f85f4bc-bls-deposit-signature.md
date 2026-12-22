---
id: dsrveth2depositorv2-0f85f4bc-bls-deposit-signature
format: 2
title: DSRV's depositor takes new validators only with a BLS deposit signature
status: confirmed
severity: MEDIUM
justification: 'No update path: new deposits need a BLS signature, which deposits stop carrying at the fork. Nothing is locked.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  name: "DSRVEth2DepositorV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f85f4bc736e1551dfab63d7b854643afdef1dcc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x80cd4bfb24c55e5b0f2665e18190180c7d53eeb6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a depositor without the BLS deposit check before the post-quantum fork, and point stakers to it.
evidence_level: source
checks:
- id: initial-verify
  source: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  file: DSRVEth2DepositorV2.sol
  line: 302
  has: revert BLSVerificationFailed(i, keys[i], reason);
  says: initialDeposit reverts unless each new deposit's BLS signature verifies
  for: [what, evidence-1, justification]
- id: verify-call
  source: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  file: DSRVEth2DepositorV2.sol
  line: 185
  has: BLS12_381.verifyDepositMessage(
  says: the check is the BLS12-381 deposit-message verification
  for: [what, evidence-1]
- id: pairing-precompile
  source: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  file: BLS.sol
  line: 113
  has: address internal constant BLS12_PAIRING_CHECK = 0x000000000000000000000000000000000000000F;
  says: it runs on the EIP-2537 pairing precompile 0x0f
  for: [what, evidence-1]
- id: domain
  source: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  file: DSRVEth2DepositorV2.sol
  line: 71
  has: _depositDomain = BLS12_381.computeDepositDomain(forkVersion);
  says: the signature domain is the consensus layer's deposit domain, fixed at construction
  for: [what, notes]
- id: forwards
  source: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  file: DSRVEth2DepositorV2.sol
  line: 227
  has: 'try depositContract.deposit{value: amountWei}('
  says: a passing deposit goes straight to the beacon deposit contract, so the depositor keeps no ETH
  for: [whose, justification, notes, evidence-2]
- id: not-upgradeable
  source: "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  file: DSRVEth2DepositorV2.sol
  line: 179
  has: precompile repricing cannot outgrow a limit frozen into this non-upgradeable contract
  says: the source calls itself non-upgradeable
  for: [justification, action, evidence-2]
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x0f85f4bc736e1551dfab63d7b854643afdef1dcc"
  is: "0"
  says: the depositor holds no ETH at the block
  for: [whose, notes, evidence-2]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a290a0-31fd-73bc-9be8-127936ba87ff, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initialDeposit verifies each deposit's BLS12-381 signature via EIP-2537 (lines 185, 302) and forwards ETH at once (227); no upgrade path exists, so the fork stops new deposits with nothing locked."
  claims: "2e7bc042f31f994c769d5f51df1022177aafb4475018bc27fd24f15702eed6f2"
related: []
---

## What happens

DSRV's depositor sends stakers' deposits to the beacon chain and registers each new validator, but only after checking the deposit's BLS12-381 signature with the EIP-2537 precompiles. At the post-quantum fork deposits stop being signed, so no new validator gets through, and it cannot be upgraded.

## Evidence

- [initialDeposit](https://etherscan.io/address/0x0f85f4bc736e1551dfab63d7b854643afdef1dcc#code) reverts with BLSVerificationFailed unless each deposit's BLS signature verifies on the pairing precompile.
- The [source](https://etherscan.io/address/0x0f85f4bc736e1551dfab63d7b854643afdef1dcc#code) calls the contract non-upgradeable; it forwards deposits at once and holds no ETH.

## Reviewer notes

### Mechanism

`initialDeposit` (line 75) validates each deposit in `_validateInitialDeposits` (lines 261-308): it checks lengths and amounts, then calls `verifyDepositSignature` (line 180), which runs `BLS12_381.verifyDepositMessage` (line 185) with the deposit domain fixed at construction (line 71), on the EIP-2537 pairing precompile 0x0f (BLS.sol line 113). A failure reverts with `BLSVerificationFailed` (line 302). Only then does it register the key to the caller (`validators`) and forward the ETH to the beacon deposit contract (line 227). EIP-8530 replaces BLS with XMSS and drops deposit signatures, so on its fork day every new deposit fails here. The owner can only attest keys for top-ups (lines 109-130), pause, and unpause; no function changes the check, and the contract is not a proxy, so the path stays dead (MEDIUM: no update path, the function dies, nothing is locked). Top-ups of registered keys and the execution-layer withdrawal and consolidation requests keep the 48-byte key format and are not this.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: runtime code deployed since Pectra that calls the EIP-2537 precompiles (#3762); not a row of review/ and no card or entry names it (tools/find.py).
- Ruled out: an operator set's own committee: the keys checked are Ethereum validators' deposit keys (PQ-25, not PQ-6).
- Not part of this card: DSRVEth2DepositVerifier 0x38a6459e and 0x737484db run the same check as a stateless report helper and gate nothing themselves.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3762.
- 2026-12-19: confirmed for task #3822: every check re-run at block 26,660,000; MEDIUM re-judged: no proxy, an immutable deposit domain and an owner limited to pause and top-up attestations leave no update path, and the deposit path dies with nothing locked because deposits forward at once.
