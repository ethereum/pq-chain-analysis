---
id: quadpassport-2e779749-rotate-signer-before-migrating
format: 2
title: Quadrata passport issuer keys must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Issuer signatures stop counting once an issuer account takes real code; governance can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e779749c40cc4ba1cab4c57ef84d90755cc017d'
  name: QuadPassport
  label: 'Quadrata Passport: QP Token'
  code: verified
  code_url: https://etherscan.io/address/0x9edf97771f7b2ecbc92dab5574d586fc98ebd069#code
  proxy_of: '0x9edf97771f7b2ecbc92dab5574d586fc98ebd069'
  copies: 3
  family: b7baafe0517811794534f1c4466a4e13
  upgradeable: 'yes'
value:
  usd: 1065
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the governance role replace an issuer's key with addIssuer and deleteIssuer before that issuer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9edf97771f7b2ecbc92dab5574d586fc98ebd069'
  file: contracts/QuadPassport.sol
  line: 201
  has: address issuer = ECDSAUpgradeable.recover(signedMsg, _sigIssuer);
  says: the issuer is recovered from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x9edf97771f7b2ecbc92dab5574d586fc98ebd069'
  file: contracts/QuadPassport.sol
  line: 203
  has: hasRole(ISSUER_ROLE, issuer)
  says: the recovered address must hold the issuer role in governance
  for:
  - evidence-1
  - justification
  - what
- id: impl-slot
  storage: '0x2e779749c40cc4ba1cab4c57ef84d90755cc017d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009edf97771f7b2ecbc92dab5574d586fc98ebd069'
  says: the passport proxy runs the implementation whose source is cited
  for:
  - what
- id: gov-slot
  storage: '0xbfa59a31b379a62304327386bc2b03096d7695b3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007d20929bdb3250c96dbf6f9317e549312eddcf52'
  says: the governance proxy runs the implementation whose source is cited
  for:
  - what
- id: add-issuer
  source: '0x7d20929bdb3250c96dbf6f9317e549312eddcf52'
  file: contracts/QuadGovernance.sol
  lines:
  - 180
  - 181
  has: function addIssuer(address _issuer, address _treasury) override external {
  says: addIssuer needs the governance role
  for:
  - action
  - evidence-2
  - justification
- id: delete-issuer
  source: '0x7d20929bdb3250c96dbf6f9317e549312eddcf52'
  file: contracts/QuadGovernance.sol
  lines:
  - 208
  - 209
  has: function deleteIssuer(address _issuer) override external {
  says: deleteIssuer needs the governance role and revokes the issuer role
  for:
  - action
  - evidence-2
  - justification
- id: role-admin
  call: '0xbfa59a31b379a62304327386bc2b03096d7695b3'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122'
  is: '0x71840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1'
  says: the admin of the issuer role is the governance role
  for:
  - action
  - justification
- id: issuer-a-eoa
  code: '0x7256a9ee71fffc02a92cabbf950ea6e27f71bbf5'
  is: empty
  says: the first active issuer is a plain account
  for:
  - what
- id: issuer-b-eoa
  code: '0xaa0a9bea892e11c5f5e7786b510f4a78d23c2682'
  is: empty
  says: the second active issuer is a plain account
  for:
  - what
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e779749c40cc4ba1cab4c57ef84d90755cc017d'
  is: '590227022668485895'
  says: the passport holds 0.5902 ETH at the block
  for:
  - what
- id: bal-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e779749c40cc4ba1cab4c57ef84d90755cc017d'
  at: 22386490
  is: '590227022668485895'
  says: 'the same balance at block 22,386,490: no fee has arrived since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e779749, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card never says the passport is idle (no ETH balance change since block 22,386,490,
    last traced recovery 22,386,489, 0 transactions in 90 days); add the sentence with the balance checks bal-then
    and bal-now (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Quadrata passport issuer keys must rotate before moving to real code. Quadrata''s passport sets a
    user''s attributes only on an issuer''s valid ECDSA signature. The signer must hold the issuer role in the governance
    contract. An issuer that moves to real code stops counting; an EIP-7702 delegation keeps working. Its ETH is
    unchanged since block 22.4M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _setAttributesVerify recovers issuer with ECDSA and requires ISSUER_ROLE (QuadPassport.sol:201,203); no ERC-1271; governance add/deleteIssuer rotate; checks ok."
  claims: "180ae00be25dfdd5d14e4d03992fbb0e54319f135ddc26fcd75160593fd27fde"
related: []
---

## What happens

Quadrata's passport sets a user's attributes only on an issuer's valid ECDSA signature. The signer must hold the issuer role in the governance contract. An issuer that moves to real code stops counting; an EIP-7702 delegation keeps working. Its ETH is unchanged since block 22.4M.

## Evidence

- [_setAttributesVerify](https://etherscan.io/address/0x9edf97771f7b2ecbc92dab5574d586fc98ebd069#code) recovers the issuer with ECDSA and requires the issuer role.
- [addIssuer and deleteIssuer](https://etherscan.io/address/0x7d20929bdb3250c96dbf6f9317e549312eddcf52#code) in the governance contract grant and revoke that role.

## Reviewer notes

### Mechanism

setAttributes, setAttributesBulk and setAttributesIssuer all call _setAttributesVerify (QuadPassport.sol, lines 172-205). It hashes the attribute request and recovers the issuer with ECDSAUpgradeable.recover (OpenZeppelin 4.8.0). It requires that address to hold ISSUER_ROLE in the governance contract. There is no ERC-1271 path. Under EIP-8151 the recovery of an account with real code returns nothing, so that issuer's signatures revert. The governance contract's addIssuer and deleteIssuer need the GOVERNANCE_ROLE, which is also the admin of ISSUER_ROLE. At the block two issuers are active (both plain accounts with ISSUER_ROLE). Nobody called the passport in the 90 days before the block and the dossier's last recovery is from April 2025, so the issuers' use is not shown by a check.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the user's own signature (setAttributes, 'Welcome to Quadrata' message): an account with real code could not sign it, but setAttributesIssuer lets the issuer set the same attributes without it, so no act is lost.
- Ruled out: who holds GOVERNANCE_ROLE at the block: only event logs show it; the card does not name the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132. Holds.
