---
id: roles-b5bd6d8e-signed-shortcut-lost
format: 2
title: Roles modules with real code lose the ECDSA-signed relayed call
status: confirmed
severity: INFORMATIONAL
justification: A module that moves to real code loses only the signed relay; it can still call directly or sign
  by ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5bd6d8e9b92203b94bc5b44189490b92de6793d'
  name: Roles
  code: verified
  code_url: https://etherscan.io/address/0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f#code
  proxy_of: '0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f'
  copies: 492
  family: d5275e6a2bfc9c48117ae1b93557c55c
  admin: '0x77357d46816f10b0dac4c2bb775c7b2b2c580707'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have any module that moves its account to real code call the modifier directly or sign through ERC-1271.
evidence_level: source
checks:
- id: ecdsa
  source: '0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f'
  file: '@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol'
  line: 64
  has: return (hash, ecrecover(hash, v, r, s));
  says: a signature with non-zero v is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f'
  file: '@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol'
  lines:
  - 50
  - 61
  has: _isValidContractSignature(signer, hash, data[start:end])
  says: with v zero, the signer named in r is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f'
  file: '@gnosis.pm/zodiac/contracts/core/Modifier.sol'
  lines:
  - 78
  - 84
  has: if (modules[msg.sender] == address(0)) {
  says: a caller that is an enabled module passes without any signature; only other callers need a module's signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorize
  source: '0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f'
  file: contracts/PermissionChecker.sol
  lines:
  - 21
  - 37
  has: if (!role.members[sentOrSignedByModule()]) {
  says: the transaction runs only for a module that called or signed and holds the role
  for:
  - what
- id: modules
  call: '0xb5bd6d8e9b92203b94bc5b44189490b92de6793d'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0x35bbca8c4bb81da5af18c00d46015de280185f60'
  - '0x0000000000000000000000000000000000000001'
  says: the modifier has exactly one enabled module
  for:
  - what
- id: modsafe
  call: '0x35bbca8c4bb81da5af18c00d46015de280185f60'
  fn: VERSION()(string)
  is: 1.4.1
  says: the one module is a Safe 1.4.1, a contract without its own ECDSA key
  for:
  - what
- id: owner
  call: '0xb5bd6d8e9b92203b94bc5b44189490b92de6793d'
  fn: owner()(address)
  is: '0x77357d46816f10b0dac4c2bb775c7b2b2c580707'
  says: the owner that can enable modules is this Safe
  for:
  - notes
- id: assign
  source: '0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f'
  file: contracts/Roles.sol
  lines:
  - 69
  - 86
  has: enableModule(module);
  says: the owner enables a module when it assigns it a role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5bd6d8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Zodiac Roles clone: an enabled module passes by direct call with no signature, so a module whose
    account takes real code loses only the ECDSA-signed relayed call: moved to signed-shortcut-lost, INFORMATIONAL
    under PQ-19 (was LOW, PQ-17). The one module today is a Safe; the owner Safe can add more. Refuter agreed; no
    reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: moduleOnly (Modifier.sol:78-97) skips signatures for an enabled module caller; moduleTxSignedBy ecrecovers at line 64 and uses ERC-1271 when v==0 (lines 50-61); node reads match"
  claims: "0d4a6c22c700e42291455133f0d951f1959c7c300f4c232358561f5429083314"
related: []
---

## What happens

This Roles modifier runs transactions for its enabled modules, called by the module or relayed with its signature. A module whose account takes real code loses the ECDSA-signed route; direct calls and ERC-1271 signatures keep working. Its one module today is a Safe, which has no ECDSA key.

## Evidence

- [moduleTxSignedBy](https://etherscan.io/address/0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f#code) recovers a trailing ECDSA signature, or asks a signer with code through ERC-1271 when v is zero.
- [moduleOnly](https://etherscan.io/address/0x732b9e9f259fba6f65a1a012dc89c20872ffbd2f#code) checks the signature only when the caller is not itself an enabled module.

## Reviewer notes

### Mechanism

The address is a clone of Zodiac Roles. execTransactionWithRole and execTransactionFromModule call _authorize (PermissionChecker.sol line 27), guarded by moduleOnly (Modifier.sol lines 78-97): when msg.sender is an enabled module, no signature is read; otherwise moduleTxSignedBy (SignatureChecker.sol lines 14-66) takes the trailing salt and signature. With v == 0 it calls isValidSignature(bytes32,bytes) on the address in r and requires the ERC-1271 magic value (lines 50-61, 113-135); otherwise it returns ecrecover of the EIP-712 module-tx hash (line 64). The recovered address must be an enabled module, and _authorize then checks its role membership through sentOrSignedByModule (line 35). Under EIP-8151 an EOA module that moves to real code is no longer returned by ecrecover, so only the relayed ECDSA route is lost. At the block the module list holds one entry, 0x35bbca8c4bb81da5af18c00d46015de280185f60, a Safe 1.4.1 proxy (threshold 1), which cannot produce an ECDSA signature anyway and uses ERC-1271. The owner, a Safe at 0x77357d46816f10b0dac4c2bb775c7b2b2c580707, can enable further modules through assignRoles (Roles.sol lines 69-86); an EOA module added later is in the case above.

### Checks

- Header facts: this address alone, at block 26,438,999; 492 addresses run this code.
- Ruled out: a stored signer key that must be rotated before migrating (the row's old claim): the recovered address is only matched against enabled modules, and an enabled module can always call directly (Modifier.sol line 79), so nothing is refused that the module cannot do another way.
- Ruled out: a gas amount fixed for the recovery: the recovery is Solidity's ecrecover with all gas forwarded (SignatureChecker.sol line 64).
- Ruled out: an unused implementation: this address is an initialized clone with its own owner, avatar and module at the block.
- Ruled out: an ERC-1271 gap: signers with code are asked through isValidSignature(bytes32,bytes) with the full signature bytes (lines 127-135).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
