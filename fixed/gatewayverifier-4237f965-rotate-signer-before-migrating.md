---
id: gatewayverifier-4237f965-rotate-signer-before-migrating
format: 2
title: Gateway signers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the gateway's owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4237f965b1646d28303f33925f14d8e84c27b46c'
  name: GatewayVerifier
  code: verified
  code_url: https://etherscan.io/address/0x4237f965b1646d28303f33925f14d8e84c27b46c#code
  copies: 2
  family: b4e8682cc0dad17b169ac8caf3b91aec
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace a signer with addSigners and removeSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: names-verifier
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  fn: signatureVerifier()(address)
  is: '0x4237f965b1646d28303f33925f14d8e84c27b46c'
  says: the gateway names this address as its signature verifier
  for:
  - what
- id: names-gateway
  call: '0x4237f965b1646d28303f33925f14d8e84c27b46c'
  fn: gateway()(address)
  is: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  says: this verifier reads its signers from that gateway
  for:
  - what
- id: signers
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  fn: getSigners()(address[])
  is:
  - '0xd472ab6eb662edb0a3b4919b1e788ad545df7193'
  - '0x7965a9606c2846fb0ba86a1c81682fedde05b378'
  - '0x565cae879741d508ef4cfa8d18c3497faf7f3d10'
  says: the gateway lists three signers
  for:
  - what
- id: threshold
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two of them must sign
  for:
  - what
- id: fresh
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  fn: THRESHOLD_SIGNING_SECONDS()(uint256)
  is: 600
  says: a signature counts for 600 seconds after its timestamp
  for:
  - what
- id: count
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: src/GatewayVerifier.sol
  lines:
  - 42
  - 56
  has: if (recovered == signers[j] && !seen[j]) {
  says: verify counts each fresh signature whose recovered address is a listed signer, once per signer, against
    the threshold
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: src/GatewayVerifier.sol
  lines:
  - 47
  - 48
  has: .toEthSignedMessageHash().recover(sigs[i].signature);
  says: each signature is recovered with ECDSA; there is no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: oz-revert
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 277
  has: revert ECDSAInvalidSignature();
  says: the ECDSA library reverts when the recovered address is zero
  for:
  - evidence-1
  - justification
  - what
- id: bc-revert
  bytecode: '0x4237f965b1646d28303f33925f14d8e84c27b46c'
  has: 63f645eedf
  says: the code at this address carries the ECDSAInvalidSignature revert
  for:
  - evidence-1
  - what
- id: bc-ecrecover
  bytecode: '0x4237f965b1646d28303f33925f14d8e84c27b46c'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: mint
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: src/Gateway.sol
  lines:
  - 387
  - 396
  has: _verifyContributions(prefix, request.signerSetSignatureContributions),
  says: the gateway mints a collateral NFT to a user only after the verifier accepts the signers' contributions
  for:
  - what
  - whose
- id: add
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: src/Gateway.sol
  lines:
  - 186
  - 196
  has: function addSigners(address[] calldata newSigners) external onlyOwner {
  says: the owner adds signers
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: src/Gateway.sol
  lines:
  - 198
  - 209
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner removes a signer from the list
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  fn: owner()(address)
  is: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  says: the gateway's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  min: 159
  says: the owner has sent transactions
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-2
- id: owner-can-remove
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  data: '0x0e316ab7000000000000000000000000d472ab6eb662edb0a3b4919b1e788ad545df7193'
  from: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: 0x
  says: removeSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-can-add
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  data: '0xe8906a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: 0x
  says: addSigners called by the owner succeeds at the block
  for:
  - action
  - evidence-2
- id: other-refused
  call: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  data: '0x0e316ab7000000000000000000000000d472ab6eb662edb0a3b4919b1e788ad545df7193'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: another caller is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: signer-1
  code: '0xd472ab6eb662edb0a3b4919b1e788ad545df7193'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: signer-2
  code: '0x7965a9606c2846fb0ba86a1c81682fedde05b378'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: signer-3
  code: '0x565cae879741d508ef4cfa8d18c3497faf7f3d10'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: cancel-set
  source: '0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac'
  file: src/Gateway.sol
  line: 581
  has: 'require(claimSignerSetHash[claimId] == signerSetHash(), "Gateway: claim signer set changed");'
  says: a claim recorded under an earlier signer set cannot be cancelled by signature
  for:
  - notes
- id: name-src
  source: '0x4237f965b1646d28303f33925f14d8e84c27b46c'
  file: src/GatewayVerifier.sol
  line: 15
  has: contract GatewayVerifier {
  says: the verified source names the contract GatewayVerifier
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4237f965, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Signature verifier for a gateway needing 2 of 3 signers; the gateway''s live owner can add and
    remove signers: INFORMATIONAL under PQ-17 (was LOW). Correction after verify_card: the header now reads this
    address''s verified source (code verified, name GatewayVerifier, with a source check); resubmitted and accepted.
    Refuter agreed.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (GatewayVerifier.sol:42-56) uses ECDSA.recover only, no ERC-1271; the live EOA owner of the gateway can run addSigners/removeSigner (Gateway.sol:186-209), and node calls pass"
  claims: "31cf5b7602f3f4ec9f3c593ea45fdf2ab8cf55bea32cf9ed3139d0feaa0f053a"
related: []
---

## What happens

This contract checks signatures for a gateway that needs 2 of its 3 signers, signing within 600 seconds, before it mints collateral NFTs. A signer whose account moves to real code stops counting, and its signature can make the whole check fail; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://repo.sourcify.dev/1/0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac) recovers each fresh signature with ECDSA, which reverts on an empty result, and matches it against the gateway's signers.
- The gateway's owner, an account in use, can [add and remove signers](https://repo.sourcify.dev/1/0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac); other callers are refused.

## Reviewer notes

### Mechanism

The gateway (0xc2fc24a8…) deploys this verifier in its constructor and calls verify from _verifyContributions for every signed action (mintNft, attestCoverage, settleLiquidationCascade, claimCollateralForRefresh, cancelUnissuedClaim, mintAndBurnNfts). verify (GatewayVerifier.sol lines 29-59) reads the gateway's signers, threshold, 600-second freshness window and domain; for each fresh contribution it recovers the signer with OpenZeppelin ECDSA.recover over an eth-signed hash of domain, prefix and timestamp, counts each distinct listed signer once, and returns true as soon as the count reaches the threshold. Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts with ECDSAInvalidSignature, and the whole call reverts if that contribution is reached before the threshold. The gateway's owner (an EOA at nonce 159) can call addSigners, removeSigner and setSignatureThreshold (Gateway.sol lines 186-216). Rotating changes signerSetHash, and cancelUnissuedClaim (line 581) refuses claims recorded under an earlier set, so claims open at rotation can no longer be cancelled by signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: verify has none (lines 29-59), and the OpenZeppelin recover it uses reverts on an empty result.
- Ruled out: signers already with code: all three listed signers have no code at the block.
- Ruled out: a dead owner: the owner is an EOA that has sent 159 transactions, and eth_call from it to removeSigner and addSigners succeeds while another caller gets OwnableUnauthorizedAccount.
- Ruled out: a rated finding for signatures another party holds: contributions expire after 600 seconds and are checked once when the action is sent, so nothing is rechecked later.
- Ruled out: the family's replay (tx 0xde2da8b5…) runs through another gateway, 0xcf7cea2b…, and its own verifier copy 0x471efe74…, not this address, so it is not cited; it reverts only with code at the signer, which fits this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
