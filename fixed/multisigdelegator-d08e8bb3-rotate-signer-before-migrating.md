---
id: multisigdelegator-d08e8bb3-rotate-signer-before-migrating
format: 2
title: Smart account locks up if its only signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; it can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd08e8bb3d754641bbf6dd2e797b1b52703f00486'
  name: MultiSigDeleGator
  code: verified
  code_url: https://etherscan.io/address/0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7#code
  proxy_of: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  copies: 3
  family: 0c5ef9d5e93ab6d852afc18e6d4c28fe
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1154
impact: funds-locked
action: Replace the signer key with replaceSigner, to an address without code, before moving the signer's account
  to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/MultiSigDeleGator.sol
  line: 345
  has: currentOwner_ = ECDSA.recover(_hash, signature_);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/MultiSigDeleGator.sol
  line: 347
  has: if (currentOwner_ <= lastOwner_ || !s_.isSigner[currentOwner_]) return ERC1271Lib.SIG_VALIDATION_FAILED;
  says: a recovered address that is not a stored signer fails the check
  for:
  - evidence-1
  - what
- id: userop
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/DeleGatorCore.sol
  line: 546
  has: bytes4 result_ = _isValidSignature(_userOpHash, _userOp.signature);
  says: user operations are validated by the signer check
  for:
  - what
- id: isvalid
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/DeleGatorCore.sol
  line: 300
  has: return _isValidSignature(_hash, _signature);
  says: the account's ERC-1271 answer, used for its delegations, is the same signer check
  for:
  - what
- id: gate
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/DeleGatorCore.sol
  line: 107
  has: if (msg.sender != address(entryPoint) && msg.sender != address(this)) revert NotEntryPointOrSelf();
  says: owner functions can be called only through the EntryPoint or by the account itself
  for:
  - action
  - what
- id: upgrade
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/DeleGatorCore.sol
  line: 526
  has: function _authorizeUpgrade(address _newImplementation) internal override onlyEntryPointOrSelf { }
  says: an upgrade needs the same signed path
  for:
  - what
- id: replace
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/MultiSigDeleGator.sol
  line: 137
  has: function replaceSigner(address _oldSigner, address _newSigner) external onlyEntryPointOrSelf {
  says: replaceSigner swaps a signer through the signed path
  for:
  - action
  - justification
- id: newcode
  source: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  file: src/MultiSigDeleGator.sol
  line: 138
  has: if (_newSigner == address(0) || _newSigner.code.length != 0) revert InvalidSignerAddress();
  says: the new signer must be an address without code
  for:
  - action
- id: signers
  call: '0xd08e8bb3d754641bbf6dd2e797b1b52703f00486'
  fn: getSigners()(address[])
  is:
  - '0x6cad02d9d75660fbf237394ec8463c616e7e26e7'
  says: the account has one stored signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: threshold
  call: '0xd08e8bb3d754641bbf6dd2e797b1b52703f00486'
  fn: getThreshold()(uint256)
  is: '1'
  says: one signature is enough
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sigcode
  code: '0x6cad02d9d75660fbf237394ec8463c616e7e26e7'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: rtoday
  replay: '0xf0695b89aa54e77ad0df5311c7bc36168856cdca7531fbd8bc8e06ee98a480de'
  run: today
  ok: true
  says: the redemption succeeds today
  for:
  - evidence-2
- id: r8151
  replay: '0xf0695b89aa54e77ad0df5311c7bc36168856cdca7531fbd8bc8e06ee98a480de'
  run: eip8151
  ok: true
  says: it succeeds under EIP-8151 alone
  for:
  - evidence-2
- id: rcode
  replay: '0xf0695b89aa54e77ad0df5311c7bc36168856cdca7531fbd8bc8e06ee98a480de'
  run: eip8151_signer_code
  ok: false
  says: it reverts when the signer has real code
  for:
  - evidence-2
  - what
- id: rdeleg
  replay: '0xf0695b89aa54e77ad0df5311c7bc36168856cdca7531fbd8bc8e06ee98a480de'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: validate-sel
  bytecode: '0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0xd08e8bb3d754641bbf6dd2e797b1b52703f00486'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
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
- who: r-d08e8bb3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigDeleGator 1.3.0 account, one ECDSA signer, threshold 1: if the signer moves to real code
    nothing can act for the account, an upgrade included; replaceSigner first. PQ-17 INFORMATIONAL, impact funds-locked
    (holds nothing at the block). Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified MultiSigDeleGator: one ECDSA signer, threshold 1, no 1271 for signers; every owner action and upgrade needs that signer; replaceSigner exists. Replays back the break with code and the 7702 case. PQ-17 INFORMATIONAL fits. Trace refused by the gateway; replays cover it."
  claims: "f1af26281dcc1b246c11a3ef1aa38e634920939905999152f3fc502725cc01f5"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "5ae68f44e8cc83cf0f21fda1088b272c57bedbab20a62a971bffbb3de9fd137a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.7 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This smart account acts only on user operations and delegations signed by its one ECDSA signer. If the signer's account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet runs first and vouches; a wallet that can't vouch locks the account.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x56a9edb16a0105eb5a4c54f4c062e2868844f3a7#code) recovers each signature with ECDSA and accepts it only from a stored signer; the account has one signer and a threshold of one.
- A [real redemption](https://etherscan.io/tx/0xf0695b89aa54e77ad0df5311c7bc36168856cdca7531fbd8bc8e06ee98a480de) of this account's delegation reverts when its signer has real code, and succeeds with a delegation.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to MultiSigDeleGator 1.3.0. validateUserOp (via _validateUserOpSignature, DeleGatorCore line 546) and isValidSignature (line 300, which the DelegationManager asks when a delegation from this account is redeemed) both call _isValidSignature (MultiSigDeleGator lines 328-359): it requires exactly threshold x 65 bytes, recovers each signature with OpenZeppelin ECDSA.recover (line 345) and fails unless the recovered address is a stored signer (line 347). At the block the stored set is one signer, 0x6cad02d9...26e7, an account without code, and the threshold is 1. replaceSigner, addSigner, updateMultiSigParameters and the UUPS upgrade (_authorizeUpgrade) are all onlyEntryPointOrSelf, so each needs a user operation or delegation signed by that same key. Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover then reverts, and no function can act for the account. The replay of a real redeemDelegations call that recovers this signer reverts with code at the signer and succeeds with an EIP-7702 delegation and under EIP-8151 alone.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature only recovers with ECDSA (lines 345-347), and the signer setters refuse a new signer that has code (line 138, line 163, line 295), an EIP-7702 delegated account included.
- Ruled out: a direct call by the signer: every state-changing function is onlyEntryPoint, onlyEntryPointOrSelf or onlyDelegationManager (DeleGatorCore lines 97-118), and each of those paths checks the signer's signature.
- Ruled out: a rated signature-rechecked issue for delegations this account signed: the account can disable any delegation with disableDelegation (DeleGatorCore line 364) without migrating, so a delegate's reliance is not one the signer cannot take back.
- Ruled out: a break under EIP-8151 with nobody migrating: the replay of the redemption succeeds under EIP-8151 alone, and ECDSA.recover forwards all gas to the precompile.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
