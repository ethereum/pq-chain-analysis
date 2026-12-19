---
id: ioctoken-75deb5de-signed-shortcut-lost
format: 2
title: Immediate or Cancel permit stops for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit signature stops working for an owner whose account takes real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  name: IOCToken
  code: verified
  code_url: https://etherscan.io/address/0x75deb5de00172fadaff13e6385d32da66fc61aaf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account takes real code.
evidence_level: source
checks:
- id: contract
  source: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  file: src/token/IOCToken.sol
  line: 6
  has: contract IOCToken is ERC20, ERC20Permit {
  says: the contract is named IOCToken
  for:
  - name
- id: name
  call: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  fn: name()(string)
  is: Immediate or Cancel
  says: the token's name
  for:
  - what
- id: recover
  source: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
- id: valid
  call: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb337F14C66811bC873f68bc4476c049cDe4aB5bD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5314f9d44db8daf39e39803d4b199805840ef087d75be0802de22a25e96a7f65'
  - '0x1001f4a157f79a3091a025d274c3ea6b251ad3d6a6e0f4951900f12eb66eea9e'
  is: ''
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: bad
  call: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xb337F14C66811bC873f68bc4476c049cDe4aB5bD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5314f9d44db8daf39e39803d4b199805840ef087d75be0802de22a25e96a7f65'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x4b800e46000000000000000000000000d51aae4e6f08f112ee0c7efc687c9c5e21c58b30000000000000000000000000b337f14c66811bc873f68bc4476c049cde4ab5bd'
  says: a bad signature for that owner reverts
  for:
  - justification
- id: bad-stub
  call: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xb337F14C66811bC873f68bc4476c049cDe4aB5bD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5314f9d44db8daf39e39803d4b199805840ef087d75be0802de22a25e96a7f65'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x4b800e46000000000000000000000000d51aae4e6f08f112ee0c7efc687c9c5e21c58b30000000000000000000000000b337f14c66811bc873f68bc4476c049cde4ab5bd'
  override:
    '0xb337f14c66811bc873f68bc4476c049cde4ab5bd':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts the same way when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve-stub
  call: '0x75deb5de00172fadaff13e6385d32da66fc61aaf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xb337F14C66811bC873f68bc4476c049cDe4aB5bD'
  is: 'true'
  override:
    '0xb337f14c66811bc873f68bc4476c049cde4ab5bd':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a direct approve from that owner with code works
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x75deb5de, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit or signed vote, direct call works; reader correction after
    a reviewer rejection (unproven: no live/dormant/closed statement): a state sentence was added with its checks
    (live: a valid permit executes; dormant: no ProposalCreated log in the 60,000 blocks before the block and a
    voting period of 50,400); refuter agreed on the earlier draft.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid throwaway-key permit call executes at the block (live); bad and bad-stub revert with the same ERC2612InvalidSigner data, so no ERC-1271 branch; approve-stub works for owner with code"
  claims: "df02a9d6322afa0589d9ea21da847395ee8deeb3a51d580abd48bfb98676b477"
related: []
---

## What happens

Immediate or Cancel lets an owner approve a spender with a signed permit. It recovers the signer with ECDSA only and never asks the owner account. An owner whose account takes real code loses permit; a direct approve still works. A valid permit signature executes at the block: the path is live.

## Evidence

- [permit](https://etherscan.io/address/0x75deb5de00172fadaff13e6385d32da66fc61aaf#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

recover and revert show permit recovers with ECDSA and compares with the owner. valid shows a good signature is accepted; bad and bad-stub show the same bad signature reverts the same way with and without an account that answers the ERC-1271 magic value at the owner. approve-stub shows the direct approve works for that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: bad-stub reverts with the same data as bad, though the owner answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
