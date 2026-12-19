---
id: ethernalones-bbc2a5b4-rotate-signer-before-migrating
format: 2
title: Ethernal Ones whitelist mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Proofs stop working only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  name: EthernalOnes
  code: verified
  code_url: https://etherscan.io/address/0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x061487f21d1f25a8f20934d229f7047b0a495c8b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call setWhitelist with a new signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  file: EthereumContracts/contracts/utils/Whitelist_ECDSA.sol
  line: 111
  has: ecrecover( _digest_, proof_.v, proof_.r, proof_.s )
  says: the proof's signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  file: EthereumContracts/contracts/utils/Whitelist_ECDSA.sol
  line: 112
  has: return _signer_ == _adminSigner;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  file: contracts/EthernalOnes.sol
  line: 430
  has: isWhitelisted( msg.sender, PHASE1_SALE, alloted_, proof_, qty_ )
  says: mintPrivate requires the whitelist proof
  for:
  - what
- id: public
  source: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  file: contracts/EthernalOnes.sol
  line: 456
  has: isState( PUBLIC_SALE )
  says: mintPublic needs no proof, only the public sale state
  for:
  - what
- id: setter
  source: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  file: contracts/EthernalOnes.sol
  lines:
  - 695
  - 697
  has: function setWhitelist( address newAdminSigner_ ) external onlyOwner
  says: the owner can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  slot: '0x1'
  is: '0x0000000000000000000000007df36a44fca36f05a6fbf74b7cbdd9b43349e37f'
  says: the stored signer is set to 0x7df3...e37f
  for:
  - what
- id: signercode
  code: '0x7df36a44fca36f05a6fbf74b7cbdd9b43349e37f'
  is: empty
  says: the stored signer's account has no code
  for:
  - what
- id: owner
  call: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  fn: owner()(address)
  is: '0x061487f21d1F25A8f20934D229f7047B0A495c8B'
  says: the owner is 0x0614...5c8b
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x061487f21d1f25a8f20934d229f7047b0a495c8b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: state
  call: '0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68'
  fn: getContractState()(uint8)
  is: '0'
  says: the sale state is 0, paused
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
- who: r-bbc2a5b4, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ethernal Ones whitelist mint stops if its signer moves to real code. Whitelist mints check each proof
    against one stored signer key, which the owner can replace. If that key''s account takes real code, every proof
    fails until the owner sets a new key; public mint is unaffected. An EIP-7702 delegation keeps working. The sale
    is paused at this block. Have the owner call setWhitelist with a new signer before the current signer''s account
    takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Whitelist mints check each proof against one stored signer key, which the owner can replace. If that key's account takes real code, every proof fails until the owner sets a new key; public mint is unaffected. An EIP-7702 delegation keeps working. The sale is paused at this block.

## Evidence

- [The whitelist check](https://etherscan.io/address/0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68#code) recovers the proof's signer with ecrecover and compares it with the stored key.
- [setWhitelist](https://etherscan.io/address/0xbbc2a5b4db64c3970a9b3c27d1308373fca05d68#code) lets the owner, an ordinary account, replace that key.

## Reviewer notes

### Mechanism

mintPrivate (EthernalOnes.sol line 430) needs state 1 or 2 and the isWhitelisted modifier, which calls checkWhitelistAllowance. That calls _validateProof (Whitelist_ECDSA.sol lines 109-112): ecrecover over the digest, then equality with the stored _adminSigner (slot 1, set to 0x7df3...e37f in the constructor). With EIP-8151 an account with real code recovers nothing, so the comparison fails and the mint reverts. setWhitelist (line 695, onlyOwner) replaces the key; the owner is an account without code that has sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _validateProof has no code-size branch or second path (lines 109-112).
- Ruled out: Key state: the stored signer is set (slot 1) and its account has no code and has never sent a transaction.
- Ruled out: Setter: setWhitelist does replace the key; the old row named another function (updateOperatorFilterRegistryAddress), which is wrong.
- Ruled out: Path closed: the sale is paused (state 0) but the owner can set a state with setContractState (line 634).
- Ruled out: Direct path: public sale mintPublic needs no proof, but only in state 3; there is no direct whitelist path for buyers.
- Ruled out: Gas: the recovery is Solidity's ecrecover, no fixed gas amount is written in the source, so nothing breaks without a key holder moving.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
