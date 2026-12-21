---
id: erc1155normal-3249dfc8-rotate-signer-before-migrating
format: 2
title: Adot collection verifier must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the verifier moves to real code; the registry's multisig can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  name: ERC1155Normal
  code: verified
  code_url: https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code
  proxy_of: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  copies: 34
  family: d89bbb67520d156281338eccb4d077b9
  upgradeable: 'yes'
  admin: '0x1944c091f3889eac7e0d9a36fd57d5f893ef777c'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the registry's multisig replace the verifier with setVerifier before the verifier's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 410
  has: address signer = _messageHashed.toEthSignedMessageHash().recover(_signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 411
  has: require(signer == IAdotRegistry(registry).getVerifier(), "Invalid signature");
  says: the recovered signer must equal the registry's verifier
  for:
  - evidence-1
  - what
- id: lazy
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  lines:
  - 325
  - 327
  has: _signatureVerification(hashedMessage, _signature);
  says: lazyMint verifies the verifier's signature before it stores the payload
  for:
  - what
- id: whitelist
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 217
  has: _signatureVerification(message, _signature);
  says: a whitelist claim needs the verifier's signature
  for:
  - what
- id: ecdsa-revert
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is an invalid signature, which recover turns into a revert
  for:
  - what
- id: reg-verifier
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  fn: getVerifier()(address)
  args: []
  is: '0xca0960220b6d433a56d6bd0fef9447f6a92321aa'
  says: the registry's verifier is this address
  for:
  - what
- id: verifier-plain
  code: '0xca0960220b6d433a56d6bd0fef9447f6a92321aa'
  is: empty
  says: the verifier is a plain account with no code
  for:
  - notes
- id: setverifier
  source: '0x7f0497e88cfc5b43dc61f67ddfc6ee6bbc0bdfc2'
  file: contracts/collection/AdotRegistry.sol
  line: 79
  has: function setVerifier(address _verifier) public onlyMultisig {
  says: only the multisig can replace the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reg-multisig
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  fn: getMultisig()(address)
  args: []
  is: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  says: the registry's multisig is this address
  for:
  - action
  - justification
  - what
- id: multisig-plain
  code: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: empty
  says: the registry's multisig account has no code, so it can call setVerifier
  for:
  - action
  - justification
  - what
- id: multisig-active
  nonce: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  min: 1
  says: the multisig account has sent transactions
  for:
  - notes
- id: ts0-early
  call: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  fn: totalSupply(uint256)(uint256)
  args:
  - '0'
  is: '4'
  at: 26200000
  says: supply of token 0 at block 26,200,000
  for:
  - what
- id: ts0-now
  call: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  fn: totalSupply(uint256)(uint256)
  args:
  - '0'
  is: '4'
  says: supply of token 0 is unchanged at the pinned block
  for:
  - what
- id: owner-nonce-early
  nonce: '0x1944c091f3889eac7e0d9a36fd57d5f893ef777c'
  is: 100
  at: 26200000
  says: the owner's transaction count at block 26,200,000
  for:
  - what
- id: owner-nonce-now
  nonce: '0x1944c091f3889eac7e0d9a36fd57d5f893ef777c'
  min: 104
  says: 'the owner account is live: it has sent transactions since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3249dfc8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-3: the card does not say the collection is dormant (supply of tokens 0 and 1 unchanged
    since block 26,200,000, lazyMintIdx 0, every phase removed and ended) while its live owner could still restart
    it; add the dormancy sentence with these checks (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Adot collection verifier must be rotated before its account takes real code. Claims, lazy mints and
    phase setup need a signature from the registry''s verifier. It is recovered with ECDSA only; no ERC-1271. If
    the verifier takes real code, those calls revert; the registry''s multisig can replace it. Token 0''s supply
    is unchanged since block 26.2M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness,
    whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _signatureVerification recovers with ECDSA and must equal registry verifier (ERC1155Normal.sol:410-411); multisig setVerifier rotates; sibling card is another address."
  claims: "3ce9af01171adec4c99d880f4f35db89a054e5ecfa3686e7bc38dec1064e4d69"
related: []
---

## What happens

Claims, lazy mints and phase setup need a signature from the registry's verifier. It is recovered with ECDSA only; no ERC-1271. If the verifier takes real code, those calls revert; the registry's multisig can replace it. Token 0's supply is unchanged since block 26.2M.

## Evidence

- [_signatureVerification](https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code) recovers the signer with ECDSA and requires it to equal the registry's verifier.
- [setVerifier](https://etherscan.io/address/0x7f0497e88cfc5b43dc61f67ddfc6ee6bbc0bdfc2#code) lets the registry's multisig replace the verifier.

## Reviewer notes

### Mechanism

The collection is an ERC-1155 proxy (OpenZeppelin 4.8 ECDSAUpgradeable). _signatureVerification (lines 409-413) recovers the signer of a message with ECDSA.recover and compares it with registry.getVerifier(). It guards lazyMint, setPhaseCondition and updatePhaseCondition (all onlyOwner) and the whitelist claim path (claimType 0, via _whitelistMint line 217). ECDSA.recover reverts when ecrecover returns the zero address, which is what EIP-8151 makes it return for a signer with real code (an EIP-7702 delegation still recovers). The verifier is a plain account that has sent no transaction; the registry (an upgradeable proxy) stores it and setVerifier is onlyMultisig; the multisig is a plain account with a transaction history. Public claims (claimType 1, claim) need no signature. Use: lazyMintIdx is 0 at blocks 24,100,000, 24,700,000 and 26,438,999, and the dossier shows no call in the last 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: delegacyClaim (lines 182-189) also recovers the claimer's own ECDSA signature; the same claim is open by a direct claim call, so that path is a different notice (signed shortcut lost), not this one.
- Ruled out: an ERC-1271 path for a verifier with real code: _signatureVerification has none (lines 409-413).
- Ruled out: the other copies of this code are other addresses, each with its own registry reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
