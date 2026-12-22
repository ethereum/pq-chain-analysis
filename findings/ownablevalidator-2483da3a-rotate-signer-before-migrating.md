---
id: ownablevalidator-2483da3a-rotate-signer-before-migrating
format: 2
title: Account owners must swap keys or sign by ERC-1271 before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; the account can swap that owner, or the owner
  can sign by ERC-1271.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2483da3a338895199e5e538530213157e931bf06'
  name: OwnableValidator
  project: rhinestone
  label: 'created by Rhinestone: Module Registry'
  code: verified
  code_url: https://etherscan.io/address/0x2483da3a338895199e5e538530213157e931bf06#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1535
impact: liveness
unfixed: no-vouch
action: Add a new owner with addOwner and remove the old one, or give the new code ERC-1271, before an owner's account
  takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 376
  - 377
  has: CheckSignatures.recoverNSignatures(ECDSA.toEthSignedMessageHash(hash), data, _threshold);
  says: the module recovers threshold-many signatures over the signed hash
  for:
  - evidence-1
  - what
- id: contains
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 387
  has: if (owners.contains(account, signers[i])) {
  says: a recovered signer counts only if it is a stored owner of the account
  for:
  - evidence-1
  - what
- id: thr
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 393
  has: if (validSigners >= _threshold) {
  says: the operation passes when the owners that signed reach the threshold
  for:
  - what
- id: v0
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 49
  - 53
  has: _signer = address(uint160(uint256(r)));
  says: a signature with v of 0 names a contract signer in r
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 88
  - 91
  has: ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)
  says: that contract signer is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tryrec
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  line: 103
  has: '_signer = ECDSA.tryRecover({ hash: dataHash, v: v, r: r, s: s });'
  says: any other signature is recovered with ECDSA, whatever code the signer has
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 350
  - 357
  has: 1, // Address of `ecrecover`.
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: add
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 174
  - 176
  has: address account = msg.sender;
  says: addOwner acts on the calling account
  for:
  - action
  - evidence-2
  - justification
- id: push
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 194
  has: owners.push(account, owner);
  says: addOwner adds the new owner to the account's list
  for:
  - action
  - evidence-2
- id: remove
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 206
  - 218
  has: owners.pop(account, prevOwner, owner);
  says: removeOwner removes an owner from the calling account's list
  for:
  - action
  - evidence-2
- id: remove-guard
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 211
  has: if (ownerCount[account] == threshold[account]) {
  says: removeOwner reverts when the owner count equals the threshold
  for:
  - action
  - evidence-2
- id: author
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 17
  has: '@author Rhinestone'
  says: the verified source names Rhinestone as its author
  for:
  - project
- id: tx
  tx: '0x7f957b5e2eb8108bec47473b79ac39975324b2cebd8c570aaa3c201c05d8b6cf'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a handleOps to the EntryPoint for account 0x1f6646aa, whose nonce key names this module, succeeded
  for:
  - evidence-3
- id: acc-owners
  call: '0x2483da3a338895199e5e538530213157e931bf06'
  fn: getOwners(address)(address[])
  args:
  - '0x1f6646aa857ff83b25eab46b549ddb7578b008c1'
  is:
  - '0xd8e3c1bf8e86fbac3956c8464113ddf6bd839617'
  says: account 0x1f6646aa has one owner here, 0xd8e3c1bf
  for:
  - evidence-3
  - whose
- id: acc-thr
  call: '0x2483da3a338895199e5e538530213157e931bf06'
  fn: threshold(address)(uint256)
  args:
  - '0x1f6646aa857ff83b25eab46b549ddb7578b008c1'
  is: '1'
  says: account 0x1f6646aa needs one owner's signature
  for:
  - evidence-3
- id: acc-code
  code: '0x1f6646aa857ff83b25eab46b549ddb7578b008c1'
  is: contract
  says: account 0x1f6646aa is a contract (a Safe proxy)
  for:
  - whose
- id: signer-code
  code: '0xd8e3c1bf8e86fbac3956c8464113ddf6bd839617'
  is: empty
  says: the owner 0xd8e3c1bf has no code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2483da3a338895199e5e538530213157e931bf06'
  is: '0'
  says: the module holds no ETH; the money is in the accounts that use it
  for:
  - whose
- id: signer-nonce
  nonce: '0xd8e3c1bf8e86fbac3956c8464113ddf6bd839617'
  is: 0
  says: the owner 0xd8e3c1bf has a nonce of 0
  for:
  - notes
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
- who: r-2483da3a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rhinestone OwnableValidator 1.0.0: owner signatures by Solady ECDSA, ERC-1271 only when v=0;
    owners can be swapped; PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Rhinestone OwnableValidator 1.0.0: owner signatures by Solady ECDSA, ERC-1271 only when v=0; owners can be swapped; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "eb7b6f6db8249be07217f470dbe2b3cf166bc8787b93ad4ed84b805f42481edc"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "cd4b8e2400a68c21f2e4fff2bfeec43a5c299ecd7bc7689f05262aca3134b6be"
related: []
---

## What happens

This module approves a smart account's operations when a threshold of the account's stored owners sign. An owner whose account takes real code no longer counts with an ECDSA signature, only through ERC-1271: the recovery runs before any code of the owner.

## Evidence

- [OwnableValidator](https://etherscan.io/address/0x2483da3a338895199e5e538530213157e931bf06#code) recovers each signature with ECDSA, or asks ERC-1271 when v is 0, and counts stored owners.
- Each account changes its own owners with [addOwner and removeOwner](https://etherscan.io/address/0x2483da3a338895199e5e538530213157e931bf06#code); removeOwner refuses to go below the threshold.
- This [user operation](https://etherscan.io/tx/0x7f957b5e2eb8108bec47473b79ac39975324b2cebd8c570aaa3c201c05d8b6cf) names this module in its nonce and passes with one ECDSA signature.

## Reviewer notes

### Mechanism

validateUserOp and isValidSignatureWithSender call _validateSignatureWithConfig (OwnableValidator 360-399): it reads threshold[account] (zero returns false), recovers threshold-many signatures with CheckSignatures.recoverNSignatures over the eth-signed hash (376-377), sorts and dedups them and counts those in the account's SentinelList (387), approving at the threshold (393). CheckNSignatures 44-106 picks the scheme by v: v=0 asks the address in r through ERC-1271 isValidSignature(bytes32,bytes) (49-91), v>30 and the rest use Solady ECDSA.tryRecover (96-103), which staticcalls the ecrecover precompile with all gas and returns zero on failure. The module picks by the signer's v, not by checking the signer's code first, so an ECDSA-format signature from an owner with real code recovers nothing under EIP-8151. Owners are per account: onInstall, addOwner, removeOwner and setThreshold act on msg.sender (61-224); removeOwner reverts when ownerCount equals threshold, so a sole owner is swapped by adding first. The module has no admin, pause or upgrade path; its only guard is threshold[account] != 0. At block 26,438,999 account 0x1f6646aa (a Safe proxy) has threshold 1 and the single owner 0xd8e3c1bf, an account with no code and a nonce of 0, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected by an ERC-1271 path: the path exists (v = 0) but the signer chooses it; ECDSA-format signatures are not routed to the signer's code first, unlike a code-first checker (OpenZeppelin 5.1+ SignatureChecker). Solady SignatureCheckerLib is imported but not called; recovery is Solady ECDSA.tryRecover (library version not stated in the source).
- Ruled out: a direct-call path (the signed-shortcut pattern): the module has no function an owner calls to approve an account's operation; validateUserOp and isValidSignatureWithSender are views answering the account.
- Ruled out: a break with nobody migrating: tryRecover forwards all gas to the precompile; the replay of 0x7f957b5e succeeds under EIP-8151 alone and with a delegation at the signer. It is not cited: it fails with real code at the signer, but that key is also the Safe's own owner, and the calls were not traced to show which check fails.
- Ruled out: an unused address or copies: 1,535 transactions called it in the 90 days to the block; the dossier lists no copies, proxies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
