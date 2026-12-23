---
id: sad-a53919ee-rotate-signer-before-migrating
format: 2
title: SAD Society allowlist key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The allowlist mint is closed today; if the key's account took real code, the owner could replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  name: SAD
  code: verified
  code_url: https://etherscan.io/address/0xa53919eeb03c9201c327081e01655c2fc35961c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94a63a92b784a2515126f6ac88a108b0096c7013'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the allowlist key with setAllowlistSigner before that key's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  file: SAD.sol
  lines:
  - 116
  - 121
  has: require(signer == allowlistSigner
  says: the recovered signer must equal the stored allowlist key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: invalid
  source: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns the zero address
  for:
  - what
- id: setter
  source: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  file: SAD.sol
  line: 412
  has: function setAllowlistSigner(address _address) public onlyOwner
  says: the owner can replace the stored allowlist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supplyreq
  source: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  file: SAD.sol
  lines:
  - 133
  - 136
  has: allowlistMinted + 1 <= allowlistSupply
  says: the allowlist mint requires room under the allowlist supply
  for:
  - evidence-3
  - what
- id: public
  source: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  file: SAD.sol
  lines:
  - 149
  - 155
  has: function publicMint() public {
  says: the public mint takes no signature
  for:
  - what
- id: supply
  call: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  fn: allowlistSupply()(uint256)
  is: '0'
  says: the allowlist supply is 0
  for:
  - evidence-3
  - justification
  - what
- id: phase
  call: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  fn: currentMintPhase()(uint8)
  is: '2'
  says: the mint phase is PUBLIC (2)
  for:
  - what
- id: signer
  call: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  fn: allowlistSigner()(address)
  is: '0x4E3716626e68958a283C05973F806399C3a8501e'
  says: the stored allowlist key
  for:
  - what
- id: owner
  call: '0xa53919eeb03c9201c327081e01655c2fc35961c8'
  fn: owner()(address)
  is: '0x94A63A92B784a2515126F6aC88A108B0096c7013'
  says: the owner
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x94a63a92b784a2515126f6ac88a108b0096c7013'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x94a63a92b784a2515126f6ac88a108b0096c7013'
  min: 25
  says: the owner account has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a53919ee, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SAD Society allowlist key must be replaced before its account takes real code. The allowlist mint
    checks an ECDSA signature against one stored allowlist key. The allowlist supply is 0, so that mint is closed;
    the public mint needs no signature. If the key''s account took real code, its signatures would fail; the owner
    can replace the key. EIP-7702 delegations keep working. Replace the allowlist key with setAllowlistSigner before
    that key''s account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The allowlist mint checks an ECDSA signature against one stored allowlist key. The allowlist supply is 0, so that mint is closed; the public mint needs no signature. If the key's account took real code, its signatures would fail; the owner can replace the key. EIP-7702 delegations keep working.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xa53919eeb03c9201c327081e01655c2fc35961c8#code) requires the recovered signer to equal the stored allowlist key.
- [setAllowlistSigner](https://etherscan.io/address/0xa53919eeb03c9201c327081e01655c2fc35961c8#code) lets the owner, an account with no code, replace the key.
- [allowlistSupply](https://etherscan.io/address/0xa53919eeb03c9201c327081e01655c2fc35961c8#readContract) is 0, so the allowlist mint reverts at the supply check.

## Reviewer notes

### Mechanism

allowlistMint (SAD.sol 131) runs the isSignatureValid modifier (116-121): it hashes the contract address and the caller, recovers the signer with OpenZeppelin ECDSA.recover, and requires it to equal allowlistSigner. ECDSA.sol reverts when ecrecover returns address(0) (lines 169-171, 27), so an account that EIP-8151 stops recovering would make every allowlist signature fail. setAllowlistSigner (412-414) is onlyOwner and the owner is an account with no code. The mint also requires allowlistMinted + 1 <= allowlistSupply (134); the supply is 0 at the block, so the path is closed until the owner calls setAllowlistSupply (416). The public mint (149-162) has no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the modifier has none (SAD.sol 116-121).
- Ruled out: a direct path without a signature: publicMint is open (phase PUBLIC) and needs none, so a closed allowlist costs no one the mint; the owner could reopen the allowlist with setAllowlistSupply or setMintPhase.
- Ruled out: the key already holding real code: the stored allowlist key has no code and has never sent a transaction at the block.
- Ruled out: unused code: the address is in use itself (one call in the last 90 days, a token approval, not a signature check) and no copies exist.
- Ruled out: a fixed gas amount or a replay that fails: none in the dossier (no replays).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
