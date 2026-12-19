---
id: eure-ac0e8469-signed-shortcut-lost
format: 2
title: EURE token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac0e84699eb767e24f508a33a5de2852fed0da00'
  name: EURE
  code: verified
  code_url: https://etherscan.io/address/0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6#code
  proxy_of: '0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6'
  copies: 2
  family: 156d7f48e11f30a9f892dc4ad306904f
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell EURE holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: impl
  storage: '0xac0e84699eb767e24f508a33a5de2852fed0da00'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ead39a3863ab9aa80a0f6373f8ee7c98b24ceba6'
  says: the proxy runs the EURE implementation
  for:
  - what
- id: recover
  source: '0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn-1271
  source: '0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 41
  - 43
  has: abi.encodeCall(IERC1271.isValidSignature, (hash, signature))
  says: the signed burn falls back to ERC-1271 with the full signature
  for:
  - notes
- id: paused
  call: '0xac0e84699eb767e24f508a33a5de2852fed0da00'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-3
  - what
- id: supply
  call: '0xac0e84699eb767e24f508a33a5de2852fed0da00'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000'
  says: 5,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: init
  storage: '0xac0e84699eb767e24f508a33a5de2852fed0da00'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ac0e8469, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c453c8bdd0914f308a5754a6a31df804bf7673fdf5ffc556b47d4b8839d8fab8"
related: []
---

## What happens

The EURE token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. The token is not paused and 5,000 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xead39a3863ab9aa80a0f6373f8ee7c98b24ceba6#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xac0e84699eb767e24f508a33a5de2852fed0da00#readProxyContract) is not paused and has 5,000 tokens in supply.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0xead39a38... (EURE). EURE inherits OpenZeppelin upgradeable ERC20Permit and does not override permit or approve. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch on permit. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature. Neither path goes through _update, so the pause flag and the validator check (EURE.sol line 89) guard neither. At block 26,438,999 the proxy is initialized, paused() is false and totalSupply is 5,000 tokens (18 decimals). The second signed path, burn(from, amount, h, signature), is callable only by BURN_ROLE and checks the holder with SignatureChecker.isValidSignatureNow, which falls back to ERC-1271 with the full signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the BURN_ROLE burn with a signature: SignatureChecker (lines 22-27, 41-43) passes the full signature to ERC-1271 when ECDSA fails, so a holder with real code still answers there; not affected under the ruling on #1030.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: this address is the proxy, initialized (initializer slot 1) with 5,000 tokens in supply.
- Ruled out: pause or validator blocking approve: approve and permit do not reach _update, where both checks sit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
