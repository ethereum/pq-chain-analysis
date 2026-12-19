---
id: ownablevalidator-00000000-rotate-signer-before-migrating
format: 2
title: Rhinestone validator owners must be rotated before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code that does not answer ERC-1271; the account can replace
  that owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  name: OwnableValidator
  project: rhinestone
  label: 'Rhinestone: Ownable Validator'
  code: verified
  code_url: https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19604
impact: liveness
unfixed: no-vouch
action: Swap an owner out (add new, then remove old) before its account takes real code; stateless-check callers
  update the list they pass.
evidence_level: source
checks:
- id: v-pick
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 49
  - 52
  has: if (v == 0) {
  says: the signature's own v byte chooses between the ERC-1271 branch and ECDSA
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ecdsa-branch
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  line: 63
  has: '_signer = ECDSA.tryRecover({ hash: dataHash, v: v, r: r, s: s });'
  says: a v of 27/28 is recovered with ECDSA and the result counted as the signer
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 267
  - 270
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: tryRecover calls the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: erc1271
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 117
  - 120
  has: ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)
  says: a v = 0 signature counts only if the signer's code returns the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: config
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 384
  has: address[] memory signers = CheckSignatures.recoverNSignatures(hash, data, _threshold);
  says: the account's user operations and ERC-1271 requests are checked through this library
  for:
  - what
- id: owner-match
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 394
  has: if (owners.contains(account, signers[i])) {
  says: each returned address counts only if it is one of the account's stored owners
  for:
  - evidence-1
  - what
  - whose
- id: purpose
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 14
  - 16
  has: Module that allows users to designate EOA owners
  says: the module guards users' own smart accounts
  for:
  - whose
- id: add
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 182
  - 202
  has: owners.push(account, owner);
  says: addOwner adds an owner for the calling account
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 214
  - 226
  has: owners.pop(account, prevOwner, owner);
  says: removeOwner removes an owner of the calling account
  for:
  - action
  - evidence-2
  - justification
- id: remove-guard
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 219
  has: if (ownerCount[account] == threshold[account]) {
  says: an owner cannot be removed while the owner count equals the threshold, so a new owner is added first
  for:
  - action
- id: team
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 17
  has: '@author Rhinestone'
  says: the verified source names Rhinestone as its author
  for:
  - project
- id: stateless
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 316
  - 326
  has: (uint256 _threshold, address[] memory _owners) = abi.decode(data, (uint256, address[]));
  says: validateSignatureWithData takes the owners and threshold from data the caller passes, not from the stored
    list
  for:
  - action
  - evidence-3
- id: stateless-match
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 349
  has: (bool found,) = _owners.searchSorted(signers[i]);
  says: the stateless check counts a signer only if it is in the caller's list
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13fdb523, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1/action: the module has a second, stateless path (validateSignatureWithData)
    whose owners come from caller-supplied data, not stored owners; addOwner/removeOwner do not rotate those, so
    the card must name that path and say the owner list in that configuration must be updated too. (the card was
    edited after this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rhinestone OwnableValidator (verified): an account''s operations pass when enough of its stored
    owners sign; owners sign with ECDSA (v 27/28), and a v = 0 signature asks the named owner through ERC-1271 instead.
    An owner whose account takes real code stops counting by ECDSA and counts only if its new code answers ERC-1271;
    the account can swap owners with addOwner then removeOwner. Re-rated from LOW to INFORMATIONAL PQ-17. The first
    author proposed not affected on the ERC-1271 branch; the first refuter agreed, the second showed the ECDSA form
    is lost (LESSONS.md, a fallback chosen by the signer is a notice; the filed Nexus card treats this validator''s
    owners as affected), and a fresh author wrote the card. Its refuter then showed the stateless validateSignatureWithData,
    which checks a caller-passed owner list; the reader added it as a third Evidence bullet, in the action and in
    ruled_out. Project rhinestone from the source''s author line.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recoverNSignatures picks ECDSA or ERC-1271 by v (CheckNSignatures.sol:49-63,117-120), owners matched at OwnableValidator.sol:394; addOwner/removeOwner (182-232) act on msg.sender"
  claims: "57cd70127f1e79451cac84dfc7a725991f3c6e071284d990899f06f8783c36e7"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "58f8663f0c1385a82b03fde6e52f77cce7b8fb6a6754c1e8e3bcdc61f1ebf95a"
related: []
---

## What happens

This validator lets a smart account approve operations when enough of its stored owners sign; owners sign with ECDSA today. An owner whose account takes real code stops counting through ECDSA, and counts only if its new code answers ERC-1271: the recovery runs before any code of the owner.

## Evidence

- [recoverNSignatures](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) lets the signature pick ECDSA or ERC-1271, and the result must be a stored owner.
- [addOwner and removeOwner](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) let the account itself replace an owner.
- [validateSignatureWithData](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) matches signers against an owner list its caller passes, which addOwner and removeOwner do not change.

## Reviewer notes

### Mechanism

validateUserOp and isValidSignatureWithSender call _validateSignatureWithConfig (OwnableValidator.sol 368-406), which calls CheckSignatures.recoverNSignatures (line 384) and counts each returned address that is in the account's stored owner list (line 394) against the account's threshold. In recoverNSignatures (CheckNSignatures.sol 44-69) the signature's own v byte picks the scheme: v = 0 takes the signer address from r and asks it isValidSignature (ERC-1271, lines 117-120); v > 30 and v = 27/28 use Solady tryRecover, a staticcall to the ecrecover precompile (ECDSA.sol 267-270). Under EIP-8151 the ECDSA branch returns nothing for an owner with real code, so that owner counts only through the ERC-1271 form, which its new code must support. addOwner (182-205) and removeOwner (214-232) act on msg.sender as the account; removeOwner reverts when the owner count equals the threshold (219), so a new owner is added first. The stateless validateSignatureWithData (316-362) takes owners from its caller's data; the same branch applies.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected through the ERC-1271 branch: the signer chooses it by v, owners sign with ECDSA today, and it helps only an owner whose new code answers isValidSignature for this hash.
- Ruled out: the recorded replay of tx 0xe4d2f7af... with code at signer 0x177bfcdd reverts and succeeds with a delegation, but it goes through another entry contract (0x00000000005ad9ce...) and its calls were not read, so it is not cited as evidence.
- Ruled out: a breakage with nobody migrating: the same replay succeeds under EIP-8151 alone; any gas cost is the separate sender-gas-limits row.
- Ruled out: the stateless path validateSignatureWithData (lines 316-362) recovers the same way but against an owner list in its calldata; rotating stored owners does not reach it, so its callers must change the list they pass (raised by the refuter; which path live transactions use needs traces).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
