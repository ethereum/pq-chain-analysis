---
id: registry-9cb36ecc-fixed-signer
format: 2
title: 'Paid trait checks are lost if the oracle''s attester key takes real code'
status: confirmed
severity: CRITICAL
justification: 'Users pay for each check first; if the attester takes real code, every check fails and the fee isn''t returned.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  name: Registry
  code: verified
  code_url: https://etherscan.io/address/0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Ask the oracle to keep its attester account free of real code; a new attester needs a new registry.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: src/Registry.sol
  line: 525
  has: ECDSA.tryRecover(attestationDigest(a), v, r, s);
  says: onResult's check recovers the attestation signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: src/Registry.sol
  line: 526
  has: signer != attester) return 2;
  says: any signer other than the stored attester fails the check
  for:
  - evidence-1
  - justification
  - what
- id: missed
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: src/Registry.sol
  lines:
  - 454
  - 459
  has: emit Missed(requestId, p.traitId, reason);
  says: a failed check emits Missed and returns without recording the trait
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: src/Registry.sol
  line: 190
  has: attester = attester_;
  says: the constructor sets the attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: src/Registry.sol
  line: 157
  has: oracle attester 0x5598aa9146215bc13eb26f2c692ad1461fd32982
  says: the source names the attester as the oracle's
  for:
  - action
  - what
- id: slot
  storage: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  slot: '0x9'
  is: '0x0000000000000000000000005598aa9146215bc13eb26f2c692ad1461fd32982'
  says: the attester is stored in slot 9
  for:
  - evidence-2
  - justification
- id: no-setter
  selector: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: setAttester(address)
  absent: true
  says: no setAttester function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no proxy upgrade function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  call: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: att-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the attester has no code at the block
  for:
  - evidence-2
- id: pull
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: src/Registry.sol
  line: 355
  has: imd.safeTransferFrom(msg.sender, address(this), price * k);
  says: a caller pays the oracle price in IMD for each trait check
  for:
  - what
  - whose
- id: supply
  call: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: totalSupply()(uint256)
  is: '0'
  says: no card has been minted at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  is: '0'
  says: the registry holds no ETH
  for:
  - whose
- id: imd
  call: '0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  is: '0'
  says: the registry holds no IMD
  for:
  - whose
- id: cbgas
  call: '0xa43e6f75ee006411f79ac1c84120606c2330de82'
  fn: callbackGas()(uint64)
  is: '200000'
  says: the Intake gives callbacks 200,000 gas
  for:
  - notes
- id: ecr
  source: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery forwards all remaining gas to the precompile
  for:
  - notes
- id: nonce
  nonce: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: 0
  says: the attester has never sent a transaction
  for:
  - notes
- id: "pay"
  source: "0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828"
  file: "src/Registry.sol"
  lines: [351, 355]
  has: "imd.safeTransferFrom(msg.sender, address(this), price * k);"
  says: "the user pays before the check"
  for:
  - what
  - justification
  - notes
- id: "abandon"
  source: "0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828"
  file: "src/Registry.sol"
  lines: [373, 380]
  has: "_clear(requestId, p);"
  says: "giving a request up clears it and pays nothing back"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9cb36ecc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Reopened and re-read from the now-verified source (Registry). Sworn trait attestations are accepted
    only from one oracle attester key stored in slot 9, set in the constructor (line 190) and compared at lines
    525-526; no setter, owner, upgrade or ERC-1271 path replaces it (''upgrade(uint16[],uint256)'' buys trait checks,
    not code). Moved to fixed-signer (PQ-17), INFORMATIONAL migration notice: it breaks only if the attester moves
    its account to code. The author simulated the heaviest callback at about 144,000 of the intake''s fixed 200,000
    gas, so EIP-8151''s extra recovery cost fits; the card cites only the 200,000 figure. Refuter agrees. No corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-attester claim settled: slot 9 set only in ctor (Registry.sol:190), no setter/upgrade/owner, _check recovers and compares to attester (525-526)"
  claims: "e5a57a739e140ac361e39b7ff01a5dac934c142f86dd29569cd60cc2a018b3f2"
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onResult ECDSA tryRecover must equal attester (slot 9, constructor only); no owner/setter/upgrade; fee non-refundable; user pays first."
  claims: "429ce57c4a3403049cb1a9dd1dcc017f883cd919e4633ea6bf5128352f4c396d"
related: []
---

## What happens

A user pays the oracle in IMD for a trait check, and this registry records the trait only when the oracle's one attester key signs it. Nothing replaces that key. If its account takes real code, every check is refused, the fee stays spent, and the user can't make it vouch. A 7702 delegation works.

## Evidence

- [onResult](https://sourcify.dev/#/lookup/0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828) recovers the attestation's signer with ECDSA and rejects any signer but the stored attester.
- The [attester](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982) is set only in the constructor; the contract has no owner, no setter and no upgrade.

## Reviewer notes

### Mechanism

upgrade (and requestSharedFact) pull the oracle price in IMD from the caller and pay the Intake, which later calls onResult with the oracle's EIP-712 attestation. onResult clears the pending request, then _check (Registry.sol 509-538) recovers the signer with OpenZeppelin tryRecover (line 525) and returns reason 2 unless it equals the stored attester (line 526); onResult then emits Missed and stores nothing (456-458). attester is storage slot 9, assigned only in the constructor (line 190). Registry is ownerless and not a proxy. Under EIP-8151 a recovery of an account with real code returns nothing, so once the attester's account takes real code every attestation misses and the fee spent on the request is lost; a new attester needs a new deployment. The root issue is the fixed-key one, not the upgrade one: there is no upgrade path at all ('upgrade(uint16[],uint256)' buys trait checks). Who loses: a user whose request is open when the attester migrates, and everyone who pays after. The oracle delivers the result, not the user; a refused result clears the request, and abandon only deletes it. They can't make the attester vouch, and no function replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: people who did nothing would lose, and no update path exists. Whether the oracle would pay a fee back on its own was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade or setter for the attester: owner() reverts, the selectors of setAttester(address) and upgradeToAndCall(address,bytes) are absent, and line 190 is the only assignment in the source; slot 9 holds the attester at the block.
- Ruled out: a key already unusable: the attester has no code and nonce 0 at the block (it signs off chain), so it is presumed live.
- Ruled out: an ERC-1271 or second path for an attester with code: _check has none, and onFailure stores nothing.
- Ruled out: a fixed gas amount in this contract: tryRecover calls ecrecover with all remaining gas (ECDSA.sol line 190). The Intake gives the callback a fixed 200,000 gas; an eth_call simulation at the block (attester and pending record overridden to a test key, a 200,000-gas call from the Intake's address) used about 114,000 gas for trait 601, 94,000 for 701 and 144,000 for a community spec with a card, so 3,100 more for the recovery fits. The shared-fact path (1201) was not simulated.
- Ruled out: funds at stake here: the address holds no ETH and no IMD at the block; callers' fees go to the Intake per request.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
