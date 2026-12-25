---
id: weightedecdsasigner-d83c4488-rotate-signer-before-migrating
format: 2
title: Smart account guardians must be replaced before they move to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a guardian's account takes real code; it can send the operation itself, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  name: WeightedECDSASigner
  code: verified
  code_url: https://etherscan.io/address/0xd83c448854838d4f50b9df1fa1afafb1f5483fee#code
  copies: 3
  family: 831d86dde03ccd0dd26cdf78fccabedc
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Reinstall this signer with a new guardian list from the account before any of its guardians moves its account
  to real code.
evidence_level: source
checks:
- id: rec-op
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 213
  has: signer = ECDSA.tryRecoverCalldata(proposalHash, sig[i * 65:(i + 1) * 65]);
  says: each guardian signature but the last is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rec-last
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 232
  has: signer = ECDSA.tryRecoverCalldata(userOpHash, sig[sig.length - 65:]);
  says: the last signature is recovered with ECDSA over the userOpHash
  for:
  - what
- id: weight
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 220
  has: uint24 guardianWeight = guardian[signer][id][account].weight;
  says: the recovered address is looked up in the account's stored guardian list
  for:
  - evidence-1
  - what
- id: lastzero
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  lines:
  - 234
  - 238
  has: if (lastWeight == 0) { return SIG_VALIDATION_FAILED_UINT;
  says: a last signer with no stored weight fails validation
  for:
  - what
- id: threshold
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 254
  has: if (totalWeight >= threshold) {
  says: the summed weight must reach the stored threshold
  for:
  - evidence-1
  - what
- id: mapping
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 50
  has: mapping(address guardian => mapping(bytes32 id => mapping(address kernel => GuardianStorage))) public guardian;
  says: guardians are stored per smart account
  for:
  - what
  - whose
- id: install
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  lines:
  - 75
  - 76
  has: 'guardian[_guardians[i]][id][msg.sender] = GuardianStorage({weight: _weights[i], nextGuardian: weightedStorage[id][msg.sender].firstGuardian});'
  says: installing writes the calling account's guardian list
  for:
  - action
  - evidence-2
  - justification
- id: uninstall
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 91
  has: delete guardian[currentGuardian][id][msg.sender];
  says: uninstalling deletes the calling account's guardians
  for:
  - action
  - evidence-2
  - justification
- id: noreinstall
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol
  line: 61
  has: if (_isInitialized(id, msg.sender)) revert AlreadyInitialized(msg.sender);
  says: a new list can be installed only after the old one is uninstalled
  for:
  - action
  - evidence-2
- id: ws
  call: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  fn: weightedStorage(bytes32,address)(uint24,uint24,address)
  args:
  - '0x81880b0600000000000000000000000000000000000000000000000000000000'
  - '0x23971e3758fbcee92403cdf2f76d8b474a2ee971'
  is:
  - 2
  - 2
  - '0xd5e16e617311ac46a4c59e7e1d5da05e07d7211c'
  says: the account has total weight 2 and threshold 2
  for:
  - evidence-3
  - whose
- id: g1
  call: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  fn: guardian(address,bytes32,address)(uint24,address)
  args:
  - '0xd5e16e617311ac46a4c59e7e1d5da05e07d7211c'
  - '0x81880b0600000000000000000000000000000000000000000000000000000000'
  - '0x23971e3758fbcee92403cdf2f76d8b474a2ee971'
  is:
  - 1
  - '0x31b76a6c1ae08f336a0994d477f5fd6f7e4a7643'
  says: the first guardian has weight 1 and links to the second
  for:
  - evidence-3
- id: g2
  call: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  fn: guardian(address,bytes32,address)(uint24,address)
  args:
  - '0x31b76a6c1ae08f336a0994d477f5fd6f7e4a7643'
  - '0x81880b0600000000000000000000000000000000000000000000000000000000'
  - '0x23971e3758fbcee92403cdf2f76d8b474a2ee971'
  is:
  - 1
  - '0x23971e3758fbcee92403cdf2f76d8b474a2ee971'
  says: the second guardian has weight 1 and ends the list
  for:
  - evidence-3
- id: g1code
  code: '0xd5e16e617311ac46a4c59e7e1d5da05e07d7211c'
  is: empty
  says: the first guardian's account has no code
  for:
  - evidence-3
- id: g2code
  code: '0x31b76a6c1ae08f336a0994d477f5fd6f7e4a7643'
  is: empty
  says: the second guardian's account has no code
  for:
  - evidence-3
- id: no1271b
  bytecode: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: gasall
  source: '0xd83c448854838d4f50b9df1fa1afafb1f5483fee'
  file: lib/solady/src/utils/ECDSA.sol
  line: 223
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: the precompile gets all remaining gas
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0x83c177a572e4b80405af3f4b9a36a67d07b462c3f73fb392938c300b74e9ce4c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0x23971e37..., validated by this module, went through EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d83c4488, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WeightedECDSASigner: an account''s operations pass only on ECDSA signatures from its stored guardians
    (ecrecover only, no ERC-1271 or code-size path; 1626ba7e appears only as the returned magic value). PQ-17, INFORMATIONAL:
    an account replaces its guardians by uninstalling and reinstalling the signer; the account read runs Kernel
    v0.3.3 with a separate ECDSA root validator, so it can. Both of its guardians have no code. Kept; the refuter
    agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WeightedECDSASigner.sol:213,232 recover guardians with ECDSA only, weights per account (220, 254); onInstall/onUninstall (59-95) replace the list; node shows 2 code-free guardians, threshold 2"
  claims: "2a718c80a5113719bda85808558d4122b247de1bdac7f0d5e81466485249b941"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "6d81063b18591cdd017827d3cfeb5743d2603a7b0216f9892aca9da8311de6a3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "bcda458b086f433406f7e535de602c353cba96fff73ed292a9f66397857fc6cf"
related: []
---

## What happens

This signer lets a smart account act when guardians holding enough weight sign with ECDSA. If a guardian's account takes real code, it can send the operation to EntryPoint v0.7 itself, so its wallet runs first and vouches; the account can also install a new guardian list.

## Evidence

- The [verified source](https://etherscan.io/address/0xd83c448854838d4f50b9df1fa1afafb1f5483fee#code) recovers each guardian's signature with ECDSA and adds its stored weight up to the threshold.
- In the [verified source](https://etherscan.io/address/0xd83c448854838d4f50b9df1fa1afafb1f5483fee#code), an account changes its guardians by uninstalling this signer and installing it again with a new list.
- At the block, [one account](https://etherscan.io/address/0x23971e3758fbcee92403cdf2f76d8b474a2ee971) needs both of its two guardians, whose accounts hold no code.

## Reviewer notes

### Mechanism

checkUserOpSignature (line 106) runs _validateUserOpSignature: every signature but the last is recovered over an EIP-712 proposal hash with ECDSA.tryRecoverCalldata (line 213), must come in ascending order, and must carry a stored guardian weight; the last is recovered over the userOpHash (line 232) and fails validation when its weight is zero (lines 234-238). The weights must reach the stored threshold (line 254). checkSignature (ERC-1271 for the account) does the same over one hash (lines 285-317). Guardians, weights and threshold are stored per (id, account) and written only by onInstall (lines 59-83), called by the account itself; onUninstall (lines 85-95) deletes them, and onInstall reverts while the list is set (line 61). Under EIP-8151 a guardian with real code recovers to zero: as a non-last signer it breaks the order check and reverts, as the last it has zero weight. The account 0x2397...e971 (a proxy) has threshold 2 and two guardians of weight 1 under id 0x81880b06, both with empty code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for guardians with code: the source asks no guardian anything; it only recovers with tryRecoverCalldata (lines 213, 232, 286, 306). The bytes 1626ba7e appear in the runtime code twice as the magic value this signer returns to its account, not as a call; 0b135d3f is absent.
- Ruled out: a fixed gas amount: tryRecoverCalldata calls the precompile with gas() (solady ECDSA.sol line 223), so no rated gas finding.
- Ruled out: another setter of the guardians: only _signerOninstall writes guardian and weightedStorage; there is no add or remove function.
- Ruled out: the stateless entry points (validateSignatureWithData, validateSignatureWithDataWithSender) take the guardian list from the caller's data, not from stored keys; a guardian with code fails there too and the caller passes a new list.
- Ruled out: no replay is listed for this code; the old note's executed revert is not cited. The study's window shows one transaction (0x83c177a5...) in which this signer recovered both guardians of the account read above.
- Ruled out: the row stands for three addresses with this code; this card covers this address only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
