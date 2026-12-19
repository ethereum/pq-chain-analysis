---
id: contract-04e65c48-rotate-signer-before-migrating
format: 2
title: BTC Mining DAO members must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Member signatures stop counting once a member's account takes real code; the owner can add another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  code: bytecode
  code_url: https://etherscan.io/address/0x04e65c4894d2e1a21c12b61f546e91320bf27ab9#code
  proxy_of: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  copies: 9
  family: 3224d9015f2d6f90c00f248efe4fa520
  upgradeable: 'yes'
  admin: '0xa5836689cb1d1fbfa027259bf19a58e01472b409'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new member key with addMember, and remove the old one, before a member moves its account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: name()(string)
  is: BTC Mining DAO
  says: the vault's name on chain is BTC Mining DAO
  for:
  - what
- id: invalid-signer
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signer
  says: isValidSignature with a valid ECDSA signature of 0x7e5f…5bdf, which is not a member, reverts with Invalid
    signer
  for:
  - evidence-1
  - justification
  - what
- id: not-member
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: members(address)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: false
  says: the key that signed in the test is not a member
  for:
  - evidence-1
- id: sel-1271
  selector: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  fn: isValidSignature(bytes32,bytes)
  says: the code behind the proxy has isValidSignature
  for:
  - what
- id: str-invalid
  bytecode: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  has: 6d24b73b30b634b21039b4b3b732b9
  says: the code pushes the revert text Invalid signer (shifted), used by isValidSignature after the membership
    check
  for:
  - evidence-1
  - what
- id: owner
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: owner()(address)
  is: '0xd1d9ea7028326ec7886d3000e085cf85be637196'
  says: the vault's owner
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0xd1d9ea7028326ec7886d3000e085cf85be637196'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner is a Safe with threshold 1
  for:
  - justification
- id: add-owner
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: addMember(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xd1d9ea7028326ec7886d3000e085cf85be637196'
  is: true
  says: the owner can add a member at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-owner
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: removeMember(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xd1d9ea7028326ec7886d3000e085cf85be637196'
  is: true
  says: the owner can remove a member at the block
  for:
  - action
  - evidence-2
  - what
- id: add-other
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: addMember(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x10e15cf20af79f06ad2e15d4ca10cb68cee102c4'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner cannot add a member
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: pause-other
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: pause()()
  from: '0xd1d9ea7028326ec7886d3000e085cf85be637196'
  reverts_with: '0xfa4a8e27'
  says: 'pause() is refused (NotUpstream) for the owner: only the upstream wallet can pause'
  for:
  - what
- id: upstream
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: upstreamWalletAddress()(address)
  is: '0x10e15cf20af79f06ad2e15d4ca10cb68cee102c4'
  says: the vault's upstream wallet
  for:
  - what
- id: pause-upstream
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: pause()()
  from: '0x10e15cf20af79f06ad2e15d4ca10cb68cee102c4'
  is: []
  says: the upstream wallet can pause the vault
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
- who: r46-04e65c48, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BTC Mining DAO vault proxy (unverified): isValidSignature accepts only a member''s ECDSA signature;
    the owner Safe can add and remove members. PQ-17 migration notice, INFORMATIONAL from LOW; candidate. Refuter
    agrees (two members exist).'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode isValidSignature accepts only a member's ECDSA recovery, no 1271 fallback; addMember owner-only; pause by the upstream wallet"
  claims: "8d8b6adc48949410e23385d2c2e49199e95e141e444e6f127166d5b4c451b5c9"
related: []
---

## What happens

This BTC Mining DAO vault answers signature checks for itself: it recovers the signer with ECDSA and accepts only a member. A member whose account takes real code stops counting. The owner adds and removes members while the vault is unpaused; its upstream wallet can pause it.

## Evidence

- A [signature](https://etherscan.io/address/0x04e65c4894d2e1a21c12b61f546e91320bf27ab9#code) from a key that is not a member is refused with "Invalid signer".
- The [owner](https://etherscan.io/address/0xd1d9ea7028326ec7886d3000e085cf85be637196) can call addMember and removeMember; other callers are refused.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc (an ERC-20 share token with deposit, withdraw, members, callRemote and an ERC-1271 isValidSignature). A local decompilation of that bytecode shows isValidSignature(bytes32,bytes) requiring a 65-byte signature, calling the ecrecover precompile, reverting with 'Invalid signer' for the zero address, then requiring members[signer] and returning 0x1626ba7e. The members map is set by addMember and removeMember, both onlyOwner and both refused while paused; isValidSignature and members() read the same mapping (slot 0x1fa). The owner is a Safe 1.3.0 (two owners, threshold 1). paused() is false; pause and unpause are allowed only to the upstream wallet 0x10e1…02c4 (an EOA), else NotUpstream. Under EIP-8151 a member whose account takes real code recovers to nothing, so its signatures stop counting for the vault; an EIP-7702 delegation still recovers. The owner can add a replacement key.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path to members with code: the decompiled isValidSignature makes no call to the member, and the selector 0x1626ba7e appears only twice in the bytecode, both in the dispatcher.
- Ruled out: a direct call by a member doing the same act: the vault's answer to an outside signature check is the act; a member has no owner-only function such as callRemote.
- Ruled out: the permit (d505accf) beside approve is a separate signed-shortcut path of token holders, not this card; the vault's totalSupply is 0 at the block.
- Ruled out: an unused implementation: this address is an initialized proxy with an owner and the name BTC Mining DAO.

### Questions

- Does any member exist at block 26,438,999? Members are known only from MemberAdded and MemberRemoved logs of this address, which I cannot read; no address I tried (the owner, its upstream wallet, the proxy admin's owner) is a member.
- Which outside contract, if any, asks this vault's isValidSignature, and who holds the member keys (the team or others)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
