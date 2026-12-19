---
id: ondoattestationoracle-d6049430-rotate-signer-before-migrating
format: 2
title: Price updates stop if Ondo's attestation signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the role's admin can give the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6049430ddfa9bcd1f33064bf697313a1a93ace9'
  name: OndoAttestationOracle
  code: verified
  code_url: https://etherscan.io/address/0xd50678f2763db502e9481f39315702aa7900198f#code
  proxy_of: '0xd50678f2763db502e9481f39315702aa7900198f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad17e5020954eb3c6d77be9dcdf9dbab44edd16e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask Ondo to grant the attestation signer role to a new key before its current signer's account moves to
  real code.
evidence_level: source
checks:
- id: ondo
  source: '0xd50678f2763db502e9481f39315702aa7900198f'
  file: contracts/oracles/OndoAttestationOracle.sol
  line: 101
  has: All inputs are validated via EIP-712 signature from Ondo's attestation signer.
  says: the price quotes are signed by Ondo's attestation signer
  for:
  - action
  - what
- id: ecdsa
  source: '0xd50678f2763db502e9481f39315702aa7900198f'
  file: contracts/oracles/OndoAttestationOracle.sol
  line: 227
  has: address recoveredSigner = ECDSA.recover(digest, _signature);
  says: each quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0xd50678f2763db502e9481f39315702aa7900198f'
  file: contracts/oracles/OndoAttestationOracle.sol
  lines:
  - 229
  - 230
  has: if (!gmTokenManager.hasRole(gmTokenManager.ATTESTATION_SIGNER_ROLE(), recoveredSigner))
  says: the recovered signer must hold the token manager's attestation signer role, else the update reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0xd50678f2763db502e9481f39315702aa7900198f'
  file: contracts/oracles/OndoAttestationOracle.sol
  lines:
  - 114
  - 121
  has: _verifyAttestation(_quotes[i], _signatures[i]);
  says: updatePrices stores a price only after the attestation check
  for:
  - what
- id: manager
  call: '0xd6049430ddfa9bcd1f33064bf697313a1a93ace9'
  fn: gmTokenManager()(address)
  is: '0x2c158BC456e027b2AfFCCadF1BDBD9f5fC4c5C8c'
  says: the token manager this oracle asks
  for:
  - what
- id: fallback
  source: '0xd50678f2763db502e9481f39315702aa7900198f'
  file: contracts/oracles/OndoAttestationOracle.sol
  lines:
  - 152
  - 153
  has: if (!attestedValid) return (sanityPrice, sanityTime);
  says: getPrice returns the sanity oracle's price when the attested one is stale
  for:
  - what
- id: sanity
  call: '0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c'
  fn: sanityCheckOracle()(address)
  is: '0x914D5Cb27cb30E80BdE8215ff577eD63Eb986B79'
  says: the token manager names an on-chain sanity oracle
  for:
  - what
- id: rolecount
  call: '0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x023d9737d781c665e5048e4dfd034f07fec540e8ecb2336b3d85a375b90a3a35'
  is: '1'
  says: the attestation signer role has one member
  for:
  - evidence-3
- id: rolemember
  call: '0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x023d9737d781c665e5048e4dfd034f07fec540e8ecb2336b3d85a375b90a3a35'
  - '0'
  is: '0xff2D04f6002C10eba702aDafE2f43CAc5996C477'
  says: the one attestation signer
  for:
  - action
  - evidence-3
- id: signercode
  code: '0xff2d04f6002c10eba702adafe2f43cac5996c477'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-3
- id: roleadmin
  call: '0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x023d9737d781c665e5048e4dfd034f07fec540e8ecb2336b3d85a375b90a3a35'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admin0
  call: '0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x3715B2154d2FF4C5B027C7a1f734B53F27bc34f1'
  says: the holder of the default admin role, which can grant the signer role
  for:
  - notes
- id: mindelay
  call: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  fn: getMinDelay()(uint256)
  is: '7200'
  says: the default admin is a contract with a 7,200-second minimum delay
  for:
  - notes
- id: grantsel
  selector: '0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c'
  fn: grantRole(bytes32,address)
  says: the token manager's code has grantRole
  for:
  - action
  - evidence-3
  - justification
- id: tx
  tx: '0xf653afe0d6b7893ff5de88f91c23f49b587921f3a84fa27e8a8f4e690064f812'
  to: '0xd6049430ddfa9bcd1f33064bf697313a1a93ace9'
  ok: true
  says: an updatePrices call to this oracle succeeded
  for:
  - evidence-2
- id: logs
  logs: '0xd6049430ddfa9bcd1f33064bf697313a1a93ace9'
  topic: '0xb556fac599c3c70efb9ab1fa725ecace6c81cc48d1455f886607def065f3e0c0'
  from: 26437000
  count: 52
  says: 52 PriceUpdated events in the 2,000 blocks before the block
  for:
  - evidence-2
- id: owner
  call: '0xd6049430ddfa9bcd1f33064bf697313a1a93ace9'
  fn: owner()(address)
  is: '0x5a76f841bFe5182f04bf511fC0Ecf88C27189FCB'
  says: the oracle's owner, which can call setGmTokenManager
  for:
  - notes
- id: threshold
  call: '0x5a76f841bfe5182f04bf511fc0ecf88c27189fcb'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with threshold 3
  for:
  - notes
- id: setmgr
  source: '0xd50678f2763db502e9481f39315702aa7900198f'
  file: contracts/oracles/OndoAttestationOracle.sol
  line: 162
  has: function setGmTokenManager(IGMTokenManager _gmTokenManager) external onlyOwner
  says: the owner can point the oracle at another token manager
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-d6049430, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ondo attestation oracle proxy (code of 0xd50678f2): a GM token price is stored only when the
    quote''s ECDSA signer holds ATTESTATION_SIGNER_ROLE on token manager 0x2c15...5c8c, held by one account 0xff2d...c477
    without code; no ERC-1271. Live: 52 price updates in the 2,000 blocks before the block. The role admin (default
    admin 0x3715...34f1, 7,200 s delay contract) can grant a new key; the oracle''s owner, a 3-of-5 Safe, can also
    switch the token manager. If the signer takes real code, getPrice falls back to the sanity oracle while fresh.
    Re-rated LOW to INFORMATIONAL, PQ-17; project and whose empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: price stored only when ECDSA signer holds ATTESTATION_SIGNER_ROLE; one holder without code; live (52 updates); role admin can grant a new key"
  claims: "8dfb072dbb93dfa45ef5a9a319a82697b70badf10bb2f89bcb7d574103eb5586"
related: []
---

## What happens

This oracle stores Ondo GM token prices from quotes signed with ECDSA by a key that Ondo's token manager lists as attestation signer. If that account moves to real code, updates stop until the role goes to a new key; reads fall back to Ondo's on-chain oracle while it is fresh.

## Evidence

- The [verified code](https://etherscan.io/address/0xd50678f2763db502e9481f39315702aa7900198f#code) recovers each quote's signer with ECDSA and accepts it only if the token manager gives it the signer role.
- The path is in use: [this transaction](https://etherscan.io/tx/0xf653afe0d6b7893ff5de88f91c23f49b587921f3a84fa27e8a8f4e690064f812) stored new signed prices for several tokens.
- The [token manager](https://etherscan.io/address/0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c) lists one signer, an account with no code; the role's admin can grant the role to another key.

## Reviewer notes

### Mechanism

updatePrices (lines 105-125) checks for each quote that its expiration is newer than the stored one, then _verifyAttestation (lines 199-231): chain id, the allowed user id (set at the block), side BUY, expiration within one minute of now, quote value within the configured range; it builds the EIP-712 digest with the token manager's domain separator, recovers the signer with ECDSA.recover (line 227) and requires gmTokenManager.hasRole(ATTESTATION_SIGNER_ROLE, signer) (line 229). The sanity check against Ondo's on-chain oracle (lines 235-253) can also revert. Under EIP-8151 a signer whose account has real code recovers nothing and ECDSA.recover reverts, so no price can be stored. getPrice (lines 135-156) returns the sanity oracle's price when the attested one is stale. Rotation: the signer role's admin is the default admin role, held by 0x3715...34f1, a contract with a 7,200-second minimum delay; the manager has grantRole and revokeRole. The oracle's owner, a Safe 1.3.0 with threshold 3 of 5 owners, can also point the oracle at another token manager with setGmTokenManager (line 162), and its proxy admin can upgrade it. State at the block: live; 52 PriceUpdated events in the last 2,000 blocks, no pause flag in the code, all guards' settings are owner setters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyAttestation only calls ECDSA.recover (line 227) and hasRole (line 229).
- Ruled out: a dormant or closed path: a successful updatePrices transaction and 52 PriceUpdated events in the 2,000 blocks before the block; allowedUserId and proofConfig are set and only owner setters change them.
- Ruled out: a direct path: no owner or other function writes attestedPrices except updatePrices (line 117).
- Ruled out: who relies on getPrice: the dossier lists no dependents and the contract holds nothing; whose funds are at stake is not established.
- Ruled out: the real transaction's gas limit under EIP-8151 is a separate sender-gas-limits row of this address, not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
