---
id: contract-da4bbd31-rotate-signer-before-migrating
format: 2
title: NFT staking stops if its signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the admin can grant the role to
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  code: bytecode
  code_url: https://etherscan.io/address/0xda4bbd31a9d362a4f959f9f4a07e486c271843e8#code
  proxy_of: '0x85cd4488cd9d89e2bb858ab38056d360b8048077'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: stake-sel
  selector: '0x85cd4488cd9d89e2bb858ab38056d360b8048077'
  fn: stakeNFTs(uint256[],bytes[])
  says: the implementation has stakeNFTs
  for:
  - evidence-1
  - what
- id: impl
  storage: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000085cd4488cd9d89e2bb858ab38056d360b8048077'
  says: the proxy runs the implementation 0x85cd4488
  for:
  - notes
- id: ecrec
  bytecode: '0x85cd4488cd9d89e2bb858ab38056d360b8048077'
  has: 602081039080840390855afa
  says: the implementation calls the recovery precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: ecdsa-msg
  bytecode: '0x85cd4488cd9d89e2bb858ab38056d360b8048077'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation carries OpenZeppelin's ECDSA revert text
  for:
  - evidence-1
  - what
- id: badsig
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  data: '0x280849d70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7b7c3b8c80fde62ccb490033c462f74c903ad78e'
  reverts_with: '0x8baa579f'
  says: the owner of token 1 staking it with a signature from a key without the signer role is refused with InvalidSignature
  for:
  - evidence-1
  - what
- id: signer-role
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xd2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  is: true
  says: 0xd2a8accb holds the signer role
  for:
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  is: true
  says: 0xd2a8accb holds the default admin role, which administers the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - notes
- id: granted
  logs: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 20293751
  to: 20293751
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x000000000000000000000000d2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  count: 1
  says: the signer role was granted to 0xd2a8accb at deployment
  for:
  - evidence-2
- id: grant
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  is: 0x
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'AccessControl: account 0x000000000000000000000000000000000000beef is missing role 0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an account without the admin role cannot grant the signer role
  for:
  - notes
- id: revoke-sel
  selector: '0x85cd4488cd9d89e2bb858ab38056d360b8048077'
  fn: revokeRole(bytes32,address)
  says: the implementation has revokeRole, by which the admin removes the old signer
  for:
  - action
- id: upgrade
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  data: '0x3659cfe600000000000000000000000085cd4488cd9d89e2bb858ab38056d360b8048077'
  from: '0xd2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  is: 0x
  says: 0xd2a8accb can upgrade the proxy
  for:
  - notes
- id: upgrade-other
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  data: '0x3659cfe600000000000000000000000085cd4488cd9d89e2bb858ab38056d360b8048077'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'AccessControl: account 0x000000000000000000000000000000000000beef is missing role 0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an upgrade needs the default admin role
  for:
  - notes
- id: signer-eoa
  code: '0xd2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xd2a8accb74ae422fd7f3cbb2d2d8c9d917543fe9'
  min: 55
  says: the signer account has sent transactions
  for:
  - notes
- id: unpaused
  call: '0xda4bbd31a9d362a4f959f9f4a07e486c271843e8'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-da4bbd31, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running unverified 0x85cd4488). PQ-17 INFORMATIONAL, a candidate (bytecode evidence):
    Rare Trump NFT stakeNFTs needs an ECDSA signature from a SIGNER_ROLE holder, no ERC-1271, no other way to stake;
    the one account holding admin and signer roles (keyless, 55 txs) can grant the role to a new key (passes). Holds
    nothing. The refuter disassembled the code and agrees.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "d654a1aebba683be1cc59e11aa0ac57188d4da3dbd629a96a32e1a8fd62564fa"
related: []
---

## What happens

This NFT contract stakes a holder's token only with an ECDSA signature from a key that holds its signer role. If that key's account moves to real code, staking stops until the admin grants the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [stakeNFTs](https://etherscan.io/address/0x85cd4488cd9d89e2bb858ab38056d360b8048077#code) recovers each signature with ECDSA and reverts with InvalidSignature when the signer lacks the role.
- [One account](https://etherscan.io/tx/0x92a0531bef2dafe257ecf1f3d84512245fec5b65089b184fb809ef9f195b9538) got the admin and signer roles at deployment, still holds both, and can grant the signer role.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified UUPS implementation (an ERC-721 with AccessControl). stakeNFTs(uint256[],bytes[]) (selector 0x280849d7) checks that the caller owns each token (NotOriginalOwner otherwise) and that it is not already staked, recovers the signature through OpenZeppelin ECDSA (a staticcall forwarding all gas), and requires the recovered address to hold SIGNER_ROLE (InvalidSignature otherwise); it then marks the token staked and transfers it to the contract. verifySignature(uint256,bytes) is the same check as a view. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, which the same EOA holds; that account calls grantRole and revokeRole directly, without a signature, so it can rotate the signer even after its own account takes real code. The same account passes the UUPS upgrade check. Read from a decompilation of the bytecode, backed by the calls listed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: the implementation has no other staking function and no ERC-1271 call; a random signature from the token holder reverts with InvalidSignature.
- Ruled out: a fixed gas amount: the recovery's staticcall forwards all gas (GAS opcode before STATICCALL), so no rated gas issue.
- Ruled out: an unset or contract key: the signer is an account with no code and 55 transactions at the block.
- Ruled out: the path being closed: the contract is not paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
