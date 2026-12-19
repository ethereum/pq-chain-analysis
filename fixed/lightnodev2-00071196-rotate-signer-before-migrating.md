---
id: lightnodev2-00071196-rotate-signer-before-migrating
format: 2
title: Light node stops verifying proofs if its signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; the admin, a live key, can replace them
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00071196a9129b7068404523e2047ef79f4ed0de'
  name: LightNodeV2
  code: verified
  code_url: https://etherscan.io/address/0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a#code
  proxy_of: '0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f4cba3d7f20bf5146e4e5f8929b676ca05a5545'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13317
impact: liveness
action: Replace any signer with updateMultisig before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a'
  file: Source.sol
  lines:
  - 2406
  - 2408
  has: .recover(signatures[i]);
  says: each signature over the receipt root, version, block number and chain id is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a'
  file: Source.sol
  lines:
  - 2410
  - 2412
  has: if (index >= 256) revert ECDSAMultisig_RecoveredSignerNotAuthorized();
  says: a recovered address that is not a stored signer makes the check revert
  for:
  - evidence-1
  - what
- id: verify
  source: '0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a'
  file: Source.sol
  line: 2641
  has: _verifySignatures(data.receiptRoot, data.blockNum, chainId, data.signatures);
  says: proof verification checks the signatures first
  for:
  - evidence-1
  - what
- id: info
  call: '0x00071196a9129b7068404523e2047ef79f4ed0de'
  fn: multisigInfo()(bytes32,uint256,address[])
  is:
  - '0x2a67b57d3ce4423ddaf860dad707e53c224850232c3693aa082fa28d8ce7aec5'
  - 2
  - - '0x72F08C970323D3126Bb33d202D9987E0a155b4b2'
    - '0x868576F89ABecc902F808F1EE0DE872e1Eb59435'
    - '0x04973720Dc478Ba7ed697442398f020B005935b8'
  says: the stored set holds three signers with a quorum of two
  for:
  - what
- id: setter
  source: '0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a'
  file: Source.sol
  lines:
  - 2570
  - 2581
  has: function updateMultisig(uint256 quorum, address[] calldata signers) external onlyOwner {
  says: updateMultisig removes every signer and adds the new set, for the admin only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x00071196a9129b7068404523e2047ef79f4ed0de'
  fn: getAdmin()(address)
  is: '0x7f4cba3d7f20bf5146e4e5f8929b676ca05a5545'
  says: the admin that can call updateMultisig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x7f4cba3d7f20bf5146e4e5f8929b676ca05a5545'
  is: empty
  says: the admin is an account without code
  for:
  - justification
  - what
- id: admin-nonce
  nonce: '0x7f4cba3d7f20bf5146e4e5f8929b676ca05a5545'
  min: 31
  says: the admin key has sent transactions
  for:
  - what
- id: admin-call
  call: '0x00071196a9129b7068404523e2047ef79f4ed0de'
  from: '0x7f4cba3d7f20bf5146e4e5f8929b676ca05a5545'
  data: '0xf9e69cb600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000072f08c970323d3126bb33d202d9987e0a155b4b2000000000000000000000000868576f89abecc902f808f1ee0de872e1eb5943500000000000000000000000004973720dc478ba7ed697442398f020b005935b8'
  is: 0x
  says: updateMultisig called by the admin succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-admin
  call: '0x00071196a9129b7068404523e2047ef79f4ed0de'
  from: '0x0000000000000000000000000000000000000001'
  data: '0xf9e69cb600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000072f08c970323d3126bb33d202d9987e0a155b4b2000000000000000000000000868576f89abecc902f808f1ee0de872e1eb5943500000000000000000000000004973720dc478ba7ed697442398f020b005935b8'
  reverts_with: 'lightnode :: only admin'
  says: updateMultisig from any other address reverts
  for:
  - what
- id: paused
  call: '0x00071196a9129b7068404523e2047ef79f4ed0de'
  fn: paused()(bool)
  is: false
  says: the light node is not paused
  for:
  - what
- id: s1
  code: '0x72f08c970323d3126bb33d202d9987e0a155b4b2'
  is: empty
  says: signer one has no code
  for:
  - what
- id: s2
  code: '0x868576f89abecc902f808f1ee0de872e1eb59435'
  is: empty
  says: signer two has no code
  for:
  - what
- id: s3
  code: '0x04973720dc478ba7ed697442398f020b005935b8'
  is: empty
  says: signer three has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00071196, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LightNodeV2 proxy (runs 0x6859b2ae). It accepts a proof only when 2 of its 3 stored signers sign
    with ECDSA, with no ERC-1271 path, and its admin 0x7f4c…5545 (no code, 31 transactions) can replace the whole
    signer set with updateMultisig; a call from the admin succeeds at the block and other callers revert ''only
    admin''. So it is rotate-signer-before-migrating (PQ-17), INFORMATIONAL, as the lead ruled on #661. None of
    the three signers has code. whose and project stay empty. The refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, match and verify show 2-of-3 ECDSA signers; setter, admin-eoa and admin-call show a live admin key can replace the set with updateMultisig"
  claims: "81f04accac7afbe6148edb94e00a5de511c4e596db1b7b63ce16b585edbb8c3b"
related: []
---

## What happens

This light node accepts a proof only when 2 of its 3 stored signers sign its receipt root with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its admin, an account without code, can replace the whole signer set.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a#code) recovers each signature with ECDSA and requires it to come from a stored signer.
- [updateMultisig](https://etherscan.io/address/0x6859b2ae7ce9fb0c4faa71798ac5498b41b42d7a#code) lets the admin replace the signers and the quorum.

## Reviewer notes

### Mechanism

verifyProofData and verifyProofDataWithCache decode the proof and call _verifySignatures (lines 2392-2421) with the receipt root, the set's version, the block number and the chain id. It requires at least quorum signatures, recovers each with OpenZeppelin ECDSA.recover (ecrecover precompile, line 2043), and reverts unless the recovered address is in the stored signer set, each signer counted once. At the block the set holds 3 signers with quorum 2, all accounts without code. updateMultisig (lines 2570-2587), guarded by onlyOwner (msg.sender == the EIP-1967 admin, line 2554), removes every signer and installs a new set and quorum. The admin is an account without code that has sent 31 transactions; a call of updateMultisig from it succeeds at the block, from another address it reverts. The proxy is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the implementation has no isValidSignature call; recovery is ECDSA only.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which calls ecrecover with all gas.
- Ruled out: signer-upgrade-only: the set is not replaceable only by an upgrade; updateMultisig replaces it, so the root issue is rotate-signer-before-migrating.
- Ruled out: a closed path: paused() is false at the block and the signer set and quorum are set.
- Ruled out: a signer already with real code: none of the three signers has code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
