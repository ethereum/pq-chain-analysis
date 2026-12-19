---
id: diamond-f2d305df-rotate-signer-before-migrating
format: 2
title: Bridge members must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a member's account takes real code, and a signed majority can replace that member
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2d305df14445a0609a44844edc657abadd13473'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0xf2d305df14445a0609a44844edc657abadd13473#code
  copies: 1
  upgradeable: 'yes'
value:
  usd: 2728
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace a member through a majority-signed governance change before that member's account moves to real
  code.
evidence_level: source
checks:
- id: mp-recover
  source: '0x0af787570e111041d4f76cb15932b9434d6384d2'
  file: contracts/Governable.sol
  line: 27
  has: address signer = ECDSA.recover(_ethHash, _signatures[i]);
  says: each member signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: mp-majority
  source: '0x0af787570e111041d4f76cb15932b9434d6384d2'
  file: contracts/Governable.sol
  line: 21
  has: _signatures.length <= (members / 2)
  says: more than half of the members must sign
  for:
  - evidence-1
  - justification
  - what
- id: mp-ismember
  source: '0x0af787570e111041d4f76cb15932b9434d6384d2'
  file: contracts/Governable.sol
  line: 29
  has: if (!gs.isMember(signer)) {
  says: the recovered address must be a stored member
  for:
  - evidence-1
  - what
- id: mp-deliver
  source: '0x0af787570e111041d4f76cb15932b9434d6384d2'
  file: contracts/facets/MPProviderFacet.sol
  line: 68
  has: onlyConsensusHash(
  says: message delivery requires the members' signed majority
  for:
  - what
- id: cut-recover
  source: '0x96dd59a46079089971f98afa14ffe356fe4192d1'
  file: contracts/Governable.sol
  line: 16
  has: address signer = ECDSA.recover(_ethHash, _signatures[i]);
  says: the governance facet recovers each member signature with ECDSA
  for:
  - what
- id: cut-consensus
  source: '0x96dd59a46079089971f98afa14ffe356fe4192d1'
  file: contracts/facets/DiamondCutGovernableFacet.sol
  line: 26
  has: onlyConsensusNonce(computeDiamondCutMessage(_diamondCut, _init, _calldata), _signatures)
  says: diamondCut runs when a majority of members sign it
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: cut-delegate
  source: '0x96dd59a46079089971f98afa14ffe356fe4192d1'
  file: contracts/libraries/LibDiamond.sol
  line: 197
  has: _init.delegatecall(_calldata);
  says: diamondCut delegatecalls any init code, which can rewrite the member set
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: route-cut
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x41ea4fdb'
  is: '0x96DD59A46079089971f98AFa14Ffe356fE4192d1'
  says: the diamond routes diamondCut to the governed cut facet
  for:
  - action
  - evidence-3
  - upgradeable
- id: route-claim
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xbbd8ab03'
  is: '0x0af787570E111041d4F76cb15932B9434D6384D2'
  says: the diamond routes manualClaim to the message provider facet
  for:
  - evidence-1
  - what
- id: route-update
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x9b6af648'
  is: '0xE7901F1FC23080326d27A2e44631aCD6b93B50Fe'
  says: the diamond routes updateMember(address,bool,bytes[]) to a facet
  for:
  - action
- id: route-1271
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1626ba7e'
  is: '0x0000000000000000000000000000000000000000'
  says: the diamond has no isValidSignature function
  for:
  - what
- id: no1271-mp
  bytecode: '0x0af787570e111041d4f76cb15932b9434d6384d2'
  has: 1626ba7e
  absent: true
  says: the provider facet's code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-cut
  bytecode: '0x96dd59a46079089971f98afa14ffe356fe4192d1'
  has: 1626ba7e
  absent: true
  says: the cut facet's code holds no ERC-1271 selector
  for:
  - what
- id: count
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: membersCount()(uint256)
  is: '3'
  says: three members at the block
  for:
  - evidence-2
  - justification
  - what
- id: m0
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: memberAt(uint256)(address)
  args:
  - '0'
  is: '0x8464BCB0dEB7BaCc173b207E2e774C1669Deea40'
  says: member 0
  for:
  - evidence-2
- id: m1
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: memberAt(uint256)(address)
  args:
  - '1'
  is: '0x6e5575c580325CB6C49F64CC4f86f51B917B85f4'
  says: member 1
  for:
  - evidence-2
- id: m2
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: memberAt(uint256)(address)
  args:
  - '2'
  is: '0xc394c47aDa834720f8ACC11F50cE93827A2F6437'
  says: member 2
  for:
  - evidence-2
- id: m0-code
  code: '0x8464bcb0deb7bacc173b207e2e774c1669deea40'
  is: empty
  says: member 0 has no code
  for:
  - evidence-2
- id: m1-code
  code: '0x6e5575c580325cb6c49f64cc4f86f51b917b85f4'
  is: empty
  says: member 1 has no code
  for:
  - evidence-2
- id: m2-code
  code: '0xc394c47ada834720f8acc11f50ce93827a2f6437'
  is: empty
  says: member 2 has no code
  for:
  - evidence-2
- id: nonce
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: administrativeNonce()(uint256)
  is: '11'
  says: governance has acted 11 times
  for:
  - evidence-2
- id: fee-accrue
  source: '0x6de81b72017af333219d220e959c6e460a4821a6'
  file: contracts/facets/TeleportFacet.sol
  line: 368
  has: LibFeeCalculator.accrueReward(msg.value);
  says: each transmission keeps a service fee in the diamond
  for:
  - whose
- id: fee-members
  source: '0x6de81b72017af333219d220e959c6e460a4821a6'
  file: contracts/libraries/LibFeeCalculator.sol
  lines:
  - 70
  - 78
  has: Accrue reward to be later distributed to members
  says: the fees kept are rewards for the members
  for:
  - whose
- id: tp-onlyvalid
  source: '0x6de81b72017af333219d220e959c6e460a4821a6'
  file: contracts/facets/TeleportFacet.sol
  line: 20
  has: isValidProvider(msg.sender)
  says: onProviderReceive accepts any provider the selector calls valid
  for:
  - notes
- id: tp-config
  source: '0x6de81b72017af333219d220e959c6e460a4821a6'
  file: contracts/facets/TeleportFacet.sol
  line: 299
  has: onlyConsensusNonce(computeConfigProviderSelector(configData), signatures_)
  says: a signed majority of members configures the provider selector
  for:
  - what
- id: ps-addr
  call: '0xf2d305df14445a0609a44844edc657abadd13473'
  fn: providerSelector()(address)
  is: '0x58F35caCABcC0b4C46a8937b036C004E7Ca293B5'
  says: the diamond's provider selector
  for:
  - notes
- id: ps-current
  call: '0x58f35cacabcc0b4c46a8937b036c004e7ca293b5'
  fn: currentProviderAddress()(address)
  is: '0xCa7C91fE9d551596CF6f206372C413cA8CDb0eDA'
  says: the current provider is a separate contract
  for:
  - notes
- id: ccip-valid
  call: '0x58f35cacabcc0b4c46a8937b036c004e7ca293b5'
  fn: isValidProvider(address)(bool)
  args:
  - '0xCa7C91fE9d551596CF6f206372C413cA8CDb0eDA'
  is: 'true'
  says: the CCIP provider may deliver messages
  for:
  - notes
- id: mp-valid
  call: '0x58f35cacabcc0b4c46a8937b036c004e7ca293b5'
  fn: isValidProvider(address)(bool)
  args:
  - '0xf2d305df14445a0609a44844edc657abadd13473'
  is: 'true'
  says: the diamond's own member-signed provider is still valid
  for:
  - what
- id: ccip-receive
  selector: '0xca7c91fe9d551596cf6f206372c413ca8cdb0eda'
  fn: ccipReceive((bytes32,uint64,bytes,bytes,(address,uint256)[]))
  says: the current provider receives Chainlink CCIP messages
  for:
  - notes
- id: ccip-no-member
  bytecode: '0xca7c91fe9d551596cf6f206372c413ca8cdb0eda'
  has: a230c524
  absent: true
  says: the CCIP provider never asks isMember
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r11-f2d305df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: messages do not need the members: the provider selector''s current provider is a Chainlink
    CCIP receiver that delivers without member signatures; say governance changes, and deliveries through its own
    message provider, need a majority of the three members. (the card was edited after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Diamond bridge holding 1.51 ETH: governance changes and deliveries through its member-signed
    provider need 2 of 3 members'' ECDSA signatures, no ERC-1271; a signed majority can replace a member. PQ-17
    migration notice, INFORMATIONAL from HIGH. The refuter''s one point (the current CCIP provider needs no member
    signature) is fixed with checks.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: member-signed provider and diamondCut require a 2-of-3 ECDSA member majority; CCIP provider checks no membership; no facet has 1271"
  claims: "efe81c67d21a5cdacdb5d908f1bf56e17bb076c43e2a056434797f1536d6ff54"
related: []
---

## What happens

Governance changes, and messages delivered through its own member-signed provider, need ECDSA signatures from a majority of its three members. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working. A signed majority can replace it.

## Evidence

- [onlyConsensus](https://repo.sourcify.dev/1/0x0af787570E111041d4F76cb15932B9434D6384D2) recovers each signature with ECDSA and needs more than half of the members; it never asks a member's account.
- The three [members](https://etherscan.io/address/0xf2d305df14445a0609a44844edc657abadd13473) at the block are accounts without code; their governance has acted 11 times.
- [diamondCut](https://repo.sourcify.dev/1/0x96DD59A46079089971f98AFa14Ffe356fE4192d1) runs any code a signed majority approves, which can replace a member.

## Reviewer notes

### Mechanism

The diamond accepts a message in onProviderReceive from any provider its provider selector 0x58F35caC calls valid (TeleportFacet line 20); a signed majority configures that selector (line 299). Its own provider is the diamond itself, still valid at the block: deliver calls manualClaim, routed to MPProviderFacet, whose _deliver uses onlyConsensusHash (line 68). The selector's current provider is a separate Chainlink CCIP receiver 0xCa7C91fE that never asks isMember, so messages through it need no member signature. onlyConsensus (provider facet Governable.sol lines 19-41) needs more than half of the members, recovers each with ECDSA.recover and requires isMember. Governance (diamondCut, setProviderSelector, setTeleportSenders, configProvider, configProviderSelector) uses onlyConsensusNonce. diamondCut delegatecalls any _init (LibDiamond line 197), so a signed majority can rewrite the member set; updateMember(address,bool,bytes[]) is routed to unverified facet 0xE7901F1F. At the block: 3 members without code, administrativeNonce 11; fees accrue for the members.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for members with code: both Governable copies call ECDSA.recover only; neither facet's code holds 0x1626ba7e, and the diamond routes no isValidSignature selector (facetAddress returns zero).
- Ruled out: a direct call by a member instead of a signature: in the verified facets, governance and message delivery take signatures only; the unverified facets 0x2E86bC7A and 0xE7901F1F were not read.
- Ruled out: a rated finding: the 2,300-gas or fixed-gas forms are absent (OpenZeppelin ECDSA uses the ecrecover builtin with all gas); nothing breaks unless a member migrates, and a majority can replace a member first.
- Ruled out: unused address: it holds 1.51 ETH and its governance nonce is 11 at the block.
- Ruled out: messages through the current Chainlink CCIP provider 0xCa7C91fE: it is valid and its code never asks isMember, so they do not depend on member keys; the card speaks only of the member-signed provider.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
