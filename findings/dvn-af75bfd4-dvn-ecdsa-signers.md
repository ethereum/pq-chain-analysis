---
id: dvn-af75bfd4-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: DVN calls pass on secp256k1 quorum signatures; MEDIUM as operators can fix by deploying a post-quantum
  DVN.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures or proofs, and have OApps and LayerZero defaults point
  to it.
evidence_level: source
checks:
- id: c1
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each quorum signature is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/MultiSig.sol
  line: 93
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A failed recovery rejects the signatures.
  for:
  - evidence-1
  - what
- id: c3
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the secp256k1 ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer changes are onlySelf and set signer addresses.
  for:
  - action
  - evidence-3
  - justification
- id: c5
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 205
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: execute makes any call the quorum signed, which can move assets the DVN holds
  for:
  - notes
- id: c6
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: An ADMIN_ROLE holder can send any token or ETH held by the DVN to any address
  for:
  - notes
- id: q1
  call: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  fn: quorum()(uint64)
  is: 1
  says: The signature quorum is 1 at the block
  for:
  - notes
- id: q2
  call: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  fn: signerSize()(uint64)
  is: 1
  says: The signer set has 1 signer at the block
  for:
  - notes
- id: p1
  call: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  fn: paused()(bool)
  is: false
  says: The contract is not paused at the block
  for:
  - notes
- id: s1
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: quorumChangeAdmin has no role or pause modifier
  for:
  - notes
- id: s2
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 154
  has: _grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));
  says: a valid quorum grants ADMIN_ROLE to any address
  for:
  - notes
- id: s3
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute is ADMIN_ROLE only and checks no pause flag
  for:
  - notes
- id: s4
  source: '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  file: contracts/uln/dvn/DVN.sol
  line: 60
  has: ) Worker(_messageLibs, _priceFeed, 12000, address(0x0), _admins) MultiSig(_signers, _quorum) {
  says: the constructor passes a zero role admin, so no DEFAULT_ADMIN_ROLE holder
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures uses ecrecover (MultiSig.sol:91, ECDSA.sol:139); quorum 1, unpaused; quorumChangeAdmin ungated (DVN.sol:132,154); live state stated, tokens unread said"
  claims: "7fffde6182bfffd562ddc00ec8d8c9dbcf22547c2db7d0172d4d7981e1b367c2"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "42fcebb9ce83674bf060e1e17d574d1f344969ab6d9f765042d6c2a3ca1e9f5f"
related: []
---

## What happens

This DVN executes calls, such as verifying cross-chain messages, only when a quorum of signatures recovers by ECDSA to its signer set. A quantum attacker who recovers enough signer keys can forge a quorum and verify fabricated messages for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code) recovers each 65-byte signature with ECDSA.tryRecover.
- [tryRecover](https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code) calls the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0xaf75bfd402f3d4ee84978179a6c87d16c4bd1724#code) is onlySelf and adds signer addresses, which are ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 81-99) requires signatures.length == quorum*65, computes the EIP-191 digest, and for each 65-byte slice calls ECDSA.tryRecover (line 91), which uses ecrecover (ECDSA.sol line 139). Signers must be ascending and in the signers mapping (lines 94-95). DVN.execute (line 171) needs ADMIN_ROLE plus a valid quorum, in practice to call ReceiveUln302.verify; once all of an OApp's required DVNs have verified, the payload can be committed and executed. quorumChangeAdmin (line 132) has no role or pause guard and grants ADMIN_ROLE on quorum signatures alone (line 154), so forged signer keys give admin and then arbitrary calls. setSigner (line 99) is onlySelf and rotates only to other ECDSA addresses.

State at the block: the signed path is live. quorum is 1 and signerSize is 1 (calls q1, q2), so one ECDSA key is the whole committee; the contract is not paused (call p1), and neither quorumChangeAdmin nor execute checks the pause flag. The constructor passed a zero role admin (line 60), so there is no DEFAULT_ADMIN_ROLE holder; ADMIN_ROLE holders were not read (the role is not enumerable), but they do not close the path, since quorumChangeAdmin needs none. Whether any OApp requires this DVN was not read. There were no transactions to it in the 90 days to the block, so the path is unused but open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Holdings: ETH balance was 0 at the block. Other tokens were not read, so the $0 value counts ETH and priced tokens only.
- Exits: execute (DVN.sol line 171, ADMIN_ROLE plus a signed quorum, lines 188 and 205) calls any target; withdrawToken (Worker.sol line 127, ADMIN_ROLE alone) sends any token or ETH to any address; withdrawFee and withdrawFeeFromUlnV2 move only fees accrued at message libraries.
- Ruled out: no pause or lock closes the signed path at the block (calls p1, q1, q2). No fund exit other than the ones listed was found in the source.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
