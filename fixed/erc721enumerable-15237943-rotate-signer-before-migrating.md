---
id: erc721enumerable-15237943-rotate-signer-before-migrating
format: 2
title: Adot NFT collection stalls if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier key moves to real code; the registry's multisig key can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15237943d4193ecd7a3ef8be926295da0eb08a0c'
  name: ERC721Enumerable
  project: adot
  code: verified
  code_url: https://etherscan.io/address/0x4bba2493ab25de56bb9f2395dd4fee31e4f294de#code
  proxy_of: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  copies: 9
  family: d02be39ec83d297666a3fc5d4467284f
  upgradeable: 'yes'
  admin: '0x40c11776c9a0590557687d59b210caa3aaafd142'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier with setVerifier in the registry before the verifier's account moves to real code.
evidence_level: source
checks:
- id: sigver
  source: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  file: contracts/collection/implementations/ERC721Enumerable.sol
  lines:
  - 408
  - 411
  has: address signer = _messageHashed.toEthSignedMessageHash().recover(_signature); require(signer == IAdotRegistry(registry).getVerifier(),
    "Invalid signature");
  says: the signature is recovered with ECDSA and must come from the registry's verifier
  for:
  - evidence-1
  - justification
  - what
- id: lazymint
  source: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  file: contracts/collection/implementations/ERC721Enumerable.sol
  lines:
  - 323
  - 325
  has: function lazyMint(string memory _payload, bytes memory _signature) external onlyOwner { bytes32 hashedMessage
    = keccak256(abi.encode(block.chainid, address(this), _payload)); _signatureVerification(hashedMessage, _signature);
  says: the owner's lazyMint of token metadata needs the verifier's signature
  for:
  - what
- id: phasecfg
  source: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  file: contracts/collection/implementations/ERC721Enumerable.sol
  lines:
  - 383
  - 386
  has: _signatureVerification(hashedMessage, _signature);
  says: setting or updating a sale phase needs the verifier's signature
  for:
  - what
- id: whitelist
  source: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  file: contracts/collection/implementations/ERC721Enumerable.sol
  lines:
  - 209
  - 213
  has: _signatureVerification(message, _signature);
  says: a whitelist mint needs the verifier's signature
  for:
  - what
- id: public
  source: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  file: contracts/collection/implementations/ERC721Enumerable.sol
  lines:
  - 219
  - 223
  has: function _publicMint(address _operator, address _user, uint256 _phaseId, uint256 _amount, bytes memory) internal
    { _verifyCondition(_operator, _amount, _phaseId); _mintTo(_user, _amount); }
  says: a public mint checks no signature
  for:
  - what
- id: registry
  call: '0x15237943d4193ecd7a3ef8be926295da0eb08a0c'
  fn: registry()(address)
  is: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  says: the collection reads its verifier from this registry
  for:
  - evidence-1
  - what
- id: verifier
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  fn: getVerifier()(address)
  is: '0xca0960220b6d433a56d6bd0fef9447f6a92321aa'
  says: the verifier key at the block
  for:
  - evidence-1
  - what
- id: verifier-code
  code: '0xca0960220b6d433a56d6bd0fef9447f6a92321aa'
  is: empty
  says: the verifier account has no code at the block
  for:
  - justification
- id: impl
  storage: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007f0497e88cfc5b43dc61f67ddfc6ee6bbc0bdfc2'
  says: the registry runs the code at 0x7f04...dfc2
  for:
  - evidence-2
- id: setter-guard
  bytecode: '0x7f0497e88cfc5b43dc61f67ddfc6ee6bbc0bdfc2'
  has: 5b6065546001600160a01b03163314610751
  says: setVerifier first requires the caller to be the address in slot 0x65
  for:
  - action
  - evidence-2
  - justification
- id: setter-write
  bytecode: '0x7f0497e88cfc5b43dc61f67ddfc6ee6bbc0bdfc2'
  has: 5b606780546001600160a01b031916
  says: setVerifier then overwrites slot 0x67, which getVerifier returns
  for:
  - action
  - evidence-2
  - justification
- id: multisig
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  fn: getMultisig()(address)
  is: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  says: the registry's multisig key at the block
  for:
  - evidence-2
  - justification
- id: multisig-live
  nonce: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: 21
  says: the multisig key has sent transactions, so it is live
  for:
  - justification
- id: set-ok
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  data: '0x5437988d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: 0x
  says: a setVerifier call from the multisig key succeeds
  for:
  - action
  - evidence-2
  - justification
- id: set-refused
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  data: '0x5437988d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x40c11776c9a0590557687d59b210caa3aaafd142'
  reverts_with: Multisig required
  says: the collection owner cannot call setVerifier
  for:
  - evidence-2
- id: phase0
  call: '0x15237943d4193ecd7a3ef8be926295da0eb08a0c'
  data: '0xa106b8120000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000006a01a8a0000000000000000000000000000000000000000000000000000000012619641b00000000000000000000000000000000000000000000000000000001d0ea8e0000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000173eac1570d98c8a844ade45ca6e9f561d87f9b9202c2af0878d880258af64108000000000000000000000000000000000000000000000000000000000000001553616c6520776974682061646f74206d6169736f6e0000000000000000000000'
  says: phase 0 is not removed and has claimType 1 (public), priced in USDT, open until 2126
  for:
  - what
- id: phase1
  call: '0x15237943d4193ecd7a3ef8be926295da0eb08a0c'
  data: '0xa106b8120000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000032'
  says: there is no second phase
  for:
  - what
- id: team
  source: '0x4bba2493ab25de56bb9f2395dd4fee31e4f294de'
  file: contracts/collection/implementations/ERC721Enumerable.sol
  line: 102
  has: __EIP712_init("Adot", "1");
  says: the verified source names Adot as the signing domain of this collection
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15237943, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Adot ERC721 collection: the owner''s metadata, phase setup and whitelist mints need the registry''s
    verifier signature (ECDSA); the registry multisig key replaces the verifier with setVerifier. PQ-17, INFORMATIONAL
    (re-rated from LOW). Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _signatureVerification (lines 408-411) requires ecrecover == registry getVerifier() for lazyMint, phase config and whitelist mints; registry setVerifier is guarded by its live multisig (slot 0x65)"
  claims: "5693663733a451a180598725aa9175566206a99a491f2cec7a72c684ebb0e341"
related: []
---

## What happens

This Adot NFT collection accepts the owner's token metadata, sale phases and whitelist mints only with an ECDSA signature of the verifier key in Adot's registry. If that key moves to real code, those steps fail. Its one sale phase is public and needs no signature.

## Evidence

- [_signatureVerification](https://etherscan.io/address/0x4bba2493ab25de56bb9f2395dd4fee31e4f294de#code) recovers the signer with ECDSA and requires the registry's verifier key.
- The [registry](https://etherscan.io/address/0xc1271154d0939bc18fa783186f7b6604c630a610#code) lets only its multisig key install a new verifier with setVerifier.

## Reviewer notes

### Mechanism

lazyMint and updateLazyMint (lines 323-340), setPhaseCondition and updatePhaseCondition through _modifyPhaseCondition (lines 383-390), and whitelist claims through _whitelistMint (lines 209-216) all call _signatureVerification (lines 408-411), which recovers an eth-signed message with ECDSA and requires the result to equal IAdotRegistry(registry).getVerifier(). registry is 0xc127...a610, an EIP-1967 proxy to unverified code 0x7f04...dfc2. In that bytecode getVerifier (selector 0x46657fe9) returns slot 0x67, which holds 0xca09...21aa, an account with no code and no sent transactions. setVerifier (selector 0x5437988d) requires CALLER to equal slot 0x65 (getMultisig, 0xce68...77a5, an account without code that has sent 21 transactions) and then writes slot 0x67. A simulated setVerifier from the multisig succeeds; from the collection owner it reverts with 'Multisig required'. At the block the collection has one phase, public (claimType 1), priced in USDT, open until 2126; totalSupply is 0. Public claims do not touch the verifier. An EIP-7702 delegation at the verifier still recovers under the change.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a verifier with code: _signatureVerification compares the recovered address directly (line 410).
- Ruled out: a fixed gas amount for the recovery: the library's ecrecover forwards all gas; the scan found no constant.
- Ruled out: delegacyClaim (lines 178-185) checks the claimer's own EIP-712 signature; the claimer can call claim directly instead, which is a separate signed-shortcut notice, not this card.
- Ruled out: the registry is unverified; the setter's behaviour is read from its bytecode and a simulated call, not from source.
- Ruled out: eight other addresses run the same implementation; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
