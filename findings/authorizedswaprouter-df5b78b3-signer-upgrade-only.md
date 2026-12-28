---
id: authorizedswaprouter-df5b78b3-signer-upgrade-only
format: 2
title: Only an upgrade can replace the swap authority key before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the swap and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  name: AuthorizedSwapRouter
  code: verified
  code_url: https://etherscan.io/address/0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b#code
  proxy_of: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4039fc12542d97430a0707697cbd294d37831337'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to set a new authority key before the current key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  line: 162
  has: address signer = digest.recover(sig);
  says: the swap's EIP-712 digest is recovered with OpenZeppelin's ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  line: 164
  has: if (signer != config.authority) revert InvalidSig();
  says: the recovered address must equal the stored authority
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  line: 88
  has: _verifySignerAuthority(config, auth, sig);
  says: executeAuthorizedSwap always checks the authority's signature before it moves tokens
  for:
  - what
- id: init
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  lines:
  - 62
  - 64
  has: config.authority = _authority;
  says: initialize is where the authority is written; no other function writes the config
  for:
  - action
  - evidence-2
  - what
- id: initmod
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  lines:
  - 55
  - 56
  has: initializer
  says: initialize runs only once (initializer)
  for:
  - evidence-2
  - what
- id: initdone
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (version 1), so initialize cannot run again
  for:
  - action
  - evidence-2
  - what
- id: auth
  call: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  fn: AUTHORITY()(address)
  is: '0x451d2097b952ac86001880f11a3e5f1829c218f6'
  says: the stored authority is 0x451d2097…18f6
  for:
  - evidence-2
  - what
- id: authslot
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0x404feb342a3f3ebb1a01ca63521bb39df877955e10b666dddb53ae9511f67ec5'
  is: '0x000000000000000000000000451d2097b952ac86001880f11a3e5f1829c218f6'
  says: the config slot holds 0x451d2097…18f6 as authority
  for:
  - notes
- id: authcode
  code: '0x451d2097b952ac86001880f11a3e5f1829c218f6'
  is: empty
  says: the authority is an account without code (no delegation either)
  for:
  - evidence-2
  - justification
  - what
- id: router
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0x404feb342a3f3ebb1a01ca63521bb39df877955e10b666dddb53ae9511f67ec6'
  is: '0x0000000000000000000000006131b5fae19ea4f9d964eac0408e4408b66337b5'
  says: the stored router is 0x6131b5fa…37b5
  for:
  - what
- id: routercode
  code: '0x6131b5fae19ea4f9d964eac0408e4408b66337b5'
  is: contract
  bytes: 18652
  says: the stored router is a contract of 18,652 bytes
  for:
  - what
- id: adminslot
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004039fc12542d97430a0707697cbd294d37831337'
  says: the proxy's admin is the ProxyAdmin 0x4039fc12…1337
  for:
  - action
  - what
- id: upg
  source: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 43
  has: ) public payable virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy with upgradeAndCall
  for:
  - action
  - justification
  - what
- id: upgsel
  selector: '0x4039fc12542d97430a0707697cbd294d37831337'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin's code has upgradeAndCall
  for:
  - action
  - what
- id: adminowner
  call: '0x4039fc12542d97430a0707697cbd294d37831337'
  fn: owner()(address)
  is: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  says: the ProxyAdmin is owned by 0x9ebf2964…b3a7
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  is: empty
  says: the ProxyAdmin's owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  is: 36
  says: 'the ProxyAdmin''s owner has sent 36 transactions: a live key'
  for:
  - justification
  - what
- id: zero
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: throw
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover then reverts with ECDSAInvalidSignature
  for:
  - what
- id: backend
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  line: 21
  has: // Keep this in sync with your Backend Code.
  says: the signed swap type is produced by the team's backend
  for:
  - action
- id: backend2
  source: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  file: src/strategies/positions/utils/AuthorizedSwapRouter.sol
  line: 67
  has: authorized by the backend
  says: swaps are authorized by the team's backend
  for:
  - action
- id: pown
  call: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  fn: owner()(address)
  is: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  says: the proxy's owner() is the same account; no signature is compared with it
  for:
  - notes
- id: sib-auth
  call: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  fn: AUTHORITY()(address)
  is: '0x6131b5fae19ea4f9d964eac0408e4408b66337b5'
  says: the sibling proxy stores this proxy's router as its authority
  for:
  - notes
- id: "who-sends"
  source: "0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b"
  file: "src/strategies/positions/utils/AuthorizedSwapRouter.sol"
  line: 92
  has: "_nonces().nonces[msg.sender] = auth.nonce + 1;"
  says: "executeAuthorizedSwap acts for its sender: swappers send it with the signature"
  for:
  - what
  - justification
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
- who: r-df5b78b3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AuthorizedSwapRouter proxy 0xdf5b (added in review): swaps need an ECDSA signature from the stored
    authority 0x451d (no code), which only initialize writes (already run, version 1), so only an upgrade by the
    ProxyAdmin 0x4039 owner 0x9ebf (no code, 36 txs) can change it: PQ-17 under signer-upgrade-only, as the sibling
    0x2d10. Here authority and router (KyberSwap MetaAggregationRouterV2 0x6131, active) are the right way round,
    so swaps are live. whose empty. INFORMATIONAL, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks establish a live ECDSA-only swap path, initialized authority with no setter, and owner-controlled upgrade; the other finding covers a different proxy."
  claims: "8848c07573ed2c04a48099ec2a0e6d0bbca7dffc2d19c2dd765e9cce16b3423a"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Authority read by call and slot, codeless, written only by initialize; the swap pulls and returns the caller's own tokens, no custody; live ProxyAdmin owner upgrades; INFORMATIONAL holds"
  claims: "d39af33dcb05e7d5fd40118d5b2937e25c595d399f946ab15fb61d0dbfc46b34"
related: []
---

## What happens

This proxy runs a swap only with an ECDSA signature from its stored authority, an account without code. Swaps are live: its router is a contract. Only an upgrade by the admin's owner can set another key. If that key's account takes real code, swaps stop. Swappers cannot make it vouch.

## Evidence

- [_verifySignerAuthority](https://etherscan.io/address/0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b#code) recovers the signer with ECDSA and reverts unless it equals the stored authority.
- [AUTHORITY()](https://etherscan.io/address/0xdf5b78b3d00ae6c455b8eca237275c3bce508b36#readProxyContract) is 0x451d2097…18f6, an account without code; only initialize, already run, writes it.

## Reviewer notes

### Mechanism

executeAuthorizedSwap (lines 71-113) checks the deadline and the caller's nonce, that the swap calldata hashes to the signed hash and that the router is the stored one, then _verifySignerAuthority (lines 139-165) recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and reverts InvalidSig unless the signer equals the stored authority. Only then does it pull tokenIn from the caller, call the router and send tokenOut back. The authority and router sit in the config slot, written only by initialize (lines 62-64), which has run (version 1). At the block the authority is 0x451d2097…18f6, an account without code, and the router is 0x6131b5fa…37b5, a contract of 18,652 bytes, so every on-chain guard can pass and the signed path is live. The proxy's admin is the ProxyAdmin 0x4039fc12…1337, owned by 0x9ebf2964…b3a7, an account without code that has sent 36 transactions; its upgradeAndCall (lines 38-44) can install code that sets another authority. Under EIP-8151, if the authority's account takes real code, ecrecover returns zero and ECDSA.recover reverts ECDSAInvalidSignature, so no swap passes; an EIP-7702 delegation still recovers. Amended text: swappers need the key's signature and lose the swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: _verifySignerAuthority has none (lines 139-165).
- Ruled out: a setter for the authority: only initialize writes the config (lines 62-64), and it cannot run again (initialized version 1, no reinitializer).
- Ruled out: a swap without the signature: executeAuthorizedSwap always calls _verifySignerAuthority (line 88), and no other function swaps.
- Ruled out: the old rotate-signer reading: owner() is 0x9ebf2964…b3a7, but no signature is compared with the owner (line 164 compares only the authority), so replacing the key needs an upgrade.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 148), so nothing breaks under EIP-8151 unless the authority migrates.
- Ruled out: a signature checked later: each signature is checked in the same call that uses it.
- Ruled out: the sibling proxy 0x2d10346f…dc5e of the same owner and code is a separate address with its own card; there the authority and router are stored the other way round.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
