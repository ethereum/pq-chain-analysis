---
id: tpdao-0f37e955-rotate-signer-before-migrating
format: 2
title: TPDAO signature members must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting if a member's account takes real code; the owner can replace the member
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  name: TPDAO
  code: bytecode
  code_url: https://etherscan.io/address/0x0f37e955e5868b8bac0f58d4c344ca76eb38b855#code
  proxy_of: '0xbe4e6aebac7e94cdf385b509a9daac45a3881bc3'
  copies: 15
  family: 3c07d02ca351ac900cc867e801a34dee
  upgradeable: 'yes'
  admin: '0x8a7e2f5522a2b88c304b6e55012e4de998b9e13e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner Safe call removeMember and addMember to replace a member before that member's account takes
  real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: name()(string)
  says: the token is named TPDAO
  is: TPDAO
  for:
  - name
- id: selector
  selector: '0xbe4e6aebac7e94cdf385b509a9daac45a3881bc3'
  fn: isValidSignature(bytes32,bytes)
  says: the contract has an ERC-1271 isValidSignature function
  for:
  - notes
- id: badsig-len
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0x
  reverts_with: Invalid signature length
  says: isValidSignature takes a raw 65-byte signature and refuses any other length
  for:
  - evidence-1
  - what
- id: not-member
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: Invalid signer
  says: a well-formed signature by a key that is not on the member list is refused with Invalid signer
  for:
  - evidence-1
  - justification
  - what
- id: member-fn
  selector: '0xbe4e6aebac7e94cdf385b509a9daac45a3881bc3'
  fn: members(address)
  says: the contract keeps a member list
  for:
  - what
- id: member-yes
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: members(address)(bool)
  args:
  - '0x36392A7242cAb77D7A5cb00a6A177aE5EdEEf01b'
  says: a plain account is on the member list
  is: 'true'
  for:
  - what
- id: member-eoa
  code: '0x36392a7242cab77d7a5cb00a6a177ae5edeef01b'
  says: that member is an account without code
  is: empty
  for:
  - notes
- id: owner
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: owner()(address)
  says: the owner is the Safe at this address
  is: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  for:
  - what
- id: owner-add
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: addMember(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  says: a simulated addMember from the owner succeeds
  is: 'true'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-remove
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: removeMember(address)(bool)
  args:
  - '0xA494876207Ae80D8669Dd347Fe11Fadae31c48E7'
  from: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  says: a simulated removeMember from the owner succeeds
  is: 'true'
  for:
  - action
  - evidence-2
  - justification
- id: other-add
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: addMember(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-2
  - what
- id: safe
  call: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  fn: VERSION()(string)
  says: the owner is a Safe 1.3.0 multisig
  is: 1.3.0
  for:
  - action
  - what
- id: threshold
  call: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  fn: getThreshold()(uint256)
  says: the Safe needs two owner signatures
  is: '2'
  for:
  - notes
- id: supply
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: totalSupply()(uint256)
  says: no tokens exist at the block
  is: '0'
  for:
  - what
- id: supply-old
  call: '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  fn: totalSupply()(uint256)
  at: 20000000
  says: none existed at block 20,000,000 either
  is: '0'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  says: the contract holds no ETH at the block
  is: '0'
  for:
  - what
- id: eth-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f37e955e5868b8bac0f58d4c344ca76eb38b855'
  at: 20000000
  says: it held none at block 20,000,000 either
  is: '0'
  for:
  - what
- id: safe-nonce
  call: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  fn: nonce()(uint256)
  is: '2'
  says: the owner Safe has executed two transactions at the block
  for:
  - what
- id: safe-nonce-old
  call: '0xb81617efd1ef1d4f7b9986f35a8b557c6ff323da'
  fn: nonce()(uint256)
  at: 20000000
  is: '2'
  says: 'and the same two at block 20,000,000: none since'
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
- who: r-0f37e955, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: the card should say the contract looks dormant: no tokens ever at block 20,000,000 and
    now, no ETH, and its owner Safe has made no transaction between those blocks (nonce 2 at both); checks safe-nonce-old,
    supply-zero (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TPDAO signature members must be replaced before their accounts take real code. TPDAO''s isValidSignature
    accepts a signature when the address ECDSA recovers is on a member list. A member whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. The owner, a Safe, edits the list. No ETH or tokens exist,
    and the Safe sent nothing since block 20M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: disagree. Dormancy sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: non-member signature gives Invalid signer, members are plain accounts, and the owner Safe can add/remove members while others are refused; ecrecover-only so real-code members stop counting."
  claims: "a2aded2ce1971e398bcea47f9e8be18be6c6e517fcbee0e0ac21019d8acf90c7"
related: []
---

## What happens

TPDAO's isValidSignature accepts a signature when the address ECDSA recovers is on a member list. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, a Safe, edits the list. No ETH or tokens exist, and the Safe sent nothing since block 20M.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xbe4e6aebac7e94cdf385b509a9daac45a3881bc3#code) refuses a signature whose recovered address is not a member.
- [addMember and removeMember](https://etherscan.io/address/0xbe4e6aebac7e94cdf385b509a9daac45a3881bc3#code) change the list and work from the owner Safe.

## Reviewer notes

### Mechanism

The implementation (0xbe4e6aeb..., unverified; decompiled) answers ERC-1271 isValidSignature(bytes32,bytes): it requires a 65-byte signature, v 27 or 28, ecrecover not zero, then members[recovered] true, and returns 0x1626ba7e. It never asks the recovered account. Members are set by the owner with addMember and removeMember. The owner is a Safe 1.3.0. Under EIP-8151 ecrecover returns nothing for a member whose account has real code, so Invalid signer or ecrecover-zero follows; a delegated account still recovers. Three Safe owners are members at the block (one is an EIP-7702 delegated account); the card does not claim who relies on the answer.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: ERC-1271 call to the member for members with code: the decompiled isValidSignature has none; a call with a bad signature reverts on its own length and recovery checks.
- Ruled out: permit: the implementation has a permit selector, but no token exists (supply 0), so no permit is rated here.
- Ruled out: a direct call for the same act: none; isValidSignature is a view for third parties, so not PQ-19.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
