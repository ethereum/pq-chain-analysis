---
id: authorizedswaprouter-2d10346f-signer-upgrade-only
format: 2
title: Signed swaps are off; only an upgrade can replace their authority key
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the swap and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  name: AuthorizedSwapRouter
  code: verified
  code_url: https://etherscan.io/address/0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b#code
  proxy_of: '0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  copies: 3
  family: a9c86c3c12acef39c63ac3f416c3fa5e
  upgradeable: 'yes'
  admin: '0xecfbb16933e4cb3687cade499a3f473432afa6bd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: To restart swaps, upgrade to set both the authority key and the router; replace that key before its account
  takes real code.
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
  storage: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (version 1), so initialize cannot run again
  for:
  - evidence-2
  - what
- id: auth
  call: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  fn: AUTHORITY()(address)
  is: '0x6131b5fae19ea4f9d964eac0408e4408b66337b5'
  says: the stored authority is 0x6131b5fa…37b5
  for:
  - evidence-2
  - what
- id: authslot
  storage: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  slot: '0x404feb342a3f3ebb1a01ca63521bb39df877955e10b666dddb53ae9511f67ec5'
  is: '0x0000000000000000000000006131b5fae19ea4f9d964eac0408e4408b66337b5'
  says: the config slot holds 0x6131b5fa…37b5 as authority
  for:
  - notes
- id: authcode
  code: '0x6131b5fae19ea4f9d964eac0408e4408b66337b5'
  is: contract
  bytes: 18652
  says: the authority is a contract with 18,652 bytes of real code, not a delegation
  for:
  - evidence-2
  - justification
  - what
- id: router
  storage: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  slot: '0x404feb342a3f3ebb1a01ca63521bb39df877955e10b666dddb53ae9511f67ec6'
  is: '0x000000000000000000000000451d2097b952ac86001880f11a3e5f1829c218f6'
  says: the stored router is 0x451d2097…18f6
  for:
  - action
- id: routercode
  code: '0x451d2097b952ac86001880f11a3e5f1829c218f6'
  is: empty
  says: the stored router has no code
  for:
  - action
- id: adminslot
  storage: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ecfbb16933e4cb3687cade499a3f473432afa6bd'
  says: the proxy's admin is the ProxyAdmin 0xecfbb169…a6bd
  for:
  - what
- id: upg
  source: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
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
  selector: '0xecfbb16933e4cb3687cade499a3f473432afa6bd'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin's code has upgradeAndCall
  for:
  - notes
- id: adminowner
  call: '0xecfbb16933e4cb3687cade499a3f473432afa6bd'
  fn: owner()(address)
  is: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  says: the ProxyAdmin is owned by 0x9ebf2964…b3a7
  for:
  - action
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
  says: the authority signs from the team's own backend
  for:
  - action
- id: pown
  call: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  fn: owner()(address)
  is: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  says: the proxy's owner() is the same account; no signature is compared with it
  for:
  - notes
- id: a-not-yet
  code: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  is: empty
  at: 23428697
  says: no code at this proxy at block 23,428,697
  for:
  - notes
- id: a-deployed
  code: '0x2d10346f9fecf12dbe18c808096420b11731dc5e'
  is: contract
  at: 23428698
  says: this proxy was deployed at block 23,428,698
  for:
  - notes
- id: b-not-yet
  code: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  is: empty
  at: 23428711
  says: no code at 0xdf5b78b3 at block 23,428,711
  for:
  - notes
- id: b-deployed
  code: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  is: contract
  at: 23428712
  says: 0xdf5b78b3 was deployed at block 23,428,712
  for:
  - notes
- id: b-impl
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e9fc764c9cff1ad97fe2402630ce07631c0d4a3b'
  says: 0xdf5b78b3 is a proxy of the same implementation
  for:
  - notes
- id: b-admin
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004039fc12542d97430a0707697cbd294d37831337'
  says: 0xdf5b78b3's admin is the ProxyAdmin 0x4039fc12…1337
  for:
  - notes
- id: b-adminowner
  call: '0x4039fc12542d97430a0707697cbd294d37831337'
  fn: owner()(address)
  is: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  says: that ProxyAdmin has the same owner 0x9ebf2964…b3a7
  for:
  - notes
- id: b-owner
  call: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  fn: owner()(address)
  is: '0x9ebf29642a2dc0b8894fa879c3ab7f145374b3a7'
  says: 0xdf5b78b3's owner() is the same account
  for:
  - notes
- id: b-auth
  call: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  fn: AUTHORITY()(address)
  is: '0x451d2097b952ac86001880f11a3e5f1829c218f6'
  says: 0xdf5b78b3's authority is 0x451d2097…18f6, this proxy's router
  for:
  - notes
- id: b-router
  storage: '0xdf5b78b3d00ae6c455b8eca237275c3bce508b36'
  slot: '0x404feb342a3f3ebb1a01ca63521bb39df877955e10b666dddb53ae9511f67ec6'
  is: '0x0000000000000000000000006131b5fae19ea4f9d964eac0408e4408b66337b5'
  says: 0xdf5b78b3's router is 0x6131b5fa…37b5, this proxy's authority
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
- who: r-2d10346f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: setting an authority key alone does not restart swaps. The stored router 0x451d2097...18f6
    has no code and has never sent a transaction, and the code requires auth.router == config.router and then calls
    it. The authority and router were written the wrong way round at initialize (the same owner''s sibling proxy
    0xdf5b78b3 holds them correctly). The card should say an upgrade must set both an authority key and the router,
    then replace the key before its account takes real code. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AuthorizedSwapRouter proxy 0x2d10: swaps need an ECDSA signature from the stored authority, which
    only initialize writes (already run), so only an upgrade can change it: PQ-17 under signer-upgrade-only. Dormant:
    the stored authority 0x6131 is a contract (so no swap passes even today) and the router 0x451d has no code;
    the two were written the wrong way round (the owner''s other proxy 0xdf5b holds them correctly, now an added
    row). The ProxyAdmin owner (EOA, 36 txs) can upgrade. INFORMATIONAL, liveness. The refuter agreed it stays a
    dormant card and objected that the action must set both authority and router; I corrected the action and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only authority checks, dormant swaps, initialization complete and a live admin upgrade path to replace authority and router; no duplicate exists."
  claims: "a17943a73a055f936d74d087a6b15d3851a3674c30a3f9957f48b48c6e80b33e"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A swap is atomic (tokens pulled and returned in the call), so only a refused act is lost; the path is shut (authority is a contract), the live owner reopens it by upgrade; all 32 checks pass."
  claims: "c0b0d824abb6cdbd6c18200e4520d9beb49c5328a1b5e64230259c9e97e1521e"
related: []
---

## What happens

This proxy runs a swap only with an ECDSA signature from its stored authority. That authority is a contract, so no key signs and swaps are off; only an upgrade by the admin's owner can set another. A new key whose account takes real code stops them again. Swappers cannot make it vouch.

## Evidence

- [_verifySignerAuthority](https://etherscan.io/address/0xe9fc764c9cff1ad97fe2402630ce07631c0d4a3b#code) recovers the signer with ECDSA and reverts unless it equals the stored authority.
- [AUTHORITY()](https://etherscan.io/address/0x2d10346f9fecf12dbe18c808096420b11731dc5e#readProxyContract) is 0x6131b5fa…37b5, a contract; only initialize, already run, writes it.

## Reviewer notes

### Mechanism

executeAuthorizedSwap (lines 71-113) checks the deadline, the caller's nonce, that the swap calldata hashes to the signed hash and that the router is the stored one, then _verifySignerAuthority (lines 139-165) recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and reverts InvalidSig unless the signer equals the stored authority. Only then does it pull tokenIn from the caller, call the router and send tokenOut back. The authority and router sit in the config slot, written only by initialize (lines 62-64), which has run (version 1). At the block the authority is 0x6131b5fa…37b5, a contract of 18,652 bytes, and the router 0x451d2097…18f6 has no code, so no key signs and the signed path is dormant. The ProxyAdmin 0xecfbb169…a6bd, owned by 0x9ebf2964…b3a7 (no code, nonce 36), can upgrade the proxy with upgradeAndCall and so set a new authority. Under EIP-8151 a new authority with real code recovers as zero, and ECDSA.recover reverts ECDSAInvalidSignature. The same account owns a second proxy of this implementation, 0xdf5b78b3…8b36, and its ProxyAdmin 0x4039fc12…1337; it was deployed at block 23,428,712, 14 blocks after this one (23,428,698), and holds 0x451d2097…18f6 as authority and 0x6131b5fa…37b5 as router, the two addresses this proxy holds the other way round. Amended text: swappers need the key's signature and lose the swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an authority with code: _verifySignerAuthority has none (lines 139-165).
- Ruled out: a setter for the authority: only initialize writes the config (lines 62-64), and it cannot run again (initialized version 1, no reinitializer).
- Ruled out: a swap without the signature: executeAuthorizedSwap always calls _verifySignerAuthority (line 88), and no other function swaps.
- Ruled out: the old rotate-signer reading: owner() is 0x9ebf2964…b3a7, but no signature is compared with the owner (line 164 compares only the authority), so replacing the key needs an upgrade.
- Ruled out: a signature checked later: each signature is checked in the same call that uses it.
- Ruled out: the second proxy 0xdf5b78b3…8b36 of the same owner and code is a separate address with its own state; it is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
