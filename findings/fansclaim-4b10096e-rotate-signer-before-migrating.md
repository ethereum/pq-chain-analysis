---
id: fansclaim-4b10096e-rotate-signer-before-migrating
format: 2
title: Owner's signed claims stop working if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  name: FansClaim
  code: verified
  code_url: https://etherscan.io/address/0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df#code
  copies: 4
  family: ccbc57a2e0cc1e483299d30fd8eecbfd
  upgradeable: 'no'
  admin: '0xc9f1aad8cf41d7039c0c09ad0d55807e2c816315'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a key that stays a plain account with transferOwnership before the owner's account takes
  real code.
evidence_level: source
checks:
- id: name
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 647
  has: contract FansClaim is Ownable {
  says: the contract is named FansClaim
  for:
  - name
- id: claim-hdr
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 670
  has: function claim(Balance memory _balances, uint8 v, bytes32 r, bytes32 s) public {
  says: claim takes a balance and a signature
  for:
  - notes
- id: recover
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 672
  has: address ownerOf = StringLibrary.recover(messageSigned, v, r, s);
  says: claim recovers the signer of the balance
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 615
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the library's recover calls ecrecover
  for:
  - evidence-1
  - what
- id: require-owner
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 673
  has: require(ownerOf == owner(), "owner should sign balance");
  says: claim requires the recovered address to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 681
  has: require(token.transferFrom(tokenOwner, msg.sender, toClaim), "transfer is not successful");
  says: claim pays the caller from tokenOwner through the token's transferFrom
  for:
  - what
- id: transfer-hdr
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 92
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: assign
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 102
  has: _owner = newOwner;
  says: transferOwnership sets the stored owner to the new address
  for:
  - evidence-2
  - what
- id: only-mod
  source: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  file: FansClaim.sol
  line: 65
  has: 'require(isOwner(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - justification
- id: owner
  call: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  fn: owner()(address)
  is: '0xc9f1aad8cf41d7039c0c09ad0d55807e2c816315'
  says: owner() reads this address
  for:
  - action
  - what
- id: owner-code
  code: '0xc9f1aad8cf41d7039c0c09ad0d55807e2c816315'
  is: empty
  says: the owner address holds no code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xc9f1aad8cf41d7039c0c09ad0d55807e2c816315'
  is: 0
  says: the owner address's nonce reads 0
  for:
  - what
- id: token
  call: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  fn: token()(address)
  is: '0xd33d0eb1c0c0295c3a2409a9101dd511823bf217'
  says: token() reads this address
  for:
  - what
- id: tokenowner
  call: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  fn: tokenOwner()(address)
  is: '0x5397fdd0ec9db88f3493f89c310a030493dc1d63'
  says: tokenOwner() reads this address
  for:
  - what
- id: allow
  call: '0xd33d0eb1c0c0295c3a2409a9101dd511823bf217'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5397fdd0ec9db88f3493f89c310a030493dc1d63'
  - '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  is: '692936375426146563041758'
  says: the payout wallet's allowance to this contract
  for:
  - what
- id: bal
  call: '0xd33d0eb1c0c0295c3a2409a9101dd511823bf217'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5397fdd0ec9db88f3493f89c310a030493dc1d63'
  is: '3443375426146563041758'
  says: the payout wallet's token balance
  for:
  - what
- id: bad-plain
  call: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  fn: claim((address,uint256),uint8,bytes32,bytes32)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '1'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: owner should sign balance
  says: a bad signature is refused
  for:
  - what
- id: bad-stub
  call: '0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df'
  fn: claim((address,uint256),uint8,bytes32,bytes32)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '1'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: owner should sign balance
  override:
    '0xc9f1aad8cf41d7039c0c09ad0d55807e2c816315':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same bad signature is still refused with stub code returning the ERC-1271 magic value placed at the
    owner address (state override)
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
- who: r-0x4b10096e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the owner''s account takes real code; the owner can hand ownership
    to another key first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (FansClaim.sol:672-673) recovers with ecrecover (615) and requires owner(); bad-plain/bad-stub differ only by the owner stub code and both revert; transferOwnership (92, 102) rotates"
  claims: "cd61c35aa5cdf01eac7806bbb5427aaf3d28890a4cef29596f3d07c1a5ef264a"
related: []
---

## What happens

claim pays out when the ecrecover signer of the balance equals owner(). A bad signature is still refused with ERC-1271 stub code placed at the owner (state override). transferOwnership replaces the owner; its nonce reads 0 and it holds no code. The payout wallet's allowance and balance read nonzero.

## Evidence

- [claim](https://etherscan.io/address/0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df#code) recovers the signer of the balance with ecrecover and requires it to equal owner().
- [transferOwnership](https://etherscan.io/address/0x4b10096e336e7588b8c0cd3a9af4bef8d80a31df#code) lets the current owner set a new owner.

## Reviewer notes

### Mechanism

recover and ecrec: claim recovers the signer with ecrecover; require-owner compares it with owner(); pay: the caller is paid through transferFrom. transfer-hdr, assign and only-mod: an owner-only function sets the stored owner. owner, owner-code, owner-nonce: the owner reads an address with no code and nonce 0. allow and bal: the payout wallet's allowance and balance.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 branch: bad-stub refuses the same bad signature that bad-plain refuses, with stub code returning the magic value placed at the owner address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
