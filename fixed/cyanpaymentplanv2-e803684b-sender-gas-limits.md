---
id: cyanpaymentplanv2-e803684b-sender-gas-limits
format: 2
title: Cyan pawn loans sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: Pawns sent with tight limits estimated before activation can revert; a new estimate that covers the
  cost fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  project: cyan
  name: CyanPaymentPlanV2
  code: verified
  code_url: https://etherscan.io/address/0x4302e933916c5acb7c6b61acb961a9721295511b#code
  proxy_of: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  copies: 5
  family: fc7c0b127371423b27634fc8c0200623
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 3714
  basis: held
activity:
  txs_90d: 164
impact: liveness
action: Re-estimate createPawn gas limits after EIP-8151 activates; limits estimated before it can fall short.
evidence_level: executed
checks:
- id: cp
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  lines:
  - 179
  - 186
  has: createPawn(item, plan, planId, plan.amount, PawnCreateType.REGULAR, sign);
  says: createPawn opens a regular pawn plan
  for:
  - what
- id: vs
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 323
  has: PaymentPlanV2Logic.verifySignature(item, plan, planId, cyanSigner, sign);
  says: creating a pawn checks a signature of the stored Cyan signer
  for:
  - what
- id: rec
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/PaymentPlanV2Logic.sol
  line: 230
  has: if (signedHash.recover(sign.signature) != signer) revert InvalidSignature();
  says: verifySignature recovers with ECDSA and requires the Cyan signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which gets the gas left
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy
  source: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy delegates with no fixed gas amount
  for:
  - action
  - justification
  - what
- id: libaddr
  bytecode: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  has: ac0b1b9b68bd82efbddd7dabae9c517e1240392c
  says: the implementation calls the PaymentPlanV2Logic library at 0xac0b1b9b...392c
  for:
  - what
- id: t1
  tx: '0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b'
  to: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  ok: true
  says: a real createPawn sent to this proxy succeeded
  for:
  - evidence-2
  - justification
  - what
- id: t1-today
  replay: '0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-2
  - justification
  - what
- id: t1-8151
  replay: '0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b'
  run: eip8151
  ok: false
  says: under EIP-8151 with its own limit, it reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: t2
  tx: '0xcb5b6dc8ddbd55c7c0d2c581d35ede6bb802346d225b6c0e8cc2ddad705fac33'
  to: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  ok: true
  says: a createPawn from another sender with a wide limit
  for:
  - notes
- id: sgn
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the recovered Cyan signer has no code
  for:
  - notes
- id: team
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: payment-plan/CyanPaymentPlanV2.sol
  line: 16
  has: '@title Cyan Payment Plan - Main logic of BNPL and Pawn plan'
  says: the contract's title names Cyan
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e803684b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: "Pawns sent with limits estimated before activation revert" claims every pawn;
    only tight limits fail (the card''s own t2 createPawn had 647,631 limit for 412,308 used). Say instead: "Pawns
    sent with tight limits estimated before activation can revert; a new estimate that covers the cost fixes it."
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: CyanPaymentPlanV2 proxy (the row''s address is the proxy users call; implementation 0x4302...511b,
    library 0xac0b...392c): createPawn recovers the Cyan signer (cold, +3,100) with no fixed gas; 0x04d2fe...256b
    had a limit 685 above the least that passes (author''s and refuter''s bisects) and reverts in the EIP-8151 replay.
    LOW PQ-18, liveness, candidate (no more-gas run). Refuter objected only to the justification''s ''revert'' overreach;
    the reader applied its fix and resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "20d8adbba633c531d631821508f400a0c28a966c3c971378a76707484b871e67"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Cyan's own address list names this address PaymentPlan (usecyan/cyan-protocol-v2-public, addresses/ethereum.md"
  claims: "f687501c5af28f5eda9e78e81efae7b348f9908e5a485e1523fec0201a6c6466"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cyan: CyanPaymentPlanV2.sol:16 reads \"@title Cyan Payment Plan - Main logic of BNPL and Pawn plan\"; 10 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "67f1869755b86956950bfed5a0f33b8504d5e62ed3b3e53aabbb79da032fab16"
related: []
---

## What happens

Cyan's payment plan opens a pawn loan through createPawn only with an ECDSA signature of its stored Cyan signer, recovered with no fixed gas amount. Under EIP-8151 the recovery costs more, and a real pawn sent with a limit just above what it needed reverts as sent.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4302e933916c5acb7c6b61acb961a9721295511b#code) recovers the Cyan signer with OpenZeppelin ECDSA, whose ecrecover gets the gas left, not a fixed amount.
- [A real createPawn](https://etherscan.io/tx/0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b) succeeded; replayed under EIP-8151 with the limit it was sent with, it reverts.

## Reviewer notes

### Mechanism

This address is the ERC-1967 proxy users call (CyanPaymentPlanV2); it delegates with no fixed gas amount (Proxy.sol 31) to implementation 0x4302e933...511b. createPawn (CyanPaymentPlanV2.sol 179-186, then 313-323) calls verifySignature of the external library PaymentPlanV2Logic, deployed at 0xac0b1b9b...392c (its address is in the implementation's code), which recovers the signed plan hash with ECDSAUpgradeable (PaymentPlanV2Logic.sol 230; ecrecover at ECDSAUpgradeable.sol 152, Solidity's ecrecover with the gas left) and requires the stored cyanSigner. Bisect by eth_call at block 26,342,845, from the original sender 0xd46c...dae4 with the same calldata and value 0: tx 0x04d2...256b needs at least 448,442 and was sent with 449,127, a limit 685 above the least that passes, below the up to 3,100 more one recovery costs. It replays as sent today and reverts under EIP-8151. The recovered signer 0x4477...ae93 had no code.

### Checks

- Team: line 16 of CyanPaymentPlanV2.sol in the verified source reads "@title Cyan Payment Plan - Main logic of BNPL and Pawn plan".
- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: An implementation used only behind a proxy: this address is the proxy the failing transaction calls (its implementation slot points to 0x4302e933...511b); the row's PaymentPlanV2Logic name is the library at 0xac0b1b9b...392c, which this proxy reaches by delegatecall.
- Ruled out: A gas amount fixed in the code: ecrecover gets the gas left (ECDSAUpgradeable.sol line 152), and the proxy delegates gas() (Proxy.sol line 31), so the sender's limit decides.
- Ruled out: Another signed step in 0x04d2...256b: the trace window shows one recovery per transaction to this proxy, by verifySignature.
- Ruled out: Every sender failing: createPawn 0xcb5b...ac33 (sender 0xe87b...962c) was sent with 647,631, 216,562 above the least that passes (431,069).
- Team: Cyan's own address list names this address PaymentPlan (usecyan/cyan-protocol-v2-public, addresses/ethereum.md line 39 at 5cb56911).

### Questions

- The dossier has no eip8151_more_gas run for 0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b, so that a higher limit lets it pass rests on the code fixing no gas amount (Proxy.sol line 31, ECDSAUpgradeable.sol line 152) and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
