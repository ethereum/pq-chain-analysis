---
id: contract-b2fd5491-rotate-signer-before-migrating
format: 2
title: The operator key that signs leverage requests must rotate before migrating
status: candidate
severity: INFORMATIONAL
justification: The leverage request needs a CREATOR-role signature; the role can move to a new key before the signer
  takes code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2fd54911e50513bb344e25bf83467ee9706a05d#code
  proxy_of: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  copies: 2
  family: 0e59e87af3ce96eb900aec35798d3ea3
  upgradeable: 'yes'
  admin: '0xb746a5485dc08728ad7f944b5159d48faf6cdc9b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 63
impact: liveness
action: Grant CREATOR_ROLE to a new signer key and revoke it from the current one before that signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: levsel
  bytecode: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  has: 6311c4d545
  says: the runtime code dispatches a function with selector 0x11c4d545
  for:
  - evidence-1
  - what
- id: sigmsg
  bytecode: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  has: 536d6172744372656469743a20496e76616c6964206c65766572616765207369
  says: the code carries the revert text of the leverage-signature check
  for:
  - evidence-1
  - what
- id: expmsg
  bytecode: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  has: 536d6172744372656469743a204c65766572616765207369676e617475726520
  says: the code carries the revert text of the leverage expiry check
  for:
  - evidence-1
- id: ecdsa
  bytecode: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code carries the ECDSA library's invalid-signature revert
  for:
  - evidence-1
  - what
- id: role
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x828634d95e775031b9ff576b159a8509d3053581a8c9c4d7d86899e0afcd882f'
  - '0xe7dfcf3d3be5ce42976b148d2c64bb72f5bdfa9c'
  is: true
  says: the address the April 2024 request recovered to holds CREATOR_ROLE
  for:
  - justification
  - what
- id: count
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x828634d95e775031b9ff576b159a8509d3053581a8c9c4d7d86899e0afcd882f'
  is: 1
  says: CREATOR_ROLE has one member
  for:
  - action
  - evidence-2
  - justification
- id: member
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x828634d95e775031b9ff576b159a8509d3053581a8c9c4d7d86899e0afcd882f'
  - 0
  is: '0xE7DFCf3D3be5ce42976b148d2c64Bb72f5bdfA9C'
  says: that member is 0xE7DFCf3D3be5ce42976b148d2c64Bb72f5bdfA9C
  for:
  - action
  - evidence-2
  - justification
- id: rolemap
  storage: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  slot: '0x48d591f0a7f340243fffb930bb9de312c6b7f9b1a29095ab00afb6c70e583938'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the CREATOR-role member slot the leverage check reads is set for that signer
  for:
  - what
- id: admin
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x828634d95e775031b9ff576b159a8509d3053581a8c9c4d7d86899e0afcd882f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: CREATOR_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: adminhold
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe7dfcf3d3be5ce42976b148d2c64bb72f5bdfa9c'
  is: true
  says: the same key holds DEFAULT_ADMIN_ROLE and may grant or revoke CREATOR_ROLE
  for:
  - action
  - evidence-2
- id: acmsg
  bytecode: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  has: 416363657373436f6e74726f6c3a2073656e646572206d757374206265
  says: the code carries the AccessControl library's admin-only revert text
  for:
  - action
  - evidence-2
  - justification
- id: grant
  selector: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  fn: grantRole(bytes32,address)
  says: the code has grantRole, one way the signing key is replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  selector: '0xe5ef9ca45867810f61ac0397bf38de98302de72e'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole, the other way the signing key is replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: slot1
  storage: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  slot: '0x01'
  is: '0x000000000000000000c2d76f63594fce89ab698b9e840b18db5b342798000100'
  says: the pause flag in slot 1's lowest byte is 0 at the block
  for:
  - notes
- id: passes
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  data: '0x11c4d545000000000000000000000000000000000000000000000000000000000000008000000000000000000000000078e84cabdb52fb03f812b1a68e46ac486b58c77c0000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000006620adc6965155f04ac52f57f8f0a45764c1c71e2781fd32cb5a2b43270bcfbca3b2c39a000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000012000000000000000000000000029f991243cb86142f14751e14897005ca15c3c4d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001ff973cafa80000000000000000000000000007195a1343263c6e134b6da32ebfbd42708629b440000000000000000000000000000000000000000000000000000000000000041314a5b5b8fe220d8c7224aa7f08d79aa33fe9a8345524875e9fb120c24e40a1d2d37b8d3dca95b910a27b4d640779b68f8507493679a258633e01344bd16e27b1c'
  from: '0x04f114e88bf633907ecd7265a18544e27fcb8db1'
  reverts_with: 'SmartCredit: Leverage signature expired'
  says: with the real state the April 2024 request passes the signature check and stops at its expiry
  for:
  - justification
  - what
- id: zeroed
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  data: '0x11c4d545000000000000000000000000000000000000000000000000000000000000008000000000000000000000000078e84cabdb52fb03f812b1a68e46ac486b58c77c0000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000006620adc6965155f04ac52f57f8f0a45764c1c71e2781fd32cb5a2b43270bcfbca3b2c39a000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000012000000000000000000000000029f991243cb86142f14751e14897005ca15c3c4d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001ff973cafa80000000000000000000000000007195a1343263c6e134b6da32ebfbd42708629b440000000000000000000000000000000000000000000000000000000000000041314a5b5b8fe220d8c7224aa7f08d79aa33fe9a8345524875e9fb120c24e40a1d2d37b8d3dca95b910a27b4d640779b68f8507493679a258633e01344bd16e27b1c'
  from: '0x04f114e88bf633907ecd7265a18544e27fcb8db1'
  override:
    '0xb2fd54911e50513bb344e25bf83467ee9706a05d':
      stateDiff:
        '0x48d591f0a7f340243fffb930bb9de312c6b7f9b1a29095ab00afb6c70e583938': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SmartCredit: Invalid leverage signature'
  says: zeroing the signer's CREATOR-role slot makes the same request fail the signature check
  for:
  - justification
  - what
- id: control
  call: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  data: '0x11c4d545000000000000000000000000000000000000000000000000000000000000008000000000000000000000000078e84cabdb52fb03f812b1a68e46ac486b58c77c0000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000006620adc6965155f04ac52f57f8f0a45764c1c71e2781fd32cb5a2b43270bcfbca3b2c39a000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000012000000000000000000000000029f991243cb86142f14751e14897005ca15c3c4d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001ff973cafa80000000000000000000000000007195a1343263c6e134b6da32ebfbd42708629b440000000000000000000000000000000000000000000000000000000000000041314a5b5b8fe220d8c7224aa7f08d79aa33fe9a8345524875e9fb120c24e40a1d2d37b8d3dca95b910a27b4d640779b68f8507493679a258633e01344bd16e27b1c'
  from: '0x04f114e88bf633907ecd7265a18544e27fcb8db1'
  override:
    '0xb2fd54911e50513bb344e25bf83467ee9706a05d':
      stateDiff:
        '0x17b56894c894b6c11dc87c72b98fe603a6f4b5b077d537a568e52657174ff5b9': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SmartCredit: Leverage signature expired'
  says: zeroing another role's slot leaves the same request passing the signature check
  for:
  - what
- id: lasttx
  tx: '0x7860e8f34a6ee61ed5c2dd1826238a4de3313f81eb85f3168d78342af8250cdc'
  to: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  ok: true
  says: the transaction exists, went to this contract and succeeded
  for:
  - notes
- id: fifeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7195a1343263c6e134b6da32ebfbd42708629b44'
  is: 0
  says: the CreditFIF the request names holds no ETH at the block
  for:
  - evidence-3
  - what
- id: fifrev
  call: '0x7195a1343263c6e134b6da32ebfbd42708629b44'
  data: '0x61985506000000000000000000000000b2fd54911e50513bb344e25bf83467ee9706a05d00000000000000000000000078e84cabdb52fb03f812b1a68e46ac486b58c77c000000000000000000000000000000000000000000000000001ff973cafa8000000000000000000000000000000000000000000000000000000000000000000b'
  from: '0xb2fd54911e50513bb344e25bf83467ee9706a05d'
  reverts_with: 'CreditFIF: Bucket filled already'
  says: the deposit the leverage request makes reverts with 'Bucket filled already' at the block
  for:
  - evidence-3
  - what
- id: fifsel
  bytecode: '0x2f47e14277387d0038f3d8d704fd5b9bfd9fb50f'
  has: 47808411156108d557
  says: the FIF's deposit compares its own balance (SELFBALANCE) before the bucket test
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2fd5491-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy 0xb2fd5491 runs implementation 0xe5ef9ca45867810f61ac0397bf38de98302de72e (unverified code
    read at the block). The leverage function (selector 0x11c4d545) runs its EIP-712 request only when ecrecover
    returns a CREATOR_ROLE holder, and grantRole/revokeRole replace that role; one EOA holds CREATOR_ROLE and DEFAULT_ADMIN_ROLE
    and owns the ProxyAdmin, so the team that must rotate is the key holder itself. The signed path is dormant,
    not live: the CreditFIF the request names (0x7195a134) holds no ETH and the deposit reverts ''CreditFIF: Bucket
    filled already''; with the FIF funded the deposit succeeds, so a funded FIF reopens it, and whether another
    FIF reopens it is left unstated. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. One correction
    round: the first refuter showed the path is dormant, the card now says so and names what reopens it, and a fresh
    refuter read it cold and agreed. The code is unverified, so the card is a candidate at bytecode evidence. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the leverage request recovers with ecrecover against a CREATOR_ROLE holder that grantRole can replace, and the path is dormant because the CreditFIF holds no ETH, with a funded FIF named as what reopens it."
  claims: "9315a3aae0bfe2b892a1ecabaacdacba6975fab93f8510b054097cd02e57fd49"
related: []
---

## What happens

A leverage request runs only if its EIP-712 signature recovers to a CREATOR-role holder. It is dormant: the CreditFIF the request names holds no ETH and reverts 'Bucket filled already'; a funded FIF reopens it. Real code stops the signer until the role moves; an EIP-7702 delegation still signs.

## Evidence

- The code that runs carries selector 0x11c4d545 and the leverage-signature reverts: [implementation 0xe5ef9ca4](https://etherscan.io/address/0xe5ef9ca45867810f61ac0397bf38de98302de72e#code)
- CREATOR_ROLE's only member, 0xE7DFCf3D…, also holds DEFAULT_ADMIN_ROLE, which grantRole and revokeRole answer to: [this proxy](https://etherscan.io/address/0xb2fd54911e50513bb344e25bf83467ee9706a05d)
- The CreditFIF the request names, 0x7195a134…b44, holds no ETH and reverts 'Bucket filled already': [CreditFIF](https://etherscan.io/address/0x7195a1343263c6e134b6da32ebfbd42708629b44)

## Reviewer notes

### Mechanism

The proxy 0xb2fd5491 delegatecalls the unverified implementation 0xe5ef9ca4. The function with selector 0x11c4d545 builds an EIP-712 digest (domain 'SmartCredit' '0.2.3', chain id, this address; the struct names the caller) and recovers the signer with an ECDSA library that calls the ecrecover precompile at 0x01 with all gas. It then calls hasRole(CREATOR_ROLE, signer): running the code in a small EVM showed the AccessControl member slot keccak256(signer, keccak256(CREATOR_ROLE, 0) + 1) read, and the request rejected with 'SmartCredit: Invalid leverage signature' when it is zero, while zeroing the REBALANCER or LIQUIDATOR slot leaves it passing. Past the deadline and msg.value checks it calls the CreditFIF named by the request's last argument (changing that argument changes the call target). That FIF, a clone of 0x2f47e142, holds no ETH: its deposit compares its own balance with the amount and reverts 'CreditFIF: Bucket filled already'; with the FIF's balance overridden to 1 ETH the same deposit succeeds and pays 0.009 ETH to the proxy. grantRole and revokeRole, which DEFAULT_ADMIN_ROLE may call, rewrite the member slot.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the recover routine parses a 65- or 64-byte ECDSA signature and calls the ecrecover precompile; nothing in the path calls isValidSignature.
- Ruled out: a key fixed in the code or an immutable: the signer is read from the AccessControl member slot, and zeroing that slot (call with stateDiff) makes the same request fail.
- Ruled out: the caller as the signer: the same calldata from 0xE7DFCf3D (the signer itself) reverts 'Invalid leverage signature' because the digest names the caller.
- Ruled out: a direct, unsigned twin of the leverage act: the function always needs the signature, and the digest binds the caller.
- Ruled out: a pause or cap that closes the path: paused() is false, slot 1's low byte is 0, and CREATOR_ROLE has one member; the path is blocked by the FIF's empty balance and its bucket test.
- Ruled out: the other address that runs this code: this card is this address's own; the study lists two addresses on the code.
- Ruled out: another FIF: the request names the FIF, so another funded FIF may reopen the path; whether one exists is not established.
- Ruled out: the last use: the explorer's list of this address's 267 transactions back to March 2024 shows the last 0x11c4d545 call on 2024-04-19 (block 19,689,542, checked); the 63 calls in 90 days are rebalances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
