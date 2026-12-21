---
id: ktoken-0b8555f6-signed-shortcut-lost
format: 2
title: kUSD holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and transfer stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b8555f61ac60695e7ab55faab412875e5e6a047'
  name: kToken
  project: kam
  code: verified
  code_url: https://etherscan.io/address/0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0#code
  proxy_of: '0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0'
  copies: 3
  family: 0d5986a6e53057817e32fd9f21cac13d
  upgradeable: 'yes'
  admin: '0x381d37f4b491843829481b7731ab51a318c47d9b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell kUSD holders to use approve and transfer, not permit or signed transfers, once their accounts take
  real code.
evidence_level: source
checks:
- id: auth-recover
  source: '0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0'
  file: dependencies/@kam-1.0/dependencies/kToken0-1.0/src/base/ERC3009.sol
  lines:
  - 260
  - 264
  has: if (recoveredAddress == address(0) || recoveredAddress != signer) {
  says: _verifySignature recovers the signer with ecrecover and reverts unless it equals the `from` address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0'
  file: dependencies/@kam-1.0/dependencies/kToken0-1.0/src/vendor/solady/tokens/ERC20.sol
  lines:
  - 444
  - 452
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit calls the ecrecover precompile and reverts unless the result equals the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0'
  file: dependencies/@kam-1.0/dependencies/kToken0-1.0/src/kToken.sol
  lines:
  - 206
  - 216
  has: return ERC20.transfer(_to, _amount);
  says: approve and transfer act for the caller and take no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: team
  source: '0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0'
  file: dependencies/@kam-1.0/dependencies/kToken0-1.0/src/kToken.sol
  line: 27
  has: Unified ERC20 token for KAM protocol
  says: the verified source names the KAM protocol
  for:
  - project
  - what
- id: supply
  call: '0x0b8555f61ac60695e7ab55faab412875e5e6a047'
  fn: totalSupply()(uint256)
  is: 0
  says: no kUSD has been minted at this address at the block
  for:
  - what
- id: unpaused
  call: '0x0b8555f61ac60695e7ab55faab412875e5e6a047'
  fn: isPaused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: symbol
  call: '0x0b8555f61ac60695e7ab55faab412875e5e6a047'
  fn: symbol()(string)
  is: kUSD
  says: the token's symbol is kUSD
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0b8555f6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KAM kToken (kUSD, ERC-1967 proxy): permit and the two signed-transfer functions accept only ECDSA,
    beside direct approve, transfer and transferFrom: PQ-19, INFORMATIONAL. Set up, not paused, zero supply at the
    block. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC3009.sol:260-264 and Solady ERC20.sol:444-452 accept only an ecrecover match; kToken.sol:206-216 approve/transfer stay direct; supply 0 and unpaused read at the block"
  claims: "f4bc547af044f78cb1412022c9611293d4d217e2d12476fa8f1d673765d9703a"
related: []
---

## What happens

KAM's kUSD token accepts a holder's ECDSA-signed permit or transfer authorization. A holder whose account takes real code loses these signed paths; an EIP-7702 delegation keeps working, and approve and transfer stay open. No kUSD exists here yet; the token is not paused.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0#code) recovers the signer with ecrecover and requires it to equal the `from` address.
- [permit](https://etherscan.io/address/0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0#code) calls the ecrecover precompile and requires the result to equal the owner.
- [approve and transfer](https://etherscan.io/address/0xee73bf7ce35e6ace7cadd6049deeb1b830f997a0#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the kToken implementation, initialized as kUSD. transferWithAuthorization and receiveWithAuthorization (EIP-3009) call _verifySignature, which builds the EIP-712 digest, calls ecrecover and reverts unless the result is non-zero and equals `from`. permit (Solady ERC20) calls the precompile at address 1 and reverts with InvalidPermit unless the result equals `owner`. Under EIP-8151 ecrecover returns nothing for an account with real code, so both signed paths revert for such a holder; an EIP-7702 delegation still recovers. approve and transfer (kToken overrides that call Solady ERC20) act for msg.sender with no signature, so the holder keeps the same acts by a direct call. At the block totalSupply is 0 and isPaused is false. Upgrades go through _authorizeUpgrade, which requires the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _verifySignature and permit compare only the ecrecover result with the holder's address and ask nothing else.
- Ruled out: a break with nobody migrating: recovery is called with all remaining gas (staticcall(gas(), 1, ...) in permit; Solidity's ecrecover in _verifySignature), so no fixed gas amount is involved.
- Ruled out: a signature another party holds and relies on later: each signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
