---
id: depositwithdrawvault-c91807c5-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop if a signer's account takes real code before rotation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner can replace that signer first, after a 72-hour
  delay.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc91807c59b354437eae0de32f153c06665cd2270'
  name: DepositWithdrawVault
  code: verified
  code_url: https://etherscan.io/address/0xc91807c59b354437eae0de32f153c06665cd2270#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 261
  whose: mixed
  basis: held
activity:
  txs_90d: 318
impact: liveness
action: Replace any signer through the owner's timelocked signer update at least 72 hours before that signer's account
  takes real code.
evidence_level: executed
checks:
- id: users
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  lines:
  - 16
  - 18
  has: Executor submits multi-sig EIP-712 signatures to withdraw underlying to users.
  says: users deposit tokens and the executor withdraws them to users with signatures
  for:
  - what
- id: ecdsa
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  line: 964
  has: address recovered = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: in-set
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  line: 965
  has: require(isSigner[recovered], ErrorsLib.InvalidSigner());
  says: every recovered address must be in the stored signer set, else the call reverts
  for:
  - evidence-1
  - what
- id: count
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  line: 951
  has: require(validSignatures >= threshold, ErrorsLib.InvalidSignature());
  says: the distinct valid signers must reach the threshold
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: threshold()(uint256)
  is: '3'
  says: the threshold is 3
  for:
  - evidence-1
  - what
- id: signers
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: signerCount()(uint256)
  is: '3'
  says: the set holds 3 signers, so all must sign
  for:
  - evidence-1
  - what
- id: set-signers
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  lines:
  - 554
  - 556
  has: _setSignersAndThreshold(_signers, newThreshold);
  says: a timelocked SET_SIGNERS_AND_THRESHOLD action replaces the signer set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: propose
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  line: 319
  has: external onlyOwner returns (uint256 operationId)
  says: only the owner proposes timelock actions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: execute
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  line: 340
  has: function execute(uint256 operationId) external onlyOwner nonReentrant
  says: only the owner executes a proposal
  for:
  - action
  - evidence-3
- id: delay
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: TIMELOCK_DELAY()(uint256)
  is: '259200'
  says: a proposal can run only after 259,200 seconds, 72 hours
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner that can replace the signers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 owner signatures
  for:
  - evidence-3
  - justification
- id: safe-version
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner runs Safe 1.3.0
  for:
  - evidence-3
- id: tx
  tx: '0xaad90c5c4d59c45a7bd4106f990480fd9f1a088cd156f8014097187be40515ca'
  to: '0xc91807c59b354437eae0de32f153c06665cd2270'
  ok: true
  says: a real withdrawal sent straight to this vault succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0xaad90c5c4d59c45a7bd4106f990480fd9f1a088cd156f8014097187be40515ca'
  run: today
  ok: true
  says: the withdrawal succeeds on today's rules
  for:
  - evidence-2
- id: replay-8151
  replay: '0xaad90c5c4d59c45a7bd4106f990480fd9f1a088cd156f8014097187be40515ca'
  run: eip8151
  ok: true
  says: it still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: replay-code
  replay: '0xaad90c5c4d59c45a7bd4106f990480fd9f1a088cd156f8014097187be40515ca'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 with real code at signer 0x50789cc7
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0xaad90c5c4d59c45a7bd4106f990480fd9f1a088cd156f8014097187be40515ca'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds with an EIP-7702 delegation at that signer
  for:
  - evidence-2
  - what
- id: c-weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc91807c59b354437eae0de32f153c06665cd2270'
  is: '48999999999999949'
  says: WETH the vault holds
  for:
  - whose
- id: c-weth-fee
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: withdrawFee(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '48999999999999949'
  says: all of it is accrued withdraw fee
  for:
  - whose
- id: c-usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc91807c59b354437eae0de32f153c06665cd2270'
  is: '57999940'
  says: USDT the vault holds
  for:
  - whose
- id: c-usdt-fee
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: withdrawFee(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '57999940'
  says: all of it is accrued withdraw fee
  for:
  - whose
- id: c-usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc91807c59b354437eae0de32f153c06665cd2270'
  is: '7999992'
  says: USDC the vault holds
  for:
  - whose
- id: c-usdc-fee
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: withdrawFee(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '7999992'
  says: all of it is accrued withdraw fee
  for:
  - whose
- id: c-wbtc-bal
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc91807c59b354437eae0de32f153c06665cd2270'
  is: '53973'
  says: WBTC the vault holds
  for:
  - whose
- id: c-wbtc-fee
  call: '0xc91807c59b354437eae0de32f153c06665cd2270'
  fn: withdrawFee(address)(uint256)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '53973'
  says: all of it is accrued withdraw fee
  for:
  - whose
- id: c-ethfee-src
  source: '0xc91807c59b354437eae0de32f153c06665cd2270'
  file: src/DepositWithdrawVault.sol
  line: 591
  has: /// @notice Withdraw accumulated ETH fee to recipient
  says: the ETH held is the deposit fee the owner sweeps
  for:
  - whose
- id: c-wnlp
  call: '0x50ecabe78ae99bb1adc292a94e535feb0ed29853'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc91807c59b354437eae0de32f153c06665cd2270'
  is: '112357195442199617243'
  says: users' WETH principal is held as unpriced wNLP-WETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c91807c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $261 held is the operator''s accrued fees (each token balance equals withdrawFee,
    ETH is the deposit fee), not users'' funds; users'' principal is held as unpriced wNLP, so the card should say
    operator (or mixed, naming the wNLP) instead of users'' funds (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DepositWithdrawVault (explorer label Native: Core Vault): withdraw recovers each signature with
    ECDSA, rejects signers outside the stored set and needs 3 of the 3 signers; no ERC-1271 path. The owner, a 3-of-5
    Safe, replaces the set through a 72-hour timelock. If one signer''s account takes real code, every withdrawal
    reverts until then; a real withdrawal replayed shows it (succeeds under EIP-8151 alone and with a delegation,
    reverts with code at the signer). PQ-17, INFORMATIONAL (was LOW), impact liveness; fix: rotate a signer at least
    72 hours before it migrates. Refuter objection resolved by me: whose said users, but the priced 61 is all operator
    fees (each balance equals its withdrawFee; ETH is the swept deposit fee) while users'' principal sits in unpriced
    wNLP tokens; set whose to mixed with the refuter''s checks and said so in the mechanism. Project left empty:
    only the explorer label names it. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs 3 of 3 stored signers via ECDSA.recover (DepositWithdrawVault.sol:951, 964-965); the owner Safe replaces them only by the 72-hour timelock (lines 319, 340, 554-556)"
  claims: "7eebe56932fb0fb421805874674eebbc20f54fff92a18525bcd9de8a2f648019"
related: []
---

## What happens

This vault pays out user withdrawals only when all three stored signers sign with ECDSA. If one signer's account takes real code, every withdrawal reverts until the owner replaces the set after a 72-hour timelock; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xc91807c59b354437eae0de32f153c06665cd2270#code) recovers each signature with ECDSA, rejects any signer outside the set, and needs 3 of the 3 signers.
- A [real withdrawal](https://etherscan.io/tx/0xaad90c5c4d59c45a7bd4106f990480fd9f1a088cd156f8014097187be40515ca) replayed under EIP-8151 reverts with real code at one signer and succeeds with an EIP-7702 delegation.
- The [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b), a Safe with threshold 3, can replace the signers by a proposal it executes after 72 hours.

## Reviewer notes

### Mechanism

withdraw (onlyExecutor, whenNotPaused) builds an EIP-712 digest and calls _countValidSignatures, which recovers every signature with OpenZeppelin ECDSA.recover (v4.9, plain ecrecover, all gas forwarded) and requires isSigner[recovered] for each one; the count of distinct signers must reach threshold. At block 26,438,999 the set holds three EOAs (empty code) and threshold is 3, so all three must sign. Under EIP-8151 a signer with real code recovers to nothing, ECDSA.recover reverts, and so does the withdrawal. The signer set is replaced only by _setSignersAndThreshold, reached through propose (onlyOwner), then execute (onlyOwner) after TIMELOCK_DELAY of 72 hours and before a 7-day expiry. The owner is a Safe 1.3.0 with threshold 3 and five owners; no ownership transfer is pending; the contract is not paused. What the vault holds in priced tokens and ETH is the operator's: each token balance equals its accrued withdrawFee, and the ETH is the deposit fee the owner sweeps. Users' principal sits in unpriced wrapped tokens (about 112.36 wNLP-WETH at the block), so the value shown does not count it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _countValidSignatures only calls ECDSA.recover (line 964).
- Ruled out: a break with nobody migrating: the same withdrawal replayed under EIP-8151 alone succeeds, and ECDSA.recover uses the ecrecover builtin with no fixed gas.
- Ruled out: another way to move users' principal: the owner's timelocked actions move only ETH fees, yield and withdraw fees; withdraw is the only path for principal.
- Ruled out: the replay bundling other signed steps: the transaction is a single withdraw call from the executor straight to this address.
- Ruled out: a stale key: the three signers recovered in 15 transactions between blocks 26,345,556 and 26,429,477 and have empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
