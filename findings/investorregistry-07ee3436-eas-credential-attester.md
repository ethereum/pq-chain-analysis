---
id: investorregistry-07ee3436-eas-credential-attester
format: 2
title: Investor credentials rest on attester keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: A forged attester key issues any investor a credential; one Safe admin decides who the attesters are.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  name: "InvestorRegistry"
  project: libre
  label:
  code: verified
  code_url: https://etherscan.io/address/0x07ee3436a5413076de15bcba3e76a840dff4344a#code
  proxy_of: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Plan to issue investor credentials from post-quantum keys; rotating attester keys does not remove this exposure.
evidence_level: source
checks:
- id: set-credential
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  line: 157
  has: "if (!_roleRegistry().hasRole(ATTESTER_ROLE, msg.sender)) {"
  says: "only an attester-role holder may set a credential"
  for: [what, evidence-1]
- id: attest
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  line: 181
  has: "bytes32 credentialId = ivrs.eas.attest(attestationRequest);"
  says: "the credential is written into EAS as an attestation"
  for: [what, evidence-1]
- id: check
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  line: 412
  has: "if (!eas.isAttestationValid(credentialUid)) {"
  says: "checks require that attestation to be valid"
  for: [what, evidence-2]
- id: team
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  line: 33
  has: "* @author Libre"
  says: "the source names Libre"
  for: [project]
- id: role-registry
  storage: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  slot: "0x5a84e274199d81bb7497e94f6b60cc9eba947b73ccf3412997ff6bcdecf19d00"
  is: "0x00000000000000000000000050c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  says: "the role registry this contract asks"
  for: [notes]
- id: attester-admin
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the attester role is administered by the default admin role"
  for: [justification, action, notes]
- id: admin-safe
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"]
  is: true
  says: "one Safe holds the default admin role, which grants and revokes attesters"
  for: [justification, action, notes]
- id: admin-is-contract
  code: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  is: "contract"
  says: "that admin is a contract (a Safe proxy)"
  for: [justification, action, notes]
- id: attester-1
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9", "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"]
  is: true
  says: "this account holds the attester role at the block"
  for: [justification, action, notes]
- id: attester-2
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9", "0xf500f75505b87f8ac3062363d1bc0234a95a368c"]
  is: true
  says: "this account holds the attester role at the block"
  for: [justification, action, notes]
- id: attester-3
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9", "0x70cae3e5fad214de819713e2e9151a8a36cd314c"]
  is: true
  says: "this account holds the attester role at the block"
  for: [justification, action, notes]
- id: revoke
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  lines: [198, 200]
  has: "revokeCredential(bytes32 _investorId, bytes32[] calldata _instrumentIds)"
  says: "an attester can also revoke a stored credential"
  for: [what]
- id: replace
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  lines: [181, 182]
  has: "_setBytes(_instrumentAccess.investorId, CREDENTIAL_ID, credentialId);"
  says: "setting a credential replaces the stored credential id"
  for: [what]
- id: gate-view
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  lines: [382, 383]
  has: "public view"
  says: "the credential check is a read-only view"
  for: [what, notes]
- id: no-wallet-reg
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasAccess(address,bytes4,address,bytes32)(bool)"
  args: ["0x07ee3436a5413076de15bcba3e76a840dff4344a", "0x02c6252b", "0xf500f75505b87f8ac3062363d1bc0234a95a368c", "0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9"]
  is: false
  says: "the role registry denies this attester-role holder access to addWallet on this contract"
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "18e78487259d0ec2a0102b55918c4220698ebee2a8b71f22cfce5642c02d23f1"
related: []
---

## What happens

This registry writes an investor's credential into the Ethereum Attestation Service when an attester-role account asks, and fund books check it before shares move. A forged attester key can issue, replace or revoke any credential, which only passes a compliance gate on the holder's own account.

## Evidence

- [setCredential](https://etherscan.io/address/0x07ee3436a5413076de15bcba3e76a840dff4344a#code) lets only the attester role write a credential, as an EAS attestation.
- [_verifyCredentialForInstrument](https://etherscan.io/address/0x07ee3436a5413076de15bcba3e76a840dff4344a#code) requires that attestation to be valid when credentials are checked.

## Reviewer notes

### Mechanism

setCredential (InvestorRegistry.sol line 157) requires ATTESTER_ROLE in the role registry, then calls eas.attest (line 181); the registry itself is the EAS attester. Setting a credential replaces the stored credential id (line 182), and revokeCredential (line 198) is attester-only, so a forged key can also block an investor's gated actions until an honest attester re-issues. The credential checks are read-only views (line 382); a forged key cannot register wallets, because the role registry denies addWallet to the attester role at the block. checkCredentialInstrument and its cross-chain variant call _verifyCredentialForInstrument, which requires eas.isAttestationValid (line 412), no revocation and an unexpired credential. Fund books and tokens call these views, and their cards record that shares still move by the caller's own signature, allowance or order. The attester role's keys are ECDSA accounts; forging one issues a credential to any investor id. The role registry's default admin, one Safe, grants and revokes the attester role (getRoleAdmin is the default admin role); three accounts hold it at the block. Rated LOW: one known operator changes who may attest.

### Checks

- eth_getCode at block 26,639,000: 195 bytes
- EIP-1967 implementation slot at block 26,639,000: 0x8934ed8ff36dcebaca47df544e9142fbc812db8c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,639,000: no answer
- the verified source of 0x8934ed8ff36dcebaca47df544e9142fbc812db8c can upgrade: _authorizeUpgrade in LibreUUPSUpgradeable does not always revert
- Sourcify/Blockscout/Routescan for 0x07ee3436a5413076de15bcba3e76a840dff4344a: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x8934ed8ff36dcebaca47df544e9142fbc812db8c: verified, name InvestorRegistry
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- hasAccess on the role registry at block 26,639,000 for the addWallet selector (0x02c6252b) against each of the three attester-role holders: false for all three

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact answered and confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM) at block 26639000: a forged key issues, replaces or revokes any credential, which only passes the compliance gate; the credentialed-investor question closed as not needed for the claims.
