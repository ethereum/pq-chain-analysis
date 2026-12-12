---
id: snpbridgereleasevault-02e60f97-signed-shortcut-lost
format: 2
title: SNP bridge depositors whose accounts take real code lose the fee consent
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless fee consent is lost; the deposit stays claimable in full by anyone, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  name: SNPBridgeReleaseVault
  code: verified
  code_url: https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Tell depositors whose accounts take real code to claim their deposits directly, or to set a fee cap when
  depositing.
evidence_level: source
checks:
- id: prefund
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  lines:
  - 13
  - 13
  has: 1:1, to the depositor's own address, from a reserve the company
  says: the vault pays deposits from a reserve the company prefunds
  for:
  - what
  - whose
- id: consent-ecdsa
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 749
  has: address signer = ecrecover(digest, c.v, c.r, c.s);
  says: the fee consent is recovered with ecrecover, so real code at the recovered address gives no address
  for:
  - evidence-1
  - justification
  - what
- id: consent-depositor
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 750
  has: if (signer == address(0) || signer != d.depositor) revert BadConsentSignature(index);
  says: the recovered signer must be the deposit's depositor; an empty recovery reverts
  for:
  - evidence-1
  - what
- id: consent-order
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  lines:
  - 73
  - 75
  has: Gas-free for the depositor; the executor submits it.
  says: the consent is a signed order that the executor submits for the depositor
  for:
  - what
- id: cap-field
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/common/BridgeDepositLib.sol
  line: 16
  has: uint256 maxFee; // SNPAD an executor may take; 0 = self-claim only
  says: a deposit carries its own fee cap, set when the deposit is recorded
  for:
  - action
  - what
- id: cap-none
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 722
  has: if (cap == 0) revert SelfClaimOnly(nonce);
  says: a deposit with no fee cap and no consent cannot enter a batch
  for:
  - what
- id: cap-consent
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 718
  has: if (consented > cap) cap = consented;
  says: a consent raises the batch item's cap above the deposit's own
  for:
  - what
- id: batch-entry
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  lines:
  - 497
  - 499
  has: Batch memory b = _batchLeaves(ds, consents, fp.maxBatch);
  says: a batch takes the consents and checks them before any proof
  for:
  - what
- id: any-caller
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  lines:
  - 446
  - 447
  has: Any caller.
  says: the single claim paths are open to any caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay-full
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  lines:
  - 660
  - 668
  has: _transfer(d.depositor, d.amount);
  says: a single claim pays the depositor the whole amount, with no fee
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - what
- id: no-stop
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: conflictUntil()(uint64)
  is: '0'
  says: no conflict stop has ever been set, so claims are open
  for:
  - evidence-3
  - what
- id: no-conflict
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: conflictReported()(bool)
  is: 'false'
  says: no conflict has been reported, so no cached root was invalidated
  for:
  - what
- id: balance
  call: '0x772358ef6ed3e18bde1263f7d229601c5fa81875'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  is: '31331263562810323588543'
  says: the vault holds about 31,331 SNPAD to pay claims
  for:
  - evidence-3
  - what
- id: claim-tx
  tx: '0x4cc01f4744c84fa8389193ae480c41a1df10efc71e91c17e577c37e0b8ef9bb4'
  to: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  ok: true
  says: a real claim through the vault succeeded at block 26,403,808
  for:
  - evidence-3
  - what
- id: claim-log
  logs: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  topic: '0x90ebee91d8887cada6c2c2f63f3f73f75a014b417944498a27ea35c35b86976e'
  from: 26403808
  to: 26403808
  count: 1
  has: '0x29f875be648950f627a3af65140a958a9b9c2f30'
  says: the vault paid a deposit to its depositor in that transaction
  for:
  - evidence-3
- id: snpad-token
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: SNPAD()(address)
  is: '0x772358ef6ed3e18bde1263f7d229601c5fa81875'
  says: the token the vault pays is 0x772358ef6ed3e18bde1263f7d229601c5fa81875
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02e60f97, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SNP bridge release vault: the depositor''s EIP-712 fee consent is recovered with ecrecover and
    must equal the depositor (lines 749-750), with no ERC-1271 path, while claim and claimClassic pay the depositor
    in full with no signature, so a depositor whose account takes real code loses only the consent and nothing locks.
    Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). The consent path is open at the block (no pause, conflictUntil
    0). The validator-key issue is the separate fixed-signer card on this address, named in ruled_out. Refuter agreed;
    no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _consentCap recovers with ecrecover and requires the depositor (749-750), no 1271; claim/claimClassic pay the depositor with no signature; consent path live (no pause, conflictUntil 0)"
  claims: "46753759fabd0fcf19399cbf4082a4051e182dff0d54411b5eb652914eb483b1"
related: []
---

## What happens

The vault is live, pays deposits to depositors, and takes fee consents. A depositor may sign a fee consent so an executor claims the deposit for a fee; a deposit with its own cap needs none. A depositor whose account takes real code loses the consent; anyone can still claim the deposit in full.

## Evidence

- [_consentCap](https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code) recovers the fee consent with ecrecover and requires the signer to be the deposit's depositor.
- [claim and claimClassic](https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code) take no signature and pay the deposit to its depositor in full, whoever calls.
- [A claim on 2026-11-13](https://etherscan.io/tx/0x4cc01f4744c84fa8389193ae480c41a1df10efc71e91c17e577c37e0b8ef9bb4) paid a deposit to its depositor; no conflict stop is set and the vault holds 31,331 SNPAD.

## Reviewer notes

### Mechanism

claimBatch (SNPBridgeReleaseVault.sol 479-507) checks the stop, the reserve and _batchLeaves (693-731): each item's cap starts at the deposit's own maxFee (714); when a consent matches the item's index, _consentCap (735-752) checks its deadline, that its cap is below the amount, and that v is 27 or 28 and s low, rebuilds the EIP-712 digest, calls ecrecover (749) and reverts unless the recovered address is the deposit's depositor (750). A consent raises the cap (718); a cap of 0 reverts SelfClaimOnly (722). _payBatch pays the depositor the amount minus the fee (867) and the executor the fee (871). The three single paths (447, 456, 465) take no signature, any caller may submit them (446, 455, 464), and _paySingle pays d.depositor the whole amount (660-668). There is no ERC-1271 entry point. At the block the vault is live: conflictUntil() is 0, conflictReported() is false, it holds 31,331.26 SNPAD, and a claim was paid at block 26,403,808.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether a depositor can still opt in without the consent: yes. The deposit's own maxFee is fixed when the deposit is recorded (BridgeDepositLib.sol 16) and needs no consent (714-722), so the consent is only the later, signed way to raise the cap.
- Ruled out: Whether the depositor's funds are locked without the consent: no. claim, claimCached and claimClassic pay d.depositor in full whoever calls (446-470, 667).
- Ruled out: Whether an ERC-1271 path saves the consent: no. _consentCap takes v, r, s and calls ecrecover (749), and the isValidSignature selector 0x1626ba7e is absent from the runtime code.
- Ruled out: Whether the validators' fixed keys are this card's issue: no. They are a separate fixed-signer notice (PQ-17) on this address, filed as snpbridgereleasevault-02e60f97-fixed-signer.
- Ruled out: Whether a validator seal is a signature another party holds and the vault re-checks later (PQ-15): no. No party holds a seal; a claim proves any later sealed header (claim, claimClassic) or a root cached before (claimCached), so one validator taking real code does not void a claim another party relies on. Two of the four must migrate to stop new proofs, which is the fixed-signer notice above.
- Ruled out: Whether the consent path is closed or dormant: no. conflictUntil() is 0 and conflictReported() is false at the block, and the vault holds SNPAD, so claimBatch and its consent branch are open.
- Ruled out: Whether an EIP-7702 delegation loses the consent: no. EIP-8151 still recovers a delegated account, so only real code loses it.
- Ruled out: Whether a fee consent appears in a real transaction: I found none in the windows I read (the study's two-week window shows only validator seals), so the card says the path is open, not that it has been used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
