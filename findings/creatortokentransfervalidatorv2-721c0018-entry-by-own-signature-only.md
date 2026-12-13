---
id: creatortokentransfervalidatorv2-721c0018-entry-by-own-signature-only
format: 2
title: Accounts that take real code can no longer register here as EOAs
status: candidate
severity: INFORMATIONAL
justification: Breaks only for an account that moves to real code unregistered; a registration made before stays.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  name: CreatorTokenTransferValidatorV2
  code: verified
  code_url: https://etherscan.io/address/0x721c00182a990771244d7a71b9fa2ea789a3b433#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2379
impact: liveness
action: Tell holders to call verifySignature before moving their accounts to real code; list owners can whitelist
  those that did not.
evidence_level: source
checks:
- id: recover
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/EOARegistry.sol
  line: 55
  has: if(_msgSender() != ECDSA.recover(signedMessageHash, signature)) {
  says: verifySignature requires the address recovered with ECDSA to be the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recovervrs
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/EOARegistry.sol
  line: 79
  has: if(msg.sender != ECDSA.recover(signedMessageHash, v, r, s)) {
  says: verifySignatureVRS requires the same, from v, r and s
  for:
  - what
- id: set
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/EOARegistry.sol
  line: 59
  has: eoaSignatureVerified[_msgSender()] = true;
  says: a matching signature registers the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: private
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/EOARegistry.sol
  line: 33
  has: mapping (address => bool) private eoaSignatureVerified;
  says: the registration mapping is private to the registry, which only sets entries to true
  for:
  - justification
  - what
- id: msg
  call: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  fn: MESSAGE_TO_SIGN()(string)
  is: EOA
  says: the message an account signs to register is EOA
  for:
  - what
- id: zero
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature, so recover reverts
  for:
  - what
- id: receiver
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/CreatorTokenTransferValidatorV2.sol
  lines:
  - 228
  - 236
  has: revert CreatorTokenTransferValidator__ReceiverProofOfEOASignatureUnverified();
  says: under the EOA receiver rule a transfer to an unregistered receiver reverts
  for:
  - evidence-2
  - what
  - whose
- id: bypass
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/CreatorTokenTransferValidatorV2.sol
  line: 230
  has: if (!whitelist.nonEnumerableAccounts[to]) {
  says: a receiver whitelisted on the collection's list passes without registering
  for:
  - action
  - evidence-2
  - what
- id: levels
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/CreatorTokenTransferValidatorV2.sol
  lines:
  - 315
  - 317
  has: receiverConstraints = ReceiverConstraints.EOA;
  says: level Six applies the EOA receiver rule
  for:
  - what
- id: addwl
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/CreatorTokenTransferValidatorV2.sol
  lines:
  - 543
  - 547
  has: onlyListOwner(id)
  says: a list's owner adds accounts to its whitelist
  for:
  - action
- id: levels8
  source: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  file: src/utils/CreatorTokenTransferValidatorV2.sol
  lines:
  - 321
  - 323
  has: receiverConstraints = ReceiverConstraints.EOA;
  says: the final branch, level Eight, applies the EOA receiver rule
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-721c0018, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CreatorTokenTransferValidatorV2 (verified): an account is registered as an EOA only when it signs
    "EOA" with its own ECDSA key; collections at transfer-security levels Six and Eight accept only registered or
    whitelisted receivers. Re-rated LOW to INFORMATIONAL, PQ-21: only an account that moves to real code before
    registering can no longer register; past registrations stay, an EIP-7702 delegation still works, and a list
    owner can whitelist the account instead. Action: tell holders to register before migrating. Candidate: which
    collections use levels Six or Eight and which contracts read isVerifiedEOA is open. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and the node reads; replays, where cited, come from the study record"
  claims: "62ab6c7dea1c6c5461f077240c9e06f5683d1377ccf60191fd5245b3c098576e"
related: []
---

## What happens

This validator registers an account as an EOA only if the caller signs "EOA" with ECDSA. At levels Six and Eight, collections accept only registered or whitelisted receivers. An account with real code can no longer register; an EIP-7702 delegation still can.

## Evidence

- [verifySignature](https://etherscan.io/address/0x721c00182a990771244d7a71b9fa2ea789a3b433#code) registers the caller only if the recovered signer is the caller.
- [applyCollectionTransferPolicy](https://etherscan.io/address/0x721c00182a990771244d7a71b9fa2ea789a3b433#code) refuses an unregistered receiver unless the collection's list whitelists it.

## Reviewer notes

### Mechanism

verifySignature and verifySignatureVRS (EOARegistry.sol, lines 50-86) recover a signature over the fixed personal-sign hash of "EOA" and require the recovered address to equal the caller; they then set eoaSignatureVerified[caller] to true. The mapping is private and written only there, with no function that removes an entry. OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol, lines 152-154), which is what EIP-8151 returns for an account with real code, so such an account cannot register. applyCollectionTransferPolicy (CreatorTokenTransferValidatorV2.sol, lines 228-236) refuses a receiver that is not registered, unless the collection's list whitelists its address or code hash; transferSecurityPolicies maps levels Six and Eight to that EOA receiver rule (lines 315-323). List owners add accounts with addAccountsToWhitelist (onlyListOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct registration without a signature: the mapping is private to EOARegistry and only verifySignature and verifySignatureVRS write it (lines 59 and 83).
- Ruled out: an ERC-1271 path: neither registration function asks the caller's code.
- Ruled out: a gas amount fixed in the code: recovery goes through OpenZeppelin's ECDSA library, which calls ecrecover with all gas.
- Ruled out: loss of anything already held: a registration made before the account moves to real code stays true; whitelisting by the list owner stays open as a second way in.
- Ruled out: upgradeability: not a proxy, no admin read by the tool; levels Five and Seven refuse receivers with code regardless of EIP-8151, which is not this issue.

### Questions

- Which collections set transfer security level Six or Eight on this validator (SetTransferSecurityLevel events with level 6 or 8), and which other contracts read isVerifiedEOA (for example a token wrapper's staker rule)? This says who relies on the registry; the 2,379 calls in 90 days are not split by function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
