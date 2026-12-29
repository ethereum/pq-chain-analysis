---
id: issuetoken-487e0871-rotate-signer-before-migrating
format: 2
title: Whitelisting signed by a registrar recovers the signer with ecrecover
status: candidate
severity: INFORMATIONAL
justification: The recovered address is compared with the controller's Registrar entities; the controller lists
  none at the block.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0x487e087179babe8699bdf30f71ae9e5efb3f2f23#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  line: 146
  has: contract IssueToken is ERC20
  says: the contract declaration
  for:
  - name
- id: hdr
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  line: 865
  has: function whitelistUserWithRegKey(
  says: the signed entry's header
  for:
  - evidence-1
  - what
- id: recover-call
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  line: 895
  has: recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
  says: the entry recovers the signer of the registrar's signed message
  for:
  - what
- id: ecrecover
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  line: 929
  has: return ecrecover(hash, v, r, s);
  says: the internal recovery returns the ecrecover result
  for:
  - what
- id: compare
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  lines:
  - 899
  - 903
  has: KECCAK_THIRD_PARTY_REGISTRAR, recoveredSigner,
  says: the recovered address is passed to the controller's double-entity check for Registrar and ThirdPartyRegistrar
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  line: 904
  has: revert NotRegistrar();
  says: the entry reverts when that check fails
  for:
  - what
- id: reg-const
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/TreasuryConstants.sol
  line: 33
  has: keccak256(bytes("Registrar"))
  says: the Registrar entity type's hash
  for:
  - what
- id: tp-const
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/TreasuryConstants.sol
  line: 36
  has: keccak256(bytes("ThirdPartyRegistrar"))
  says: the ThirdPartyRegistrar entity type's hash
  for:
  - notes
- id: ctlhdr
  source: '0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
  file: contracts/Controller.sol
  line: 697
  has: function getAllOfficialEntities(
  says: the controller's list function
  for:
  - evidence-2
  - what
- id: add-hdr
  source: '0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
  file: contracts/Controller.sol
  line: 479
  has: function addOfficialEntity(
  says: the controller's add function
  for:
  - notes
- id: add-guard
  source: '0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
  file: contracts/Controller.sol
  line: 496
  has: if (!isOfclSC && !isOfficialEntityFast(KECCAK_SUPER_ADMIN, msg.sender)) revert OnlySuper();
  says: the guard line on a regular entity type
  for:
  - notes
- id: regs
  call: '0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
  fn: getAllOfficialEntities(string,bool)((string,string,address,uint256,uint256,bool,uint256)[])
  args:
  - Registrar
  - 'true'
  is: []
  says: no Registrar entity, inactive ones included
  for:
  - evidence-2
  - justification
  - what
- id: tpregs
  call: '0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
  fn: getAllOfficialEntities(string,bool)((string,string,address,uint256,uint256,bool,uint256)[])
  args:
  - ThirdPartyRegistrar
  - 'true'
  is: []
  says: no ThirdPartyRegistrar entity, inactive ones included
  for:
  - evidence-2
  - justification
  - what
- id: ctl-decl
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/ExecutivePeerTreasury.sol
  line: 75
  has: address public immutable peerTreasuryController;
  says: the declaration of the controller getter
  for:
  - what
- id: ctl-link
  call: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  fn: peerTreasuryController()(address)
  is: '0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
  says: this contract's controller is that address
  for:
  - evidence-2
  - what
- id: sc-const
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/TreasuryConstants.sol
  line: 27
  has: keccak256(bytes("SmartContract"))
  says: the SmartContract entity type's hash
  for:
  - what
- id: aw-hdr
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  line: 767
  has: function addWhitelistedUsers(WhitelistEntry[] calldata entries) external {
  says: the header of addWhitelistedUsers; its parameter list carries no signature
  for:
  - what
- id: aw-body
  source: '0x487e087179babe8699bdf30f71ae9e5efb3f2f23'
  file: contracts/IssueToken.sol
  lines:
  - 767
  - 791
  has: KECCAK_SMART_CONTRACT, msg.sender,
  says: the whole function checks the caller is a Registrar or SmartContract entity, then whitelists users; no signature,
    no recovery call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x487e0871, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address is compared with the controller''s Registrar entities;
    the controller lists none at the block. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 865/895/899-904/929 show the signed entry recovering via ecrecover and reverting unless the signer is a Registrar or ThirdPartyRegistrar; regs/tpregs read both lists empty at the block via the controller named by ctl-link; the addWhitelistedUsers sentence matches source lines 767-791 (Registrar or SmartContract caller, no signature)."
  claims: "4241d2ae5b3ae9dc5bba71b00efe2ef90b51353bfdc3391d191fc328125d7e55"
related: []
---

## What happens

whitelistUserWithRegKey recovers a signature with ecrecover and reverts unless it matches a registrar entity. The controller this contract reads lists no Registrar and no ThirdPartyRegistrar entity. addWhitelistedUsers lets a Registrar or a registered SmartContract whitelist users with no signature.

## Evidence

- [whitelistUserWithRegKey](https://etherscan.io/address/0x487e087179babe8699bdf30f71ae9e5efb3f2f23#code) checks the recovered address against the controller's Registrar and ThirdPartyRegistrar entities.
- [getAllOfficialEntities](https://etherscan.io/address/0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84#code) returns an empty list for Registrar and for ThirdPartyRegistrar at the block.

## Reviewer notes

### Mechanism

hdr is the signed entry; recover-call passes the signature to the internal recovery, which returns ecrecover's result (ecrecover). compare and revert show the recovered address is checked against the controller's Registrar and ThirdPartyRegistrar entities (reg-const, tp-const name them). The controller's add function (add-hdr) has the guard in add-guard; its reach is a question. ctlhdr, regs and tpregs read the lists as empty at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No registrar address exists at the block to read code or nonce of: regs and tpregs return empty lists.

### Questions

- Who holds a SuperAdmin or SmartContract entity in the controller (the accounts add-guard lets add a Registrar) was not read here.
- Whether the signed whitelist path does anything a Registrar with code cannot do through addWhitelistedUsers is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132: gating is dormant (both entity lists empty) and sound; who can add a
  Registrar touches Controller.sol's entity-management logic, out of this task's scope, left open. Holds.
