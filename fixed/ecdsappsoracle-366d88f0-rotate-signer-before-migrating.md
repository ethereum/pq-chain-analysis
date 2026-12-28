---
id: ecdsappsoracle-366d88f0-rotate-signer-before-migrating
format: 2
title: Superform price oracle's validator must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the validator's account takes real code; the governor's role holders can then replace
  the validator set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  name: ECDSAPPSOracle
  project: superform
  code: verified
  code_url: https://etherscan.io/address/0x366d88f03b8ef34eb49f32a927ff6e1609f694f2#code
  copies: 2
  family: d482402e5ebe9027c9065abb6c0e93cc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2096
impact: liveness
action: Replace the validator with setValidatorConfig before moving that validator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  file: src/oracles/ECDSAPPSOracle.sol
  line: 174
  has: address signer = ECDSA.recover(digest, params.proofs[i]);
  says: each proof is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: validator
  source: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  file: src/oracles/ECDSAPPSOracle.sol
  line: 177
  has: if (!SUPER_GOVERNOR.isValidator(signer)) revert INVALID_VALIDATOR();
  says: the recovered signer must be a validator registered in the governor
  for:
  - evidence-1
  - justification
  - what
- id: catch
  source: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  file: src/oracles/ECDSAPPSOracle.sol
  lines:
  - 260
  - 266
  has: emit ProofValidationFailed(_strategy, reason);
  says: a strategy whose proofs fail is dropped from the batch
  for:
  - what
- id: forward
  source: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  file: src/oracles/ECDSAPPSOracle.sol
  lines:
  - 278
  - 279
  has: .forwardPPS(
  says: validated prices are forwarded to the SuperVaultAggregator
  for:
  - what
- id: team
  source: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  file: src/oracles/ECDSAPPSOracle.sol
  line: 14
  has: '@author Superform Labs'
  says: the verified source names Superform Labs as author
  for:
  - project
- id: gov
  call: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  fn: SUPER_GOVERNOR()(address)
  is: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  says: the oracle's governor
  for:
  - what
- id: count
  call: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: getValidatorsCount()(uint256)
  is: '1'
  says: the governor lists one validator
  for:
  - what
- id: quorum
  call: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: getPPSOracleQuorum()(uint256)
  is: '1'
  says: the quorum is one signature
  for:
  - what
- id: isval
  call: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: isValidator(address)(bool)
  args:
  - '0x31a11c7502f6a5e551f50f0871d72e8ce02d39e2'
  is: 'true'
  says: the recovered signer is the registered validator
  for:
  - what
- id: active
  call: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: getActivePPSOracle()(address)
  is: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  says: this address is the governor's active PPS oracle
  for:
  - what
- id: signercode
  code: '0x31a11c7502f6a5e551f50f0871d72e8ce02d39e2'
  is: empty
  says: the validator's account has no code at the block
  for:
  - what
- id: setdoc
  source: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  file: src/interfaces/ISuperGovernor.sol
  lines:
  - 284
  - 300
  has: The entire validator set is replaced (not incrementally updated).
  says: setValidatorConfig replaces the validator set and quorum
  for:
  - action
  - justification
- id: setsel
  selector: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: setValidatorConfig(uint256,address[],bytes[],uint256,bytes)
  says: the governor's code has setValidatorConfig
  for:
  - action
  - justification
- id: setrole
  call: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: setValidatorConfig(uint256,address[],bytes[],uint256,bytes)()
  args:
  - 2
  - - '0x0000000000000000000000000000000000000001'
  - - '0x01'
  - 1
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead7935bd0ae54bc31f548c14dba4d37c5c64b3f8ca900cb468fb8abd54d5894f55'
  says: 'setValidatorConfig is open to GOVERNOR_ROLE holders: an outside caller is refused for that role'
  for:
  - action
  - justification
- id: tx
  tx: '0x188636a6f75f9784c6d81017df69a432366b362294e7678164e03c20f8e879dc'
  to: '0x366d88f03b8ef34eb49f32a927ff6e1609f694f2'
  ok: true
  says: a price update through this oracle succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-366d88f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ECDSAPPSOracle (verified), the Superform governor''s active price-per-share oracle: updates are
    accepted only from registered ECDSA validators with a quorum (one validator, 0x31a11c75, no code, quorum 1);
    an empty recovery reverts in OpenZeppelin ECDSA and the self-call''s catch drops that strategy''s update. No
    ERC-1271 path, no fixed gas. Re-rated LOW to INFORMATIONAL, PQ-17: updates stop only if the validator''s account
    takes real code, and setValidatorConfig needs GOVERNOR_ROLE, held by the live account 0x9e01f41d (nonce 136,
    granted at block 23,933,397), who can rotate first (the refuter''s read answers the author''s open question).
    whose empty; prices go to SuperVaultAggregator 0x10ac0b33. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover then isValidator (lines 174, 177); governor lists 1 validator with no code, quorum 1; setValidatorConfig role-gated"
  claims: "5a03c67de5953c570d48337c1a9af077bb34ef7eec7983265dd65a70e1e644a8"
related: []
---

## What happens

This oracle forwards vault share-price updates signed with ECDSA by validators registered in Superform's governor, which lists one validator and a quorum of one. If that validator's account takes real code, its signatures stop recovering and updates are dropped; an EIP-7702 delegation keeps working.

## Evidence

- [_validateProofs](https://etherscan.io/address/0x366d88f03b8ef34eb49f32a927ff6e1609f694f2#code) recovers each signature with ECDSA and requires the signer to be a registered validator.
- [A recent price update](https://etherscan.io/tx/0x188636a6f75f9784c6d81017df69a432366b362294e7678164e03c20f8e879dc) through this oracle succeeded.

## Reviewer notes

### Mechanism

updatePPS (lines 73-104) checks the arrays, then for each strategy self-calls validateProofs inside try/catch (lines 249-266). _validateProofs (lines 147-183) builds an EIP-712 digest with the strategy's nonce, recovers every proof with OpenZeppelin ECDSA.recover (line 174), requires SUPER_GOVERNOR.isValidator(signer) (line 177) and strictly ascending signers, and requires at least getPPSOracleQuorum proofs. A failed validation emits ProofValidationFailed and drops that strategy (lines 260-266); valid ones are forwarded to the SuperVaultAggregator (lines 278-286). At the block the governor (0xb5396ef2...) lists one validator, 0x31a11c75... (an account without code), quorum 1, and names this address the active PPS oracle. The validator set lives in the governor: setValidatorConfig replaces the whole set and quorum (interface lines 284-300); its selector is in the governor's code and a call from an outside address reverts with AccessControlUnauthorizedAccount for GOVERNOR_ROLE. Under EIP-8151 the validator's signatures stop recovering once its account has real code, so every update is dropped until the set is replaced.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a validator with code: _validateProofs has none (lines 172-182).
- Ruled out: unused address: the governor names this address its active PPS oracle at the block, and a recent update through it succeeded.
- Ruled out: a fixed gas amount: ECDSA.recover is a Solidity ecrecover with all gas forwarded; the cited update used 485,633 of a 729,570 gas limit for three recoveries, so no gas-limit failure is in sight (no replay in the dossier).
- Ruled out: a signature rechecked later: each signature covers the strategy's current nonce and is used once when the validator submits it, so nothing another party holds is voided.
- Ruled out: the other copy of this code (the dossier lists 2 addresses) is not reviewed here.

### Questions

- Who holds GOVERNOR_ROLE on the governor 0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4 at block 26,438,999 (RoleGranted/RoleRevoked logs), and is that holder live? The role is not enumerable, so only logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass probed updatePPS, the signed business function on this address, not a setter; the actual replacing call, setValidatorConfig, lives on the governor contract 0xb5396ef2... and is refused for a non-GOVERNOR_ROLE caller (check setrole). Holds.
