---
id: weightedvalidator-144f02c1-rotate-signer-before-migrating
format: 2
title: Kernel guardian keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a guardian's account takes real code, and the account can replace that key
  with renew first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  name: WeightedValidator
  code: verified
  code_url: https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 265
impact: liveness
action: Replace a guardian key with renew, through the account, before that guardian's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 155
  - 161
  has: if (ECDSA.recover(hash, sig) == signer) {
  says: a k1 signature is recovered with ECDSA and compared with the guardian's stored address
  for:
  - evidence-1
  - justification
  - what
- id: k1
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 245
  - 246
  has: sigCheck = _checkK1Sig(hash, sig[1:], address(bytes20(strg.encodedPublicKey)));
  says: a k1 guardian is checked against the 20-byte key stored for it
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 233
  has: 'return sigCheck && (currentApproval >= validatorStrg.threshold) ? 0 : 1;'
  says: the operation passes only when the signed weight reaches the account's threshold
  for:
  - justification
  - what
- id: r1
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 163
  - 172
  has: function _checkR1Sig(bytes32 hash, bytes calldata sig, uint256 x, uint256 y) internal view returns (bool)
    {
  says: an r1 guardian is checked by WebAuthn and P256, not by ECDSA
  for:
  - what
- id: isvalidsig
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 276
  - 292
  has: 'return currentApproval >= weightedStorage[msg.sender].threshold ? ERC1271_MAGICVALUE : ERC1271_INVALID;'
  says: the account's ERC-1271 answers use the same guardian check
  for:
  - what
- id: revert
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 86
  - 109
  has: if returndatasize() { break }
  says: a recovery that returns nothing leaves the loop and reverts with InvalidSignature (lines 87-89)
  for:
  - justification
  - what
- id: gas
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: lib/solady/src/utils/ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the recovery forwards all gas to the precompile, so no fixed amount is given
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing from a recovery whose account has real code
  for:
  - justification
  - what
- id: renew
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 126
  - 140
  has: _addGuardians(guardianData, msg.sender);
  says: renew, called by the account, installs a new guardian set and threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: renewgate
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 127
  has: if (!_isInitialized(msg.sender)) revert NotInitialized(msg.sender);
  says: renew runs only for the account that calls it
  for:
  - action
  - evidence-2
- id: peraccount
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 45
  has: mapping(address kernel => WeightedValidatorStorage) public weightedStorage;
  says: each account keeps its own guardian list, threshold and count
  for:
  - whose
- id: live
  call: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: weightedStorage(address)(uint24,uint24,uint32)
  args:
  - '0x63e3eb7757424eb5a17837910c438fc565a0ff41'
  is:
  - 1
  - 1
  - 1
  says: account 0x63e3…ff41 has total weight 1, threshold 1 and one guardian
  for:
  - evidence-3
- id: guardian0
  call: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: guardian(uint256,address)(bytes1,uint24,bytes)
  args:
  - 0
  - '0x63e3eb7757424eb5a17837910c438fc565a0ff41'
  is:
  - '0x01'
  - 1
  - '0xd1d774ee4f73c5d7f680ce8af8a283e420339c35'
  says: that guardian is a k1 key of weight 1, 0xd1d7…9c35
  for:
  - evidence-3
- id: live2
  call: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: weightedStorage(address)(uint24,uint24,uint32)
  args:
  - '0xaa09166e33a77d3247778c1d4d197ed06a94b135'
  is:
  - 200
  - 100
  - 2
  says: account 0xaa09…b135 has total weight 200, threshold 100 and two guardians
  for:
  - notes
- id: live3
  call: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: weightedStorage(address)(uint24,uint24,uint32)
  args:
  - '0x40d4face8ad7ec379dcb353b310b0c3ce4420777'
  is:
  - 700
  - 100
  - 7
  says: account 0x40d4…0777 has total weight 700, threshold 100 and seven guardians
  for:
  - notes
- id: keycode
  code: '0xd1d774ee4f73c5d7f680ce8af8a283e420339c35'
  is: empty
  says: the guardian key holds no code at the block, so the check works today
  for:
  - notes
- id: nopause
  selector: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: paused()
  absent: true
  says: the runtime code carries no paused flag
  for:
  - notes
- id: noowner
  selector: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: owner()
  absent: true
  says: the runtime code carries no owner function
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0x5849a8cf3b551f0d244a1b0b18767784eefb012953c4d86548ef1982441b751e'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0xaa09..., validated by this module, went through EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-144f02c1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: this Kernel weighted validator compares a recovered ECDSA guardian with the
    key stored for the account (WeightedValidator.sol 156 and 246, no ERC-1271 branch), and renew (126-140, gated
    on the account as msg.sender) replaces the guardian set, so a guardian whose account takes real code only has
    to be replaced before it migrates. The path is live, not dormant: the dossier''s scan sees 42 recoveries in
    19 transactions of its two-week window and the address had 265 calls in 90 days; there is no pause, window,
    cap or owner on the way, and only the account can change its set (renew, or onUninstall then onInstall). The
    sharp case is the account 0x63e3...ff41 (one guardian of weight 1, threshold 1), whose single key the threshold
    needs; two other accounts read (200/100 and 700/100) survive one key migrating, so the card speaks of the key
    the threshold needs. The refuter agreed with no objection; it noted that 0x63e3...ff41 has another root validator,
    so this module is a permission validator there, installed with the stated 1/1/1 set. The dossier''s replay was
    not cited (it places code at a different address than the guardian this module stores), so evidence stays source.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The guardian check is Solady ECDSA.recover against the stored k1 key (WeightedValidator.sol 155-161, 245-246), renew replaces the set for the calling account (126-140), and account 0x63e3...ff41 reads 1/1/1 with a key holding no code at the block."
  claims: "3dc2653c4374dd07ce51a51b67add32d71bf842edbd0c8a02bdf40f06a43af03"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "e99687e12debdc21ca7ba138f38bccff5c290f8f3d4b59f22e31456d1fb2c8cf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "ca8bfaccda5d9d9ff733629d9e2c154bc57b0b732aa3909c87fbaa38e1cd078f"
related: []
---

## What happens

A Kernel account's user operations pass when guardians holding its threshold sign, with ECDSA or a P-256 passkey. If a guardian's account takes real code, it can send the operation to EntryPoint v0.7 itself, so its wallet vouches first; the account can also replace it with renew.

## Evidence

- [The verified source](https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code) recovers a guardian's signature with ECDSA and compares it with the key stored for the account.
- [renew](https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code) is called by the account and installs a new guardian set, weights and threshold.
- [Account 0x63e3…ff41](https://etherscan.io/address/0x63e3eb7757424eb5a17837910c438fc565a0ff41) uses this module with one guardian of weight 1 and a threshold of 1.

## Reviewer notes

### Mechanism

validateUserOp (203-235) reads the account's record from weightedStorage[msg.sender] and the guardian signatures from userOp.signature. Every signature but the last is checked by _checkSigVote against the approval hash of the call data and nonce; the last against userOpHash. _checkSigVote bounds the index by guardianLength (242), reads guardian[idx][msg.sender] (243) and, for a k1 guardian, calls _checkK1Sig (246), which compares Solady ECDSA.recover of the hash and of its signed-message variant with address(bytes20(encodedPublicKey)) (155-161). An r1 guardian goes to WebAuthn and P256 instead (163-189). A weight counts once per operation (251-255) and the operation passes only when the sum reaches the threshold (233). isValidSignatureWithSender (276-292) runs the same ECDSA check for ERC-1271 answers. Solady's recover reverts when the precompile returns nothing (ECDSA.sol 87-108), so a k1 guardian with real code reverts the check, and leaving it out loses its weight. renew (126-140), called by the account, deletes its guardians and installs a new set, weights and threshold. onInstall (114-124) installs once; onUninstall (149-153) deletes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a guardian with code: the module never calls the guardian, it only recovers with ECDSA (155-161, 246).
- Ruled out: a fixed gas amount: Solady's recover forwards gas() to the precompile, so the change's extra 3,100 gas is paid and not capped.
- Ruled out: the r1 path: WebAuthn is checked against a stored P256 key through precompile 0x100 or the Daimo verifier, which the change does not touch, so only k1 guardians are affected.
- Ruled out: the study's replay of 0x0321f6…: it puts real code at 0x4e56a2…, not the guardian stored here for the one operation it validates here (0x63e3…, guardian 0xd1d7…); it bundles three operations and its revert under the change is another check's, so it is not cited.
- Ruled out: an unused address: not a proxy, and accounts keep live sets here at the block: 0x63e3… 1/1, 0xaa09… 200/100, 0x40d4… 700/100.
- Ruled out: a key already broken: the guardian keys read hold no code at the block, so the check works today.
- Ruled out: who can reopen it: only the account, through renew or onUninstall then onInstall; a guardian cannot change its own entry.
- Ruled out: the accounts whose threshold one guardian meets (0xaa09…, 0x40d4…): one key migrating costs a signature, not the account.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
