---
id: oracleshrine-c9d591e9-rotate-signer-before-migrating
format: 2
title: Oracle signer must answer ERC-1271 or be replaced before its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Only the signer's own move to code breaks it; then answers wait on ERC-1271 from that code or a new
  key from the owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  name: OracleShrine
  label: 'deployed by moneycanbuy.fun: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xc9d591e91869d49dabf0021681e043e9b52f3ac4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Make the signer's account answer ERC-1271 for these attestations before it takes code, or have the owner
  set a signer that answers ERC-1271.
evidence_level: source
checks:
- id: record
  source: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  file: src/OracleShrine.sol
  lines:
  - 653
  - 667
  has: isValidSignatureNowCalldata(oracleSigner, _hashTypedDataV4(_hash(a)), signature)
  says: an answer is recorded only when its signature verifies against the stored oracle signer
  for:
  - evidence-1
  - what
- id: branch
  source: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 44
  - 55
  has: if (signer.code.length == 0)
  says: with no code at the signer the helper recovers the ECDSA signature; with any code there it asks the account's
    own code instead
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 90
  - 115
  has: let success := staticcall(gas(), signer, ptr, add(length, 0x64), 0x00, 0x20)
  says: a coded signer's account is asked the standard signature question with all gas forwarded
  for:
  - what
- id: setsigner
  source: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  file: src/OracleShrine.sol
  lines:
  - 491
  - 495
  has: function setSigner(address oracleSigner_) external onlyOwner
  says: the owner can replace the stored signer key
  for:
  - action
  - justification
- id: finalize
  source: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  file: src/OracleShrine.sol
  lines:
  - 424
  - 432
  has: if (v != VERDICT_TRUE) revert RewardsNotApproved(week);
  says: a reward week activates only on a recorded true answer
  for:
  - what
- id: owner
  call: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  fn: owner()(address)
  is: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
  says: the shrine's owner at the block, the only caller of setSigner
  for:
  - action
  - justification
- id: signer
  call: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  fn: oracleSigner()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: the stored signer at the block, the address the real answers recovered
  for:
  - what
- id: signercode
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the signer's account holds no code at the block, so the recovery branch runs today
  for:
  - evidence-2
- id: intake
  call: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  fn: intake()(address)
  is: '0xa43e6f75ee006411f79ac1c84120606c2330de82'
  says: the intake the shrine buys questions from and takes answer callbacks from
  for:
  - notes
- id: txrecord
  tx: '0x69a4c75ff547e05d4ef6b32b51d6b9f78011ff303adbb079a70343601a63fb82'
  to: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  ok: true
  says: a real answer relayed through the shrine's record function succeeded
  for:
  - evidence-2
- id: txanswer
  tx: '0xed1d1f352dcfe826090c77398016aad382c6b9a89dc2b4fdbbf058e80c4f0c29'
  to: '0xa43e6f75ee006411f79ac1c84120606c2330de82'
  ok: true
  says: a real answer was relayed through the shrine's intake contract and succeeded
  for:
  - notes
- id: replayprice
  replay: '0x69a4c75ff547e05d4ef6b32b51d6b9f78011ff303adbb079a70343601a63fb82'
  run: eip8151
  ok: true
  says: under the price change alone the same real relay still succeeded
  for:
  - justification
- id: replayprice2
  replay: '0xed1d1f352dcfe826090c77398016aad382c6b9a89dc2b4fdbbf058e80c4f0c29'
  run: eip8151
  ok: true
  says: under the price change alone the same real intake-relayed answer still succeeded
  for:
  - notes
- id: imd
  call: '0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  is: '1000000000000000000'
  says: the shrine's IMD token balance at the block, in raw base units
  for:
  - notes
- id: reserved
  call: '0xc9d591e91869d49dabf0021681e043e9b52f3ac4'
  fn: reserved()(uint256)
  is: '0'
  says: nothing was reserved for reward weeks at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9d591e9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OracleShrine (verified source): the shrine verifies every oracle answer against the stored oracleSigner
    key (slot read, a codeless EOA that never sent a transaction, presumed live) through OpenZeppelin 5.6 SignatureChecker,
    which branches on the signer''s code length — so a 7702 delegation as well as real code flips the check to ERC-1271,
    and under EIP-8151 the plain-ECDSA encoding stops until the key is replaced. The owner (a live 7702-delegated
    EOA, nonce 229) can replace the key with setSigner; the card''s action addresses the key holder and the owner
    jointly, since who holds the oracle key is unknown. PQ-17, INFORMATIONAL (the row was LOW): the migration-notice
    shape. The shrine holds a nominal 1 IMD (10^18 raw units) with nothing reserved; no claim is made about other
    tokens it may have received. The engine''s runs with code or a delegation at the signer no longer reproduced
    today''s receipt — recorded as leads in the Reviewer notes, not card evidence, because the intake''s own code
    was not read. Refuter agreed with no objections (19 attempts, 8 tried-holds with re-run checks including the
    code-length branch and the _record writer); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by source and node: _record:665 verifies the stored signer; helper (44-55) branches on code to ERC-1271 (90-115); signer codeless; setSigner:491 onlyOwner; only _record writes judgments."
  claims: "80d9fa509cbd1109a7647f6250e07da7827a4024521be3f339710b00ccda18fa"
related: []
---

## What happens

The shrine records the game oracle's answers only when the stored oracle signer's signature verifies, and a reward week unlocks only on a recorded true one. Once that account takes real code, even a delegation, the shrine asks its code instead, and a plain signature counts only if that code answers.

## Evidence

- The check [branches on the signer's code](https://etherscan.io/address/0xc9d591e91869d49dabf0021681e043e9b52f3ac4#code): without code it recovers the ECDSA key, with code it asks the account.
- A real answer relayed through [record](https://etherscan.io/tx/0x69a4c75ff547e05d4ef6b32b51d6b9f78011ff303adbb079a70343601a63fb82) succeeded with the stored signer, an account with no code.

## Reviewer notes

### Mechanism

record (only the owner-set director) and the intake's onOracleResult callback both end in _record: after the pin, quorum, panel and window guards, the attestation's EIP-712 digest (domain "IdentityMD Oracle", "2") is verified with SignatureChecker.isValidSignatureNowCalldata(oracleSigner, digest, signature). OpenZeppelin 5.6 branches on the signer's code: no code recovers the 65-byte ECDSA signature (the precompile gets all gas); any code, a 23-byte 7702 delegation included, is asked isValidSignature(bytes32,bytes) (magic 0x1626ba7e) with all gas. Only _record writes a judgment; a recorded true verdict is what finalizeRewards needs to activate a reward week. setSigner (onlyOwner) replaces the key; owner() is 0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5. At the block the stored signer 0x5598aa9146215bc13eb26f2c692ad1461fd32982 is a plain account, never a sender (nonce 0); real answers recovered it five times in the two weeks before the block, by intake callback or director relay; earlier history is not on record. The fork engine's runs of two real answers reproduced today's receipts under the price change alone (+200 gas each); with real code at the signer, and again with a 7702 delegation there, the intake-relayed answer no longer reproduced today's receipt - the judgment and pending-flag writes are what the real answer changed - so the signed path is what fails. The shrine holds a nominal treasury (10^18 raw IMD units, nothing reserved); the intake's own code was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signer with code keeps working here through the ERC-1271 fallback: the branch does ask the account, but only its own code's answer counts - a plain 65-byte ECDSA signature then fails unless that code verifies it, and the engine's runs with real code, and with a 7702 delegation, at the signer no longer reproduced today's receipt.
- Ruled out: A recovery gas amount fixed below the new price, or a sender gas limit too tight: the compiled check reaches the precompile with all forwarded gas, and under the price change alone both replayed real answers still succeeded (+200 gas each), so no fixed-gas or sender-gas-limit finding sits on this address.
- Ruled out: An unused or retired address: the shrine is not a proxy or an unused implementation, was called directly by a real record relay in the traced window, and holds a small IMD treasury; nothing in use runs this code elsewhere (one address in the family).
- Ruled out: An unsigned way around the check: onFailure and onResult are unsigned by design and only emit events, and claim() pays only from a week a recorded judgment already activated, so no unsigned path records a judgment or activates rewards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
