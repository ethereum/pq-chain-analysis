---
id: yellowbackpack-2a68c634-rotate-signer-before-migrating
format: 2
title: Allowlist minting stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mints stop if the signing key moves to real code; the owner or an operator can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  name: YellowBackpack
  code: verified
  code_url: https://etherscan.io/address/0x2a68c634661adc571f57b7a90c386501e83ee6e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc0ecd808ce4fed81f0552b3889656b28aa2bae9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before the account holding the allowlist signing key takes real code, replace the key with setSigningAddress
  (owner or operator).
evidence_level: source
checks:
- id: allowfn
  source: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  file: contracts/YellowBackpack.sol
  line: 127
  has: requiresAllowlist(signature)
  says: allowlistMint is guarded by the signature modifier
  for:
  - what
- id: recover
  source: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  file: contracts/mason/utils/EIP712Common.sol
  line: 40
  has: address recoveredAddress = digest.recover(signature);
  says: the signer of the allowlist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  file: contracts/mason/utils/EIP712Common.sol
  line: 41
  has: if (recoveredAddress != signingKey) revert InvalidSignature();
  says: the mint reverts unless the recovered address equals the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: norecover
  source: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  file: contracts/mason/utils/ECDSA.sol
  lines:
  - 35
  - 36
  has: result := mload(sub(0x60, returndatasize()))
  says: when the precompile returns nothing the result is zero, not the key
  for:
  - justification
  - what
- id: setter
  source: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  file: contracts/YellowBackpack.sol
  lines:
  - 317
  - 319
  has: function setSigningAddress(address _signingAddress) public virtual onlyOperatorsAndOwner {
  says: setSigningAddress replaces the stored signing key
  for:
  - action
  - evidence-2
  - justification
- id: gate
  source: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  file: contracts/mason/utils/Administrable.sol
  line: 25
  has: if (owner() != msg.sender && !hasRole(OPERATOR_ROLE, msg.sender)) revert NotAuthorized();
  says: only the owner or an operator can call the setter
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  fn: owner()(address)
  is: '0xcc0ecd808ce4fed81f0552b3889656b28aa2bae9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xcc0ecd808ce4fed81f0552b3889656b28aa2bae9'
  is: 529
  says: the owner is an account that has sent 529 transactions
  for:
  - action
- id: keyslot
  storage: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  slot: '0x9'
  is: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the stored signing key (slot 9 by the compiled layout) is set
  for:
  - what
- id: keycode
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: sale1
  storage: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  slot: '0x169f97de0d9a84d840042b17d3c6b9638b3d6fd9024c9eb0c7a306a17b49f890'
  is: '0x0000000000000000000000000000000101000000000000000000000000000004'
  says: 'token 1: sale, allowlist and swap flags are off'
  for:
  - what
- id: sale2
  storage: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  slot: '0xa74ba3945261e09fde15ba3db55005b205e61eeb4ad811ac0faa2b315bffeeae'
  is: '0x00000000000000000000000000000001010000000000010000020000000000f0'
  says: 'token 2: sale, allowlist and swap flags are off'
  for:
  - what
- id: sale3
  storage: '0x2a68c634661adc571f57b7a90c386501e83ee6e2'
  slot: '0x45f76dafbbad695564362934e24d72eedc57f9fc1a65f39bca62176cc8296829'
  is: '0x0000000000000000000000000000000101000000001388000002001388002710'
  says: 'token 3: sale, allowlist and swap flags are off'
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
- who: r-2a68c634, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Allowlist minting stops if its signing key''s account takes real code. Allowlist mints must carry
    a signature from one stored key. If that key''s account takes real code, no signature recovers to it and allowlist
    mints revert; an EIP-7702 delegation keeps working. At the block the sales and allowlists of tokens 1 to 3 are
    closed. Before the account holding the allowlist signing key takes real code, replace the key with setSigningAddress
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Allowlist mints must carry a signature from one stored key. If that key's account takes real code, no signature recovers to it and allowlist mints revert; an EIP-7702 delegation keeps working. At the block the sales and allowlists of tokens 1 to 3 are closed.

## Evidence

- [requiresAllowlist](https://etherscan.io/address/0x2a68c634661adc571f57b7a90c386501e83ee6e2#code) recovers the signer and reverts unless it equals the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0x2a68c634661adc571f57b7a90c386501e83ee6e2#code) lets the owner or an operator replace the key.

## Reviewer notes

### Mechanism

allowlistMint (YellowBackpack.sol line 127) has the requiresAllowlist modifier (EIP712Common.sol lines 33-43): it hashes an EIP-712 digest of msg.sender, recovers the signer with the Solady-style ECDSA.recover (assembly staticcall to precompile 0x01 with all gas) and reverts InvalidSignature unless the result equals the stored signingKey. When the precompile returns nothing, returndatasize is 0 and result is mload(0x60) = 0, which is never the key (the modifier first reverts NoSigningKey if the key is 0). signingKey is storage slot 9 (solc layout of the verified source: _owner slot 8, signingKey 9, WHITELIST_DOMAIN_SEPARATOR 10); at the block it holds an account with no code and nonce 10. setSigningAddress (YellowBackpack.sol 317) replaces it and is callable by the owner or any OPERATOR_ROLE holder; the owner is an account with nonce 529.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: requiresAllowlist recovers with ECDSA only (EIP712Common.sol lines 33-43).
- Ruled out: the path is closed for good: the sale and allowlist flags of tokens 1 to 3 are off at the block, but flipAllowlistState and flipSaleState (YellowBackpack.sol 251-263) are callable by the owner and operators, so the card states the dormancy and stays a finding.
- Ruled out: a direct path without the signature: airdrop and airdropBatch (owner and operators) mint without it, and public mint needs no signature; the allowlist mint itself has none.
- Ruled out: breaks under EIP-8151 by itself: the key is an account without code, ecrecover is not given a fixed gas amount (gas() is forwarded), so nothing fails until the key's account takes real code.
- Ruled out: tokens other than 1 to 3: sale rules of tokens 0 and 4 to 15 do not exist at the block (read through getSaleRules); ids above 15 were not read.
- Ruled out: the only recorded call in the last 90 days (tx 0xb273...a9ea6) is setApprovalForAll, which recovers nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
