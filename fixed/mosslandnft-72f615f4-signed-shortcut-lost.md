---
id: mosslandnft-72f615f4-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed operator approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses it, and it can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72f615f4cc03c2d0e1e4fcb2339af6f1491d2e1e'
  name: MossLandNFT
  code: verified
  code_url: https://etherscan.io/address/0x06742c35f6364ddacfd85c40ca5385f08a942405#code
  proxy_of: '0x06742c35f6364ddacfd85c40ca5385f08a942405'
  copies: 1
  upgradeable: 'yes'
  admin: '0x854a6d84228d532e8d5d4eb4fd6c925239ab0d84'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call setApprovalForAll themselves instead of signing.
evidence_level: source
checks:
- id: recover
  source: '0x06742c35f6364ddacfd85c40ca5385f08a942405'
  file: contracts/LandNFT/LandNFT_Authorization.sol
  line: 54
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: authorize recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x06742c35f6364ddacfd85c40ca5385f08a942405'
  file: contracts/LandNFT/LandNFT_Authorization.sol
  line: 55
  has: 'require(signer == owner, "LandNFT_Authorization: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-operator
  source: '0x06742c35f6364ddacfd85c40ca5385f08a942405'
  file: contracts/LandNFT/LandNFT_Authorization.sol
  line: 33
  has: ) public onlyOperator {
  says: only an OPERATOR_ROLE holder can submit a signed authorization
  for:
  - what
- id: set-approval
  source: '0x06742c35f6364ddacfd85c40ca5385f08a942405'
  file: contracts/LandNFT/LandNFT_Authorization.sol
  line: 59
  has: _setApprovalForAll(owner, operator, approved);
  says: a valid authorization sets the holder's approval for all
  for:
  - evidence-1
  - what
- id: twin
  source: '0x06742c35f6364ddacfd85c40ca5385f08a942405'
  file: contracts/LandNFT/ERC1155/ERC1155Upgradeable.sol
  lines:
  - 111
  - 116
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: the holder sets the same approval by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ops
  call: '0x72f615f4cc03c2d0e1e4fcb2339af6f1491d2e1e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '2'
  says: two accounts hold OPERATOR_ROLE at the proxy
  for:
  - what
- id: tokens
  call: '0x72f615f4cc03c2d0e1e4fcb2339af6f1491d2e1e'
  fn: getRegisteredTokens()(uint256[])
  is:
  - 1
  says: project 1 is the one token id registered
  for:
  - what
- id: project
  call: '0x72f615f4cc03c2d0e1e4fcb2339af6f1491d2e1e'
  fn: projects(uint256)(uint256,uint256,uint256,uint256,uint256,uint8,bool)
  args:
  - 1
  is:
  - 1
  - 50
  - 50
  - 31536000
  - 1674308295
  - 0
  - true
  says: token 1 has a total supply of 50
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-72f615f4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running MossLandNFT: an operator can set a holder''s approval for all from the holder''s
    ECDSA signature (authorize); setApprovalForAll is the direct twin. Live: two operator-role holders and one project
    of 50 units at the block. Row added from the removal of its implementation 0x06742c35. PQ-19 migration notice,
    INFORMATIONAL, impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize requires the recovered signer to be the holder and an operator caller; setApprovalForAll direct; two operators and token 1 with 50 units read"
  claims: "45335f536620a50d650fed9fa30d74f1c465aca9ba1e76fef73710018faf9bbc"
related: []
---

## What happens

Operators can set a holder's approval for all its land tokens from the holder's ECDSA signature. A holder whose account takes real code loses this; a direct setApprovalForAll still works. Two accounts hold the operator role and token 1 has 50 units, so the path is live.

## Evidence

- [authorize](https://etherscan.io/address/0x06742c35f6364ddacfd85c40ca5385f08a942405#code) recovers the signer with ECDSA, requires it to be the named holder, then sets that holder's approval.
- [setApprovalForAll](https://etherscan.io/address/0x06742c35f6364ddacfd85c40ca5385f08a942405#code) lets the holder grant the same approval with a direct call.

## Reviewer notes

### Mechanism

authorize (LandNFT_Authorization.sol 24-62) is onlyOperator (line 33; modifier in LandNFT_Roles.sol 110-113). It checks the deadline and a per-owner nonce, builds an EIP-712 hash, recovers it with ECDSA (54), requires the recovered address to equal the owner argument (55), marks the nonce used and calls _setApprovalForAll(owner, operator, approved) (59), which writes _operatorApprovals (67). setApprovalForAll (ERC1155Upgradeable.sol 111-116) writes the same mapping for msg.sender by a direct call. State through the proxy at the block: getRoleMemberCount(OPERATOR_ROLE) = 2, getRegisteredTokens() = [1], projects(1) totalSupply 50. Pause is checked only in _beforeTokenTransfer (ERC1155PausableUpgradeable.sol 49); authorize moves no token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's source has no isValidSignature or SignatureChecker (grep of the dossier source).
- Ruled out: a pause on the signed path: paused() is required only in _beforeTokenTransfer; authorize transfers nothing.
- Ruled out: PQ-17: the recovered address is compared with the owner argument, not a stored key; PQ-16: the holder keeps the act through setApprovalForAll.
- Ruled out: the implementation 0x06742c35 itself: its row was removed as never set up; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
