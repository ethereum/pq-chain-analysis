---
id: originationcontroller-b7bfcca7-signed-shortcut-lost
format: 2
title: Arcade loan signers whose accounts take real code lose signed loan terms
status: confirmed
severity: INFORMATIONAL
justification: A party loses only the signed way, and only by moving its account to real code; approve and direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  name: OriginationController
  project: arcade-xyz
  code: verified
  code_url: https://etherscan.io/address/0xb7bfcca7d7ff0f371867b770856fac184b185878#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell borrowers and lenders to approve another signer, or start loans themselves, before their account takes
  real code.
evidence_level: source
checks:
- id: recover-token
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  line: 522
  has: signer = ECDSA.recover(sighash, sig.v, sig.r, sig.s);
  says: recoverTokenSignature recovers the signer of the loan terms with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover-items
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  line: 563
  has: signer = ECDSA.recover(sighash, sig.v, sig.r, sig.s);
  says: recoverItemsSignature recovers the signer of item-based terms with ECDSA
  for:
  - evidence-1
- id: ecdsa-zero
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 173
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 188
  - 189
  has: _throwError(error);
  says: recover reverts on that error instead of returning
  for:
  - evidence-1
  - justification
  - what
- id: signing-side
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  lines:
  - 780
  - 782
  has: if (!isSelfOrApproved(signingCounterparty, signer) && !isApprovedForContract(signingCounterparty, sig, sighash))
    {
  says: the recovered signer must be the other party or approved by it, else that party is asked through ERC-1271
  for:
  - what
- id: approve-counts
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  lines:
  - 482
  - 484
  has: return target == signer || isApproved(target, signer);
  says: an address the party approved counts as the party
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-fn
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  lines:
  - 425
  - 431
  has: _signerApprovals[msg.sender][signer] = approved;
  says: any caller can approve another address to sign or start loans for it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: caller-side
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  lines:
  - 775
  - 777
  has: if (!isSelfOrApproved(callingCounterparty, caller) && !isApprovedForContract(callingCounterparty, sig, sighash))
    {
  says: the calling side only needs to be the counterparty itself or approved by it
  for:
  - action
  - justification
  - what
- id: originator
  call: '0x89bc08ba00f135d608bc335f6b33d7a9abcc98af'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0e3bd0540e03bb6bc6bbfab3c1f0a7fa58fced33dc3256731217fd01a20479b8'
  - '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  is: 'true'
  says: LoanCore gives this address its originator role
  for:
  - evidence-2
  - what
- id: originator-count
  call: '0x89bc08ba00f135d608bc335f6b33d7a9abcc98af'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0e3bd0540e03bb6bc6bbfab3c1f0a7fa58fced33dc3256731217fd01a20479b8'
  is: '1'
  says: LoanCore has one originator
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0x89bc08ba00f135d608bc335f6b33d7a9abcc98af'
  fn: paused()(bool)
  is: 'false'
  says: LoanCore is not paused
  for:
  - what
- id: last-loan
  tx: '0x6b41b4437b99013e59995914de01921e94d15111e6790d2f4a29afbf1c2cba87'
  to: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  ok: true
  says: a call to this controller succeeded
  for:
  - evidence-2
- id: team
  source: '0xb7bfcca7d7ff0f371867b770856fac184b185878'
  file: contracts/OriginationController.sol
  line: 50
  has: Arcade.xyz lending protocol
  says: the verified source names the Arcade.xyz lending protocol
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7bfcca7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Arcade.xyz OriginationController recovers ECDSA first and reverts
    before ERC-1271; a party can start the loan itself or name a signer with approve. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "506bc1b2c6c5cd22734b002613d4491feb5be0777be61c0055429628f715b1b1"
related: []
---

## What happens

Arcade's loan controller starts a loan when one party calls it with the other's ECDSA-signed terms; it is the lending core's only originator, and the core is not paused. Once a signer's account takes real code, its signature makes the recovery revert; approve and direct calls still work.

## Evidence

- [recoverTokenSignature](https://etherscan.io/address/0xb7bfcca7d7ff0f371867b770856fac184b185878#code) recovers the signer with ECDSA, which reverts when no address comes back.
- [A signed loan](https://etherscan.io/tx/0x6b41b4437b99013e59995914de01921e94d15111e6790d2f4a29afbf1c2cba87) went through it; the lending core lists it as its only originator.
- [approve](https://etherscan.io/address/0xb7bfcca7d7ff0f371867b770856fac184b185878#code) lets a party name another address whose signature then counts for it.

## Reviewer notes

### Mechanism

initializeLoan, initializeLoanWithItems, the two collateral-permit variants and the two rollovers compute the EIP-712 hash of the terms and call ECDSA.recover (lines 522 and 563). OpenZeppelin's recover reverts with 'ECDSA: invalid signature' when ecrecover returns zero (ECDSA.sol lines 171-173, 188-189). Only after that does _validateCounterparties (lines 756-786) compare the recovered signer with the signing counterparty or its approved addresses (isSelfOrApproved, line 780) and, failing that, ask the counterparty through ERC-1271 with r, s, v and extraData (isApprovedForContract, lines 454-472). Under EIP-8151 ecrecover returns nothing for an account with real code, so a signature by such a party's old key reverts in recover and never reaches the ERC-1271 check. The party keeps two direct ways: approve(signer, true) (lines 425-431) lets anyone name an address whose recovered signature counts for them (line 780), and the calling side only needs to be the counterparty or approved (line 775), so a party can start a loan itself against the other side's signature. The controller is the only holder of ORIGINATOR_ROLE in LoanCore 0x89bc08ba00f135d608bc335f6b33d7a9abcc98af, which is not paused; a signed initializeLoan succeeded at block 24,077,087.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback (owner ruling #1030): the fallback exists with the full signature, but it runs only after ECDSA.recover, which reverts when ecrecover returns zero; a signature by the old key of an account with real code therefore never reaches it. A wallet could still pass by prefixing a valid ECDSA tuple from another key without real code, which is not the old-key signature.
- Ruled out: dormant path: LoanCore 0x89bc08ba00f135d608bc335f6b33d7a9abcc98af has this address as its only ORIGINATOR_ROLE member and paused() is false at the block; USDC and WETH are allowed currencies.
- Ruled out: fixed gas: the recovery is OpenZeppelin's ecrecover call with all gas; no constant gas amount, and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: rechecked later: the signature is checked in the same call that starts the loan, so it is not a signature another party already acted on.
- Ruled out: unused implementation: not a proxy implementation; the code hash read at the block matches the dossier's, and it is called directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
