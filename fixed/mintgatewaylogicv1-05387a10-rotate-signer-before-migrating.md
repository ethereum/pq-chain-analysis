---
id: mintgatewaylogicv1-05387a10-rotate-signer-before-migrating
format: 2
title: Mint signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting once its account has real code; the key can be replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05387a10bb3ef789b6c2a9ce2d6c21d5a8c6b1aa'
  name: MintGatewayLogicV1
  code: verified
  code_url: https://etherscan.io/address/0x4a144820a415bdfa0030937608743cae1d392029#code
  proxy_of: '0x4a144820a415bdfa0030937608743cae1d392029'
  copies: 5
  family: 6154fd78df3ef2dfbec3dbfecf180fc6
  upgradeable: 'yes'
  admin: '0xfc3df9ad8665d584d26ba62ecf961b30ff09bfb5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint authority with updateMintAuthority before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: contract MintGatewayLogicV1 is
  says: the implementation's contract declaration
  line: 1093
  for:
  - name
- id: impl
  storage: '0x05387a10bb3ef789b6c2a9ce2d6c21d5a8c6b1aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004a144820a415bdfa0030937608743cae1d392029'
  says: the proxy's implementation slot holds the implementation
  for:
  - proxy_of
- id: admin
  storage: '0x05387a10bb3ef789b6c2a9ce2d6c21d5a8c6b1aa'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000fc3df9ad8665d584d26ba62ecf961b30ff09bfb5'
  says: the proxy's admin slot
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0x05387a10bb3ef789b6c2a9ce2d6c21d5a8c6b1aa'
  file: MintGatewayProxy.sol
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can upgrade
  line: 313
  for:
  - upgradeable
- id: mint-hdr
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: function mint(
  says: the signed entry function
  line: 1241
  for:
  - what
- id: mint-verify
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: if (!verifySignature(sigHash, _sig)) {
  says: mint calls verifySignature
  line: 1258
  for:
  - what
- id: mint-fn
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: status[sigHash] = true;
  says: the whole mint function
  lines:
  - 1241
  - 1301
  for:
  - notes
- id: verify-hdr
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: function verifySignature(bytes32 _sigHash, bytes memory _sig)
  says: the check function
  line: 1381
  for:
  - evidence-1
- id: verify
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: return mintAuthority == ECDSA.recover(_sigHash, _sig);
  says: the stored mint authority is compared with the recovered address
  line: 1386
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: return ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  lines:
  - 126
  - 165
  for:
  - what
- id: setter-hdr
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: function updateMintAuthority(address _nextMintAuthority)
  says: the setter
  line: 1180
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x4a144820a415bdfa0030937608743cae1d392029'
  file: MintGatewayLogicV1.sol
  has: msg.sender == mintAuthority || msg.sender == owner(),
  says: the modifier admits the mint authority or the owner
  line: 1120
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authority
  call: '0x05387a10bb3ef789b6c2a9ce2d6c21d5a8c6b1aa'
  fn: mintAuthority()(address)
  is: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  says: the stored mint authority
  for:
  - action
  - what
- id: ma-code
  code: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  is: empty
  says: the mint authority holds no code
  for:
  - what
- id: ma-nonce
  nonce: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  is: 264
  says: the mint authority has sent 264 transactions
  for:
  - what
- id: owner
  call: '0x05387a10bb3ef789b6c2a9ce2d6c21d5a8c6b1aa'
  fn: owner()(address)
  is: '0xfe43c3a01102eda295333f5ad6cc747f03314fdb'
  says: the owner address
  for:
  - notes
- id: owner-code
  code: '0xfe43c3a01102eda295333f5ad6cc747f03314fdb'
  is: contract
  says: the owner holds code
  for:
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
- who: r-0x05387a10, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored key stop counting once its account has real code;
    the key can be replaced first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: mint calls verifySignature (lines 1258, 1386) comparing the stored mintAuthority with ecrecover; the authority 0x7f64\u2026 has no code and nonce 264; updateMintAuthority is gated by onlyOwnerOrMintAuthority (1120, 1180). Spent-hash and token-mint guards are stated as open questions of a candidate (rule 6)."
  claims: "5b44f65d39af53e74284bee22b5b6bbd29b4ed79f89393ab3eece3bad5b67e8b"
related: []
---

## What happens

mint accepts a signature when the recovered address equals the stored mint authority. That address has no code and has sent 264 transactions. updateMintAuthority replaces it; the mint authority or the owner can call it.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4a144820a415bdfa0030937608743cae1d392029#code) compares the stored mint authority with the address ECDSA recovers.
- [updateMintAuthority](https://etherscan.io/address/0x4a144820a415bdfa0030937608743cae1d392029#code) has a modifier admitting the mint authority or the owner.

## Reviewer notes

### Mechanism

mint-verify shows mint calling verifySignature; verify shows the stored mint authority compared with the recovered address; ecdsa-lib shows the recovery is ecrecover; guard and setter-hdr show who can call the setter; authority, ma-code, ma-nonce read the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: mint-fn reads the whole mint function: its guards are the spent-hash check and the signature check; whether a hash is spent depends on caller input and is not read (Questions).

### Questions

- Whether a given signature hash is already spent (caller input) and what guards the token's own mint function are not read here.
- How the owner (an address with code) would reach updateMintAuthority is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
