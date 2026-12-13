---
id: gateway-3c50ac41-rotate-signer-before-migrating
format: 2
title: Signer keys must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Replace a signer with removeSigner and addSigners before that signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 21
  has: contract Gateway is Ownable, ReentrancyGuard {
  says: the verified contract is Gateway
  for:
  - name
- id: ecrec
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 639
  has: address recovered = digest.recover(sigs[i].signature);
  says: each contribution is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 642
  has: if (recovered == signers[j] && !seen[j]) {
  says: the recovered address is matched against the stored signers, each counted once
  for:
  - evidence-1
  - justification
  - what
- id: thr
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 650
  has: return valid >= signatureThreshold;
  says: enough distinct signers must match the threshold
  for:
  - evidence-1
  - what
- id: thrval
  call: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two signatures are needed
  for:
  - what
- id: signers
  call: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  fn: getSigners()(address[])
  is:
  - '0xebf5e192f7e6019061fef12b60fd6aa4e5c3b91c'
  - '0x3b71a157e1c1d2c6674ae107744a05d891001bf2'
  - '0xd54adce4af565514c37d22905219ba78f7a80984'
  says: three signer keys are stored
  for:
  - what
- id: mintsig
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  lines:
  - 308
  - 313
  has: 'require(attestedMintEnabled, "Gateway: attested mint disabled");'
  says: mintNft requires the signers' contributions and the attested-mint flag
  for:
  - what
- id: mintcall
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  lines:
  - 316
  - 318
  has: request.ethereumUserAddress,
  says: the signed mint records collateral in the reserve for the user's address
  for:
  - what
  - whose
- id: coverage
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 227
  has: ILendingPoolCoverage(lendingPool).setCoveredDebt(customer, covered, gridDigest, vaultKey);
  says: a signed attestation sets a customer's covered debt in the lending pool
  for:
  - whose
- id: ozrevert
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 126
  has: _throwError(error, errorArg);
  says: ECDSA.recover reverts on any recovery error
  for:
  - what
- id: ozzero
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is an InvalidSignature error
  for:
  - what
- id: no1271
  bytecode: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271oz
  bytecode: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: remove
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 141
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add
  source: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  file: src/Gateway.sol
  line: 129
  has: function addSigners(address[] calldata newSigners) external onlyOwner {
  says: the owner can add signers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  fn: owner()(address)
  is: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: empty
  says: the owner is an ordinary account
  for:
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: 159
  says: the owner has sent 159 transactions
  for:
  - evidence-3
- id: removecall
  call: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  data: '0x0e316ab7000000000000000000000000d54adce4af565514c37d22905219ba78f7a80984'
  from: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: 0x
  says: the owner can remove a signer at the block
  for:
  - action
  - evidence-3
- id: notowner
  call: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  data: '0x0e316ab7000000000000000000000000d54adce4af565514c37d22905219ba78f7a80984'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused as not the owner
  for:
  - action
  - evidence-3
- id: tx
  tx: '0xd4b0176870eca6ed428a7b627dfc16ea2445b4437f1a5833cbf7c3f3632d4231'
  to: '0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52'
  ok: true
  says: a signed call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c50ac41, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gateway (verified source, redone after the first draft was judged from decompiled code): every
    signed path goes through _verifyContributions, which needs 2 of 3 stored ECDSA signers (no code), with OpenZeppelin
    recover, no ERC-1271 selector in either form and no fixed gas. The owner (no code, 159 transactions) can replace
    signers with removeSigner/addSigners. Signatures expire after 600 s, so nothing is checked later. Attested mint
    is open. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The first refuter''s
    ''code: bytecode'' objection was wrong (the source is verified); the redo''s refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gateway.sol:639-650 recovers with OZ ECDSA (reverts on zero) against stored signers, threshold 2; owner EOA can removeSigner/addSigners; attestedMintEnabled true; no 1271 selectors."
  claims: "fb833bb0e801fd0d8f4dca921ad899c6b84f82c006994620ffc2249f970114d8"
related: []
---

## What happens

This gateway mints users' collateral records and settles claims when two of its three stored signer keys sign, recovered with ECDSA. A signature from a signer whose account moves to real code makes the call revert; an EIP-7702 delegation keeps working. The owner can swap signer keys.

## Evidence

- [_verifyContributions](https://repo.sourcify.dev/1/0x3c50ac41bb8e8eacf4e7d0793713ecc7b6623e52) recovers each signature with ECDSA and counts matches with the stored signers against the threshold.
- A [signed call](https://etherscan.io/tx/0xd4b0176870eca6ed428a7b627dfc16ea2445b4437f1a5833cbf7c3f3632d4231) to this gateway succeeded.
- The [owner](https://etherscan.io/address/0xdf77830fc5c9cf6f7093b72e84f852a23533291b), an ordinary account, can remove and add signers.

## Reviewer notes

### Mechanism

Gateway.sol _verifyContributions (lines 625-651) skips contributions outside the signing window, hashes the domain, prefix and timestamp with the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA.recover (line 639), matches the result against the stored signers array (line 642) and returns true once signatureThreshold distinct signers match (lines 648, 650). It gates mintNft (309), attestCoverage (225), registerVaultScript (270), settleLiquidationCascade (540), claimCollateralForRefresh (556) and mintAndBurnNfts (586). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol 124-126, 190-192), so under EIP-8151 a contribution from a signer with real code reverts the whole call rather than being skipped; the remaining two signers still meet the threshold of 2 if that contribution is left out. addSigners (129), removeSigner (141) and setSignatureThreshold (154) are onlyOwner; the owner at the block is an EOA with 159 transactions. attestedMintEnabled is true at the block, so the signed mint is open. mintNft calls reserve.mintNft for request.ethereumUserAddress with the user's collateral amount (316-317); attestCoverage sets a customer's covered debt in the lending pool (227).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the shifted 0x0b135d3f appears in the code, and _verifyContributions only compares recovered addresses (lines 639-642).
- Ruled out: a fixed gas amount: OpenZeppelin's ECDSA calls ecrecover with all remaining gas, so the higher price breaks nothing by itself.
- Ruled out: an unused contract: the gateway was called 28 times in the 90 days to the block, and it is not a proxy; the three signers are presumed live.
- Ruled out: a key held by no one: the owner is an EOA that has sent 159 transactions, and eth_call of removeSigner from it succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
