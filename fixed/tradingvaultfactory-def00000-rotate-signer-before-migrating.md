---
id: tradingvaultfactory-def00000-rotate-signer-before-migrating
format: 2
title: Vault factory's deploy signer must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a verifier key moves to real code; the owner Safe can add a new verifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdef00000cc0a125ba7962e8113d3b69786851736'
  name: TradingVaultFactory
  code: verified
  code_url: https://etherscan.io/address/0x0000000049c4957e14395934c8952cb00575f9c2#code
  proxy_of: '0x0000000049c4957e14395934c8952cb00575f9c2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signature verifier with addSignatureVerifier before moving a verifier's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0000000049c4957e14395934c8952cb00575f9c2'
  file: contracts/core/libraries/SignatureVerifier.sol
  line: 34
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0000000049c4957e14395934c8952cb00575f9c2'
  file: contracts/core/libraries/SignatureVerifier.sol
  lines:
  - 14
  - 17
  has: if (!validSigners[signer]) {
  says: the recovered signer must be a marked verifier, else it reverts
  for:
  - evidence-1
- id: perm
  source: '0x0000000049c4957e14395934c8952cb00575f9c2'
  file: contracts/strategies/Trading/v2/TradingVaultFactory.sol
  lines:
  - 158
  - 162
  has: _verifyDeploymentParams(deployParams, authorizedSignature);
  says: the permissioned deploy checks the signature over the params
  for:
  - what
- id: add
  source: '0x0000000049c4957e14395934c8952cb00575f9c2'
  file: contracts/strategies/Trading/v2/TradingVaultFactory.sol
  lines:
  - 360
  - 366
  has: function addSignatureVerifier(address _signatureVerifier) public onlyOwner {
  says: the owner adds and removes verifiers
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdef00000cc0a125ba7962e8113d3b69786851736'
  fn: owner()(address)
  is: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
  says: the factory's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig with threshold 2
  for:
  - action
  - justification
- id: live
  call: '0xdef00000cc0a125ba7962e8113d3b69786851736'
  fn: isSignatureVerifier(address)(bool)
  args:
  - '0xaba36de8208002e05a757377a76d50093233eb51'
  is: 'true'
  says: a verifier key is marked at the block
  for:
  - what
- id: livecode
  code: '0xaba36de8208002e05a757377a76d50093233eb51'
  is: empty
  says: that verifier has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-def00000-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TradingVaultFactory proxy (implementation 0x49c4957e, verified): the signed vault creations recover
    the signer with ecrecover (SignatureVerifier.sol line 34) and revert unless it is a valid verifier (lines 14-17),
    no ERC-1271; verifier 0xaba36de8, a key account, is still active, and the owner, a 2-of-3 Safe, can add or remove
    verifiers. INFORMATIONAL PQ-17 (row added at LOW); a candidate while later verifiers are open. The refuter agrees.
    The card check rejected the notes'' line numbers (468, 448-451); they now cite lines 34 and 14-17.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok (an ecrecover-only verifier set, owner-settable by a 2-of-3 Safe, a live EOA verifier marked); INFORMATIONAL PQ-17 migration-notice with liveness and a rotate action follow the rules, and the open question correctly keeps it a candidate."
  claims: "e1f6e24a7d8d76d18a85d7619f8ab773eb7acef2f04038527726c57603273423"
related: []
---

## What happens

This vault factory deploys a vault with chosen parameters when a signature recovers to an address marked as a signature verifier. A verifier whose account moves to real code stops being recovered, so its signed deployments fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x0000000049c4957e14395934c8952cb00575f9c2#code) recovers the signer with ecrecover and reverts unless it is a marked verifier.
- [addSignatureVerifier](https://etherscan.io/address/0x0000000049c4957e14395934c8952cb00575f9c2#code) lets the owner mark a new verifier.

## Reviewer notes

### Mechanism

createVaultWithPermission and createBeaconVaultWithPermission (TradingVaultFactory.sol lines 158-162, 225-229) call _verify*DeploymentParams, which calls SignatureVerifier.verifySignature: ecrecover over the eth-signed hash of the params (SignatureVerifier.sol line 34) and a revert unless the signer is a valid verifier (SignatureVerifier.sol lines 14-17). The owner, a 2-of-3 Safe at the block, can add or remove verifiers (lines 360-366). Of the four verifiers set at initialization, 0xaba36de8 is still marked at the block and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifySignature only compares the ecrecover result (SignatureVerifier.sol lines 14-17).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a direct path doing the same: createVault and createBeaconVault need no signature but mix msg.sender into the salt (line 128, 212), so they deploy at other addresses than the signed path.
- Ruled out: the implementation itself: its row was removed; this proxy has its own owner and verifiers.

### Questions

- Were verifiers added after initialization? Only the initialization logs (blocks 19,833,177 to 19,835,176) were read; isSignatureVerifier shows 0xaba36de8 marked and the other three initial verifiers removed at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
