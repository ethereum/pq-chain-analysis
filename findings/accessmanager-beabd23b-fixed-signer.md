---
id: accessmanager-beabd23b-fixed-signer
format: 2
title: Access grants stop if the fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the access and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  name: AccessManager
  code: verified
  code_url: https://etherscan.io/address/0xbeabd23b7e4899696dff26556c38b7394e27b8d6#code
  copies: 4
  family: ebd442bbb0d2c9a706c1bdd03e3ce35d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code while access grants are wanted, or deploy a new access
  manager first.
evidence_level: source
checks:
- id: grant
  source: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  file: src/AccessManager.sol
  lines:
  - 61
  - 65
  has: _walletsWithAccess[geoVersion][msg.sender] = true;
  says: grantAccess records the caller as having access only after the signature check passes
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  file: src/SigningTools.sol
  lines:
  - 26
  - 28
  has: return (recoveredAddress == EXPECTED_SIGNER);
  says: the signature is recovered with ECDSA and must equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  file: src/SigningTools.sol
  line: 9
  has: address constant public EXPECTED_SIGNER = 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa;
  says: the signer is a constant compiled into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerbytes
  bytecode: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  has: 1234519dca2ef23207e1ca7fd70b96f281893baa
  says: the deployed runtime code holds the signer address as a constant
  for:
  - action
  - evidence-1
  - what
- id: noproxy
  storage: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: this is not an upgradeable proxy'
  for:
  - action
  - evidence-1
  - what
- id: nocode
  code: '0x1234519dca2ef23207e1ca7fd70b96f281893baa'
  is: empty
  says: the signing key's account has no code at the block, so the signature path works today
  for:
  - justification
- id: inuse
  call: '0x91467cf5df80251cd2a7382e2b767d8ba0b421cc'
  fn: accessManager()(address)
  is: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  says: the exchange configuration names this contract as its access manager
  for:
  - evidence-2
  - whose
- id: setter
  selector: '0x91467cf5df80251cd2a7382e2b767d8ba0b421cc'
  fn: setAccessManager(address)
  says: the exchange configuration has a setAccessManager function
  for:
  - action
  - evidence-2
- id: cfgowner
  call: '0x91467cf5df80251cd2a7382e2b767d8ba0b421cc'
  fn: owner()(address)
  is: '0x1a4dde15c7fdd2363027d859f7ea6274bf15e5f8'
  says: the exchange configuration's owner is the DAO this contract names
  for:
  - evidence-2
- id: dao
  call: '0xbeabd23b7e4899696dff26556c38b7394e27b8d6'
  fn: dao()(address)
  is: '0x1a4dde15c7fdd2363027d859f7ea6274bf15e5f8'
  says: this contract names the DAO 0x1a4d...e5f8
  for:
  - evidence-2
- id: "who-sends"
  source: "0xbeabd23b7e4899696dff26556c38b7394e27b8d6"
  file: "src/AccessManager.sol"
  line: 63
  has: "require( _verifyAccess(msg.sender, signature), \"Incorrect AccessManager.grantAccess signatory\" );"
  says: "grantAccess acts for its sender: the user sends it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-beabd23b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AccessManager (verified): grantAccess needs a signature recovered to the constant EXPECTED_SIGNER
    0x1234...3bAa (no code, nonce 0); the DAO exchange''s configuration names this contract as its access manager
    and only the DAO can replace it. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed;
    no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AccessManager (verified): grantAccess needs a signature recovered to the constant EXPECTED_SIGNER 0x1234...3bAa (no code, nonce 0); the DAO exchange's configuration names this contract as its acces..."
  claims: "ead37b51c66071d14f01f43afe1054f73ea29341c0ff52c272256396d6c9722e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users hold the key's signature and lose the access; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "fc24b8ffaf710d2d2991f8464c6068a54547745fe4854dec7cab612f2c262e18"
related: []
---

## What happens

This access manager records a wallet as allowed only with an ECDSA signature by one signing key written into its code. If that key's account takes real code, new wallets can no longer be granted access. Users cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [grantAccess](https://etherscan.io/address/0xbeabd23b7e4899696dff26556c38b7394e27b8d6#code) requires a signature that recovers to the constant EXPECTED_SIGNER, which no function can change.
- The [exchange configuration](https://etherscan.io/address/0x91467cf5df80251cd2a7382e2b767d8ba0b421cc) names this contract as its access manager, and has a setAccessManager function.

## Reviewer notes

### Mechanism

grantAccess (AccessManager.sol, lines 61-68) calls _verifyAccess, which hashes the chain id, geoVersion and the caller and passes the hash to SigningTools._verifySignature (lines 13-29). That recovers the signer with OpenZeppelin ECDSA.recover and compares it with the constant EXPECTED_SIGNER 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa. On a match the caller is recorded as having access for the current geoVersion. The contract has no setter for the signer and is not a proxy; the only way to change the rule is for the exchange configuration (owned by the DAO 0x1a4d...e5f8) to point at another access manager through setAccessManager. At block 26,438,999 the key's account has no code and nonce 0; geoVersion is 0. Amended text: users send the key's signature and lose the access when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature only compares the recovered address with the constant (SigningTools.sol lines 26-28).
- Ruled out: a direct path to the same grant: grantAccess is the only function that writes the access mapping; excludedCountriesUpdated only increments geoVersion (lines 41-46).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: not in use: the exchange configuration's accessManager() returns this address at the block.
- Ruled out: the key already having code: the signer account has empty code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
