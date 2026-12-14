---
id: mintableburnableerc20-v1-bbf59c78-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer sign a permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbf59c789ef78c3ae97f372333bffebb8b7b7b90'
  name: MintableBurnableERC20_v1
  code: verified
  code_url: https://etherscan.io/address/0xb91a548146935f01556e794f71cb45db4e5893e6#code
  proxy_of: '0xb91a548146935f01556e794f71cb45db4e5893e6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x61c533e213fe1a19975101369b9f7e7890196290'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly instead of signing a permit before their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xbbf59c789ef78c3ae97f372333bffebb8b7b7b90'
  fn: name()(string)
  is: 'Harbor sail: variable leveraged long stETH against GOLD'
  says: the token's own name
  for:
  - notes
- id: supply
  call: '0xbbf59c789ef78c3ae97f372333bffebb8b7b7b90'
  fn: totalSupply()(uint256)
  is: 0
  says: nobody holds the token at the block
  for:
  - what
- id: recover
  source: '0xb91a548146935f01556e794f71cb45db4e5893e6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xbbf59c789ef78c3ae97f372333bffebb8b7b7b90'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4102444800
  - 27
  - '0x3301eed93f54729cb6f163604b759a1a7fb09a21497baf237c112d8781d25b0e'
  - '0x3cf57cbdc6b16d575648669a17a4262e2af248902167e902e2f59e8b331c007a'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: an owner with code that answers the ERC-1271 magic value is refused for a signature by another key
  for:
  - justification
  - what
- id: valid
  call: '0xbbf59c789ef78c3ae97f372333bffebb8b7b7b90'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  is: []
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4102444800
  - 27
  - '0x8e3b709e2f1f9a1f4a72c2e606b5e5e8c523c0ce30a8ff47eb9a85f89c3872d1'
  - '0x28e2606945ca64391d1e060bbf03e53cf7f77a3fcb49d2d9a800afb39c7d0d6f'
  says: a permit signed by the owner's own key is accepted
  for:
  - what
- id: approve
  call: '0xbbf59c789ef78c3ae97f372333bffebb8b7b7b90'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: approve from the holder itself works
  for:
  - action
  - justification
  - what
- id: mint
  source: '0xb91a548146935f01556e794f71cb45db4e5893e6'
  file: lib/bao-base-audit-2025-07/src/MintableBurnableERC20_v1.sol
  line: 83
  has: function mint(address to, uint256 amount) public override onlyRoles(MINTER_ROLE) {
  says: minting needs the minter role
  for:
  - notes
- id: grant
  source: '0xb91a548146935f01556e794f71cb45db4e5893e6'
  file: lib/bao-base-audit-2025-07/src/internal/BaoRoles.sol
  line: 73
  has: function grantRoles(address user, uint256 roles) public virtual onlyOwner {
  says: only the owner grants roles
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bbf59c78, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mintable-burnable ERC-20 whose permit recovers with ECDSA only (stub-owner differential), approve
    works; total supply 0, so dormant; reopening needs the minter role (holder not read). PQ-19, INFORMATIONAL (was
    LOW). No reader corrections; refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (ERC20PermitUpgradeable.sol:66-67) compares ECDSA signer with owner; stub shows ERC-1271 owner refused; approve works; supply 0 with mint/grant gated by role/owner."
  claims: "bda37a5908f92b6093266a3f29f35c2231090418303b1e9e1aafce4f67693d4a"
related: []
---

## What happens

This token's permit recovers the signer with ECDSA and compares it with the owner; it never asks the owner's account. A holder whose account takes real code can then no longer permit, while approve from that account still works. Total supply is 0, so nobody holds the token yet.

## Evidence

- [permit](https://etherscan.io/address/0xb91a548146935f01556e794f71cb45db4e5893e6#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

recover and the next check show the signer is compared with the owner. stub shows a stub owner that answers the ERC-1271 magic value is still refused. approve shows the direct path works. supply shows the token is dormant; mint needs the minter role (mint), which only the owner can grant (grant).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows a signer with code that says yes is refused.
- Ruled out: a live path: supply is 0, so no holder exists until the minter role is used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
