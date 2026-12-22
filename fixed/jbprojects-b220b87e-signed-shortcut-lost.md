---
id: jbprojects-b220b87e-signed-shortcut-lost
format: 2
title: Juicebox project holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the holder can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  name: JBProjects
  project: juicebox
  code: verified
  code_url: https://etherscan.io/address/0xb220b87e7b587351d43df4d906726d98d1fa52fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe40016615ae3ae7c2c4dbc774367f93ecb6a08ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell project holders who move their accounts to real code to delegate with a direct call instead of a signature.
evidence_level: source
checks:
- id: sig
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 103
  - 120
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer of a delegation message and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 112
  has: address signer = ECDSA.recover(
  says: the signer is recovered from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 111
  has: 'require(block.timestamp <= expiry, "Votes: signature expired");'
  says: the signed path's time guard is the expiry the signer chose
  for:
  - evidence-1
- id: nonce
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 118
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: each signature consumes the signer's next nonce
  for:
  - evidence-1
- id: direct
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: units
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: '@openzeppelin/contracts/token/ERC721/extensions/draft-ERC721Votes.sol'
  line: 38
  has: return balanceOf(account);
  says: a holder's voting units are its project NFT balance
  for:
  - notes
- id: inherits
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: contracts/JBProjects.sol
  line: 27
  has: contract JBProjects is JBOperatable, ERC721Votes, Ownable, IJBProjects {
  says: the project NFT contract inherits the voting extension
  for:
  - justification
  - what
- id: create
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: contracts/JBProjects.sol
  lines:
  - 134
  - 150
  has: function createFor(address _owner, JBProjectMetadata calldata _metadata)
  says: createFor mints a project NFT to any owner with no access check, so new holders can appear
  for:
  - notes
- id: owner-fn
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: contracts/JBProjects.sol
  line: 182
  has: function setTokenUriResolver(IJBTokenUriResolver _newResolver) external override onlyOwner {
  says: the owner-gated function this contract adds sets the token URI resolver
  for:
  - notes
- id: team
  source: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  file: contracts/JBProjects.sol
  line: 110
  has: ERC721('Juicebox Projects', 'JUICEBOX')
  says: the verified source names the contract Juicebox Projects
  for:
  - project
- id: name
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: name()(string)
  is: Juicebox Projects
  says: the token is named Juicebox Projects
  for:
  - what
- id: code
  code: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  is: contract
  bytes: 12597
  says: this address holds its own contract code
  for:
  - notes
- id: sel-sig
  selector: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes delegateBySig
  for:
  - notes
- id: sel-direct
  selector: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: delegate(address)
  says: the deployed code exposes delegate
  for:
  - evidence-2
- id: no1271
  bytecode: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  has: 1626ba7e
  absent: true
  says: the runtime code never holds the ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271b
  bytecode: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  has: 2c4d74fc
  absent: true
  says: nor its shifted form a compiler can emit
  for:
  - evidence-1
- id: owner
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: owner()(address)
  is: '0xe40016615ae3ae7c2c4dbc774367f93ecb6a08ed'
  says: the contract owner at the block is 0xe400…08ed
  for:
  - notes
- id: operator
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: operatorStore()(address)
  is: '0xda42a208e866af321bb2bd7cb0e5504555504b87'
  says: the operator store set in the constructor
  for:
  - notes
- id: owner-code
  code: '0xe40016615ae3ae7c2c4dbc774367f93ecb6a08ed'
  is: empty
  says: the contract owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xe40016615ae3ae7c2c4dbc774367f93ecb6a08ed'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: count
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: count()(uint256)
  is: 2
  says: two projects have been created
  for:
  - what
- id: holder1
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x42cc558fe66b03c5e950d5b0384dae958dc58649'
  says: project 1 is held by 0x42cc…8649
  for:
  - what
- id: holder2
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  is: '0x42cc558fe66b03c5e950d5b0384dae958dc58649'
  says: project 2 is held by the same address
  for:
  - what
- id: holder-code
  code: '0x42cc558fe66b03c5e950d5b0384dae958dc58649'
  is: contract
  says: the holder is a contract with real code
  for:
  - what
- id: holder-safe
  bytecode: '0x42cc558fe66b03c5e950d5b0384dae958dc58649'
  has: a619486e
  says: the holder runs Safe proxy code (masterCopy selector)
  for:
  - what
- id: holder-delegates
  call: '0xb220b87e7b587351d43df4d906726d98d1fa52fb'
  fn: delegates(address)(address)
  args:
  - '0x42cc558fe66b03c5e950d5b0384dae958dc58649'
  is: '0x0000000000000000000000000000000000000000'
  says: the holder has delegated no votes yet
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b220b87e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Juicebox JBProjects (verified source): delegateBySig requires the expiry, recovers the signer with
    ECDSA (no ERC-1271 branch), consumes the nonce and delegates the signer''s votes, while delegate delegates the
    caller''s own votes directly; under EIP-8151 the signed path stops for holders whose accounts take real code
    (an EIP-7702 delegation keeps working) and the direct call stays open. Migration notice, PQ-19, INFORMATIONAL:
    nothing is locked, the contract holds $0. At the block count() is 2, both projects are held by one Safe proxy
    with real code, and createFor lets anyone mint a project to any owner so new holders can appear; neither ERC-1271
    selector is in the code and the contract is not a proxy. Project juicebox backed by the team check. Refuter
    agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: JBProjects' delegateBySig recovers the signer with ECDSA and has no ERC-1271 branch, while delegate sets the caller's own delegate; createFor lets new holders appear."
  claims: "07640a224a8da1844728cff818d8d1d6dd6663655ef9713596ec54bb2e71456d"
related: []
---

## What happens

Juicebox Projects lets a holder delegate its votes by ECDSA signature or by calling delegate. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working and the direct call stays open. At the block two projects exist, both held by one Safe.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb220b87e7b587351d43df4d906726d98d1fa52fb#code) recovers the signer with ECDSA, checks nonce and expiry, and delegates that signer's votes; no ERC-1271.
- [delegate](https://etherscan.io/address/0xb220b87e7b587351d43df4d906726d98d1fa52fb#code) delegates the caller's own votes by a direct call.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol lines 103-120) requires block.timestamp <= expiry (line 111), recovers the signer with ECDSA.recover (line 112), which calls the ecrecover precompile (ECDSA.sol line 169) with no ERC-1271 branch, consumes the signer's nonce (line 118) and calls _delegate(signer, delegatee) (line 119). delegate (lines 95-98) calls _delegate(_msgSender(), delegatee): the same act by a direct call. Voting units are the holder's project NFT balance (draft-ERC721Votes.sol line 38). JBProjects (JBProjects.sol line 27) inherits ERC721Votes and adds no override, pause or owner switch on either path; createFor (lines 134-150) lets anyone mint a project to any owner, so new holders can appear. At block 26,438,999 count() is 2; projects 1 and 2 are both held by 0x42cc…8649, a Safe proxy with real code, whose delegates() is zero. The owner-only function this contract adds is setTokenUriResolver (JBProjects.sol line 182), which sets only the URI resolver; the contract owner is an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the recovery is ECDSA only (ECDSA.sol line 169), and the runtime code contains neither the ERC-1271 selector 0x1626ba7e nor its shifted form 0x2c4d74fc.
- Ruled out: a proxy or an implementation used only behind proxies: this address holds its own 12,597 bytes of code, not a proxy, with an owner, an operator store and two minted projects.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity ecrecover (ECDSA.sol line 169), so no gas amount is fixed in the code; no signature another party relied on is checked later; nothing breaks with nobody migrating.
- Ruled out: a fault usable today: the signature only moves the signer's own voting power; no funds or rights of another are moved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
