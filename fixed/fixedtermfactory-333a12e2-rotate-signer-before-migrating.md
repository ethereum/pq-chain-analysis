---
id: fixedtermfactory-333a12e2-rotate-signer-before-migrating
format: 2
title: Loan factory's signer must be replaced before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner multisig can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  name: FixedTermFactory
  code: verified
  code_url: https://etherscan.io/address/0x333a12e2b519da16ebe75012d54574c16ef4463f#code
  copies: 1
  admin: '0x4b07aaa370189e5603df56c84f59c5a59181bfb1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before its account moves to real code, unless the new code accepts this
  65-byte signature.
evidence_level: source
checks:
- id: gate
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/factory/FixedTermFactory.sol
  line: 26
  has: onlyVerified
  says: createFixedTermLoan is guarded by onlyVerified
  for:
  - what
- id: modifier
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/factory/StrategyFactoryBase.sol
  lines:
  - 38
  - 43
  has: if (signer != address(0)) {
  says: onlyVerified checks a signature only when a signer is set
  for:
  - evidence-2
  - what
- id: verify
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/access/Authorizable.sol
  line: 84
  has: SignatureChecker.isValidSignatureNow(signer_, digest, signature)
  says: the transaction authorization is checked against the stored signer with SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: checker
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/openzeppelin-contracts-5.0.2/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 22
  - 27
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: ECDSA is tried first, then ERC-1271 with the same signature bytes
  for:
  - action
  - justification
  - what
- id: siglen
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/access/Authorizable.sol
  line: 27
  has: uint256 private constant _SIGNATURE_LENGTH = 65;
  says: the signature length is fixed at 65 bytes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig65
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/access/Authorizable.sol
  line: 66
  has: bytes calldata signature = msgData[msgData.length - _SIGNATURE_LENGTH:];
  says: the signature passed to the checker is the last 65 bytes of the calldata
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-unset
  call: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no off-chain signer is set at the block
  for:
  - evidence-2
  - what
- id: setter
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/factory/StrategyFactoryBase.sol
  lines:
  - 72
  - 74
  has: function setSigner(address signer_) public override onlyOwner {
  says: the owner can set or replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-zero
  source: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  file: dependencies/credit-vaults-v1-1-0-1.1.0/src/access/Authorizable.sol
  line: 41
  has: if (signer_ == address(0)) revert ZeroAddress();
  says: setSigner refuses the zero address
  for:
  - evidence-2
- id: owner
  call: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  fn: owner()(address)
  is: '0x4B07AaA370189E5603DF56C84f59c5A59181BFB1'
  says: the factory's owner at the block
  for:
  - justification
  - what
- id: threshold
  call: '0x4b07aaa370189e5603df56c84f59c5a59181bfb1'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig that needs two signatures
  for:
  - justification
  - what
- id: owner-nonce
  call: '0x4b07aaa370189e5603df56c84f59c5a59181bfb1'
  fn: nonce()(uint256)
  is: '55'
  says: the owner multisig has executed 55 transactions, so it is in use
  for:
  - notes
- id: not-paused
  call: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  fn: paused()(bool)
  is: 'false'
  says: loan creation is not paused at the block
  for:
  - notes
- id: strategies
  call: '0x333a12e2b519da16ebe75012d54574c16ef4463f'
  fn: getStrategiesCount()(uint256)
  is: '1'
  says: the factory has created one loan strategy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-333a12e2-3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FixedTermFactory (Accountable credit vaults) authorizes loan creation with a signature from a
    stored signer through OpenZeppelin SignatureChecker, but always cuts the signature to 65 bytes before the ERC-1271
    call (Authorizable.sol lines 27, 66, 84), so a signer whose new code needs a longer signature loses the path:
    PQ-17 migration notice, INFORMATIONAL, re-rated from LOW. At the block the signer is unset and the check is
    skipped; the owner, a live 2-of-3 Safe, can set one with setSigner. Correction: the first author proposed a
    removal on the ERC-1271 fallback; one refuter agreed, the second showed the 65-byte cut; I sent it back with
    feedback (my note wrongly said signed calls revert while unset; the new author corrected that from StrategyFactoryBase.sol
    lines 38-43). A fresh refuter agreed with the card, with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: 65-byte cut before ECDSA then ERC-1271, signer unset so check skipped (dormant), live 2-of-3 owner can set it. Migration notice per the #1030 ruling; INFORMATIONAL fits."
  claims: "af6c1521cc366a8aa8b39a663bf8ee5aeaf2cc5d06948d3b5bf87be622d60174"
related: []
---

## What happens

This factory creates a loan only with a 65-byte signature of its stored signer, checked with ECDSA, then with ERC-1271 on the same 65 bytes. No signer is set today, so no signature is asked; the owner multisig can set one. A signer whose account then takes real code stops authorizing.

## Evidence

- [_verify](https://etherscan.io/address/0x333a12e2b519da16ebe75012d54574c16ef4463f#code) takes the last 65 bytes of the call as the signature and checks them against the stored signer.
- [onlyVerified](https://etherscan.io/address/0x333a12e2b519da16ebe75012d54574c16ef4463f#code) skips the check while no signer is set; the owner's setSigner sets one and refuses the zero address.

## Reviewer notes

### Mechanism

createFixedTermLoan (FixedTermFactory.sol line 26) carries onlyVerified (StrategyFactoryBase.sol lines 38-43): when signer is non-zero it calls _verify(msg.sender, msg.data). _verify (Authorizable.sol lines 54-87) cuts the last 65 bytes of the calldata as the signature (lines 27, 66), builds an EIP-712 digest with a per-account nonce and expiry block, and calls OpenZeppelin 5.0.2 SignatureChecker.isValidSignatureNow (line 84), which accepts an ECDSA recovery equal to the signer or else an ERC-1271 isValidSignature call carrying the same 65 bytes (SignatureChecker.sol lines 22-47). Under EIP-8151 a signer whose account takes real code no longer recovers, and its ERC-1271 answer only ever sees a 65-byte signature, so a post-quantum signer cannot authorize. At block 26,438,999 signer() is zero, so onlyVerified skips the check entirely (it does not revert with InvalidSigner, since the modifier tests the signer before calling _verify). The owner, a Safe 1.4.1 with threshold 2 of 3 owners and nonce 55, can set a signer with setSigner (StrategyFactoryBase.sol lines 72-74, onlyOwner); Authorizable.setSigner refuses the zero address (line 41), so once set the signer can only be replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that saves a migrated signer: SignatureChecker does ask ERC-1271, but only with the fixed 65 bytes cut from the calldata (Authorizable.sol lines 27, 66), so a signer whose new code needs a longer signature cannot authorize.
- Ruled out: a closed path: the signer is unset at the block, but the owner Safe (threshold 2) can set one with setSigner, which reopens the signed check.
- Ruled out: an unused address: the factory is not a proxy, is not paused, and getStrategiesCount() is 1 at the block.
- Ruled out: _verifyMany: the factory never calls it; only _verify is used, from onlyVerified.
- Ruled out: a rated issue that breaks with nobody migrating: the dossier holds no replays or recoveries for this address, and the recovery goes through OpenZeppelin's ECDSA with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
