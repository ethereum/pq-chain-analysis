---
id: p2pmorphoproxyfactory-2ee97219-rotate-signer-before-migrating
format: 2
title: P2P Morpho factory stops deposits if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code without ERC-1271; the active operator can name a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  name: P2pMorphoProxyFactory
  project: p2p-validator
  code: verified
  code_url: https://etherscan.io/address/0x2ee972199319d11a5765ba5aeef6ce7db369708a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferP2pSigner, or give its new code ERC-1271, before that key's account takes
  real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxyFactory/P2pYieldProxyFactory.sol
  lines:
  - 75
  - 81
  has: s_p2pSigner.isValidSignatureNow(
  says: the deposit modifier requires the stored P2P signer's signature over the caller, its fee share and a deadline
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxyFactory/P2pYieldProxyFactory.sol
  lines:
  - 97
  - 111
  has: p2pSignerSignatureShouldBeValid(_clientBasisPoints, _p2pSignerSigDeadline, _p2pSignerSignature)
  says: deposit runs the signature check before it creates or reuses the client's proxy and deposits through it
  for:
  - evidence-1
  - what
- id: revert
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxyFactory/P2pYieldProxyFactory.sol
  line: 80
  has: P2pYieldProxyFactory__InvalidP2pSignerSignature()
  says: a failed check reverts with InvalidP2pSignerSignature
  for:
  - what
- id: scver
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/SignatureChecker.sol)
  says: the library is OpenZeppelin SignatureChecker 4.9.0
  for:
  - evidence-1
  - what
- id: scfirst
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 25
  - 27
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: ECDSA is tried first; ERC-1271 is asked only when the recovery does not return the signer
  for:
  - evidence-1
  - justification
  - what
- id: sc1271
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  line: 43
  has: signer.staticcall(abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature));
  says: the fallback asks the signer's isValidSignature with the full signature
  for:
  - action
  - justification
  - what
- id: ecdsazero
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature, so only the ERC-1271 fallback is left
  for:
  - what
- id: ecr
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 140
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no gas amount
  for:
  - notes
- id: rotate
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxyFactory/P2pYieldProxyFactory.sol
  lines:
  - 92
  - 94
  has: function transferP2pSigner(address _newP2pSigner) external override onlyP2pOperator {
  says: the P2P operator replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: rotate-set
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxyFactory/P2pYieldProxyFactory.sol
  lines:
  - 121
  - 125
  has: s_p2pSigner = _newP2pSigner;
  says: the new signer, if non-zero, is stored
  for:
  - action
- id: onlyop
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/access/P2pOperator.sol
  lines:
  - 63
  - 67
  has: if (s_p2pOperator != msg.sender) {
  says: operator-only functions accept only the stored operator
  for:
  - justification
- id: signer
  call: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  fn: getP2pSigner()(address)
  is: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  says: the stored P2P signer
  for:
  - action
  - what
- id: operator
  call: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  fn: getP2pOperator()(address)
  is: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  says: the operator is the same account as the signer
  for:
  - action
  - justification
  - what
- id: pending
  call: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  fn: getPendingP2pOperator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operator transfer is pending
  for:
  - notes
- id: opcode
  code: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  is: empty
  says: the signer and operator account has no code
  for:
  - justification
  - what
- id: opnonce
  nonce: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  is: 4703
  says: the operator has sent 4,703 transactions by block 26,438,999
  for:
  - justification
  - what
- id: opnonce-deploy
  nonce: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  is: 4568
  at: 23668513
  says: the operator had sent 4,568 at the deployment block, so 135 since
  for:
  - justification
- id: push
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxyFactory/P2pYieldProxyFactory.sol
  lines:
  - 135
  - 141
  has: s_allProxies.push(address(p2pYieldProxy));
  says: every client proxy the factory creates is added to the list
  for:
  - evidence-2
  - what
- id: proxies
  call: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  fn: getAllProxies()(address[])
  is: []
  says: the factory has created no client proxy
  for:
  - evidence-2
  - what
- id: fnonce
  nonce: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  is: 2
  says: the factory has created one contract since its own creation (its reference proxy), so no clone
  for:
  - evidence-2
  - what
- id: before
  code: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  is: empty
  at: 23668512
  says: no code at block 23,668,512
  for:
  - what
- id: deployed
  code: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  is: contract
  at: 23668513
  says: the factory exists from block 23,668,513
  for:
  - what
- id: distributors
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/adapters/morpho/p2pMorphoProxyFactory/P2pMorphoProxyFactory.sol
  lines:
  - 31
  - 52
  has: require(s_trustedDistributors[_distributor], P2pMorphoProxyFactory__DistributorNotTrusted(_distributor));
  says: the trusted distributors are an allow-list of addresses, checked with no signature
  for:
  - notes
- id: onlyfactory
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/p2pYieldProxy/P2pYieldProxy.sol
  line: 129
  has: ) internal onlyFactory {
  says: a client proxy takes deposits only from the factory
  for:
  - notes
- id: withdraw
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/adapters/morpho/p2pMorphoProxy/P2pMorphoProxy.sol
  line: 54
  has: function withdraw(address _vault, uint256 _shares) external override onlyClient {
  says: withdrawals from a client proxy take the client's call, no signature
  for:
  - notes
- id: later1
  call: '0xd09929754b15ec49f0f3e2997df64dbeb4f010a6'
  fn: isTrustedDistributor(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the operator's later factory at nonce 4,587 is not a Morpho factory
  for:
  - notes
- id: later2
  call: '0x3e9f065cdf0a0c597c5bb5719feab059c23f359d'
  fn: isTrustedDistributor(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the operator's later factory at nonce 4,604 is not a Morpho factory
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  is: 0
  says: the factory holds no ETH
  for:
  - notes
- id: team
  source: '0x2ee972199319d11a5765ba5aeef6ce7db369708a'
  file: src/adapters/morpho/p2pMorphoProxyFactory/P2pMorphoProxyFactory.sol
  line: 1
  has: 'SPDX-FileCopyrightText: 2025 P2P Validator <info@p2p.org>'
  says: the verified source names P2P Validator (p2p.org) as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2ee97219, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: P2P Morpho proxy factory: deposit needs a signature from the stored P2P signer, checked with
    OZ SignatureChecker 4.9.0 (ECDSA first, then ERC-1271), so a signer that takes real code without ERC-1271 stops
    every deposit. The operator (the same live EOA as the signer, 135 txs since deployment) can transferP2pSigner.
    Live but never used: getAllProxies empty, factory nonce 2. LOW -> INFORMATIONAL PQ-17, liveness (worded ''without
    ERC-1271'', as earlier cards of this issue). The refuter agreed. No corrections. The old note about trusted-distributor
    functions was wrong.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live signature-gated deposits and signer rotation; pinned reads confirm an active code-free signer and no client proxies, with no duplicate finding."
  claims: "1f8ce80e0a603ae47a35930ab192e616218006b883d8537d63cd338a44c50e53"
related: []
---

## What happens

This P2P factory opens a client's Morpho deposit only with its stored signer's signature, ECDSA first. If the signer's account takes real code without ERC-1271, deposits revert; an EIP-7702 delegation keeps working. It is live, but nobody has deposited since deployment at block 23,668,513.

## Evidence

- [deposit](https://etherscan.io/address/0x2ee972199319d11a5765ba5aeef6ce7db369708a#code) checks the stored signer via OpenZeppelin 4.9 SignatureChecker, ECDSA first; transferP2pSigner, operator only, replaces it.
- [getAllProxies](https://etherscan.io/address/0x2ee972199319d11a5765ba5aeef6ce7db369708a#code) is empty: the factory has created no client proxy.

## Reviewer notes

### Mechanism

deposit (lines 97-119) runs p2pSignerSignatureShouldBeValid (lines 70-83): OpenZeppelin SignatureChecker 4.9.0 checks the stored s_p2pSigner's signature over the eth-signed hash of the caller, its basis points, a deadline, this address and the chain id. The library tries ECDSA first and asks the signer's ERC-1271 isValidSignature, with the full signature, only when the recovery does not return the signer (lines 25-27, 43). Under EIP-8151 a signer with real code makes ecrecover return zero, tryRecover reports InvalidSignature (ECDSA lines 140-142), and the deposit then passes only if the signer's code answers ERC-1271; otherwise it reverts with P2pYieldProxyFactory__InvalidP2pSignerSignature. An EIP-7702 delegation still recovers. After the check, deposit clones the client's proxy if needed, adds it to s_allProxies and pulls the client's tokens into a Morpho vault through it; the proxy accepts deposits only from the factory (line 129). transferP2pSigner (lines 92-94, operator only) stores any non-zero new signer. At block 26,438,999 the signer and the operator are both 0x588e...033a, an account with no code that has sent 135 transactions since the deployment block, no operator transfer is pending, getAllProxies is empty and the factory's nonce is 2 (its reference proxy only), so no client has ever deposited since deployment at block 23,668,513.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old placement's trusted distributors: setTrustedDistributor and removeTrustedDistributor keep an allow-list of addresses that checkMorphoUrdClaim reads with no signature (lines 31-52).
- Ruled out: a library that asks a signer with code through ERC-1271 first: this is SignatureChecker 4.9.0, which tries ECDSA first (lines 25-27).
- Ruled out: a deposit without the signature: a client proxy takes deposits only from the factory (line 129), and withdrawals are the client's own call (line 54).
- Ruled out: a signature another party holds and relies on later: the signature is checked in the same deposit call that uses it.
- Ruled out: an unset key or a key that already has code: the signer 0x588e...033a has no code.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (ECDSA line 140).
- Ruled out: a later Morpho factory from the operator: its later factories 0xd099...10a6 and 0x3e9f...359d revert on isTrustedDistributor, so they are another adapter, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
