---
id: proxy-67315d0c-rotate-signer-before-migrating
format: 2
title: Signed calls trust issuer and master keys that must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an issuer or master moves to real code; roles can then be reassigned.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92#code
  copies: 1
  admin: '0x16b5ba36420df0ea43b97b69b3bbac05c01ead65'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any issuer or master key with setRole, removeRole or setServiceOwner before moving that account
  to real code.
evidence_level: source
checks:
- id: deleg
  source: '0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92'
  file: Proxy.sol
  line: 40
  has: let result := delegatecall(gas(), _impl, ptr, calldatasize(), 0, 0)
  says: every call is delegated to the stored target
  for:
  - evidence-2
  - what
- id: tgt
  is: '0x2141dfa1C43c5869eb3853e4B8DC538a40852738'
  says: the stored target is the address whose code is cited
  call: '0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92'
  fn: target()(address)
  for:
  - evidence-2
  - what
- id: setowner
  source: '0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92'
  file: Proxy.sol
  line: 23
  has: function setTarget(address _target) public onlyOwner {
  says: the target is replaced by the owner
  for:
  - notes
- id: exec
  source: '0x2141dfa1c43c5869eb3853e4b8dc538a40852738'
  file: contracts/utils/TransactionRelayer.sol
  line: 97
  has: function executeByInvestorWithBlockLimit(
  says: the signed entry point
  for:
  - notes
- id: dl
  source: '0x2141dfa1c43c5869eb3853e4b8dc538a40852738'
  file: contracts/utils/TransactionRelayer.sol
  line: 108
  has: require(params[2] >= block.number, "Transaction too old");
  says: each call carries its own block deadline
  for:
  - notes
- id: ecrec
  source: '0x2141dfa1c43c5869eb3853e4b8dc538a40852738'
  file: contracts/utils/TransactionRelayer.sol
  line: 171
  has: address recovered = ecrecover(totalHash, sigV, sigR, sigS);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x2141dfa1c43c5869eb3853e4b8dc538a40852738'
  file: contracts/utils/TransactionRelayer.sol
  line: 174
  has: require(approverRole == ROLE_ISSUER || approverRole == ROLE_MASTER, 'Invalid signature');
  says: the recovered account must hold the issuer or master role
  for:
  - evidence-1
  - justification
  - what
- id: ts
  call: '0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0xD1Aeffc5A55AA09E6A29523499AE02C6221B2F39'
  says: the trust service that holds the roles
  for:
  - what
- id: mastrole
  call: '0xd1aeffc5a55aa09e6a29523499ae02c6221b2f39'
  fn: getRole(address)(uint8)
  args:
  - '0x16b5ba36420df0ea43b97b69b3bbac05c01ead65'
  is: '1'
  says: this account holds role 1, the master role
  for:
  - action
  - what
- id: mcode
  code: '0x16b5ba36420df0ea43b97b69b3bbac05c01ead65'
  is: empty
  says: the master account has no code
  for:
  - notes
- id: mnonce
  nonce: '0x16b5ba36420df0ea43b97b69b3bbac05c01ead65'
  is: 0
  says: the master account has sent no transaction
  for:
  - notes
- id: tstgt
  call: '0xd1aeffc5a55aa09e6a29523499ae02c6221b2f39'
  fn: target()(address)
  is: '0x4D4b985ECE3B96c7562fD5727B5c15EF648Cb2A1'
  says: the trust service runs the cited code
  for:
  - notes
- id: setrole
  source: '0x4d4b985ece3b96c7562fd5727b5c15ef648cb2a1'
  file: /contracts/trust/TrustService.sol
  line: 194
  has: function setRole(address _address, uint8 _role) public override onlyMasterOrIssuerOrTransferAgent onlySameRole(_role)
  says: roles are set by the master, issuers or transfer agents within their own role
  for:
  - action
  - justification
- id: remove
  source: '0x4d4b985ece3b96c7562fd5727b5c15ef648cb2a1'
  file: /contracts/trust/TrustService.sol
  line: 208
  has: function removeRole(address _address) public override onlyMasterOrIssuerOrTransferAgent onlySameRoleForAddress(_address)
  says: a role can be removed
  for:
  - action
  - justification
- id: newowner
  source: '0x4d4b985ece3b96c7562fd5727b5c15ef648cb2a1'
  file: /contracts/trust/TrustService.sol
  line: 163
  has: function setServiceOwner(address _address) public override onlyMaster returns (bool) {
  says: the master role is handed to another address by the master
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a proxy forwarding to a target that accepts a signed call only from an ecrecover
    result holding the issuer or master role; the refuter could not refute it (the target''s source is not readable
    to it).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover (TransactionRelayer.sol:171) then issuer/master role require (:174); master 0x16b5 holds role 1, no code; setRole/removeRole/setServiceOwner read; only a per-call deadline (:108) guards it"
  claims: "13236a942cce79a81e0df4ed294d4bab4ea76bbc6616e1ac1e35c7a72a8da70f"
related: []
---

## What happens

This contract forwards every call to its target, which runs a signed call after recovering the signer with ecrecover. The call runs only if the recovered account holds the issuer or master role in the trust service. An account that takes real code recovers as nothing and stops being accepted.

## Evidence

- [The signed function](https://etherscan.io/address/0x2141dfa1c43c5869eb3853e4b8dc538a40852738#code) recovers the signer with ecrecover and requires the issuer or master role.
- [The proxy](https://etherscan.io/address/0x67315d0cc74ecc6e8a4c7a83d83df054146f3e92#code) delegates every call to the stored target.

## Reviewer notes

### Mechanism

deleg and tgt: the contract delegates calls to the target at the address tgt reads; setowner shows who can change it. exec shows the signed entry and dl its per-call block deadline. ecrec and role: the recovered account is read against the trust service role and nothing else. ts: the trust service address. mastrole, mcode and mnonce: the master account holds the master role, has no code and has sent nothing. setrole, remove, newowner: roles can be reassigned.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: ecrec and role show the recovered account is compared with its role directly, with no other branch.
- Ruled out: Who holds the issuer role was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
