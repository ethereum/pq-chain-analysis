---
id: contract-5a938a4a-rotate-signer-before-migrating
format: 2
title: Bushido Legends claim signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer key moves to real code; the admin can grant the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  code: bytecode
  code_url: https://etherscan.io/address/0x5a938a4af4f43cd153c92c3be73154da121a8c8e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 15
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sigok
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  data: '0x5545b30b0000000000000000000000006fb3184745180bfe5c38ee5a592010f1720b39c1000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000001e84800000000000000000000000000000000000000000000000000000000000000041be7b5f8d890bb9db942203c65821036f37810ea2fb1d1b8ceb3f380aa07766635099d0eff013acc92474a0a23732d617987704f4f5e25adf416573243a8970ed1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6fB3184745180bFE5C38EE5A592010f1720b39c1'
  at: 23541570
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the real signed claim of block 23,541,571 passes the block before
  for:
  - evidence-1
  - what
- id: revoked
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  data: '0x5545b30b0000000000000000000000006fb3184745180bfe5c38ee5a592010f1720b39c1000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000001e84800000000000000000000000000000000000000000000000000000000000000041be7b5f8d890bb9db942203c65821036f37810ea2fb1d1b8ceb3f380aa07766635099d0eff013acc92474a0a23732d617987704f4f5e25adf416573243a8970ed1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6fB3184745180bFE5C38EE5A592010f1720b39c1'
  at: 23541570
  override:
    '0x5a938a4af4f43cd153c92c3be73154da121a8c8e':
      stateDiff:
        '0x6071762373fb426dc9e5dadc51036c35e0f99e40db9f5c4eb14518415e2f5fd5': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xca31867a'
  says: the same claim reverts with UnauthorizedSigner when the recovered signer lacks the signer role
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x55ca4a8aeeec0f253a983725792b1e10034dcbdc'
  is: 'true'
  says: the key recovered in real claims holds the signer role at the block
  for:
  - what
- id: roleadmin
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - evidence-2
- id: admin
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d353d68bcb7545771f8a567bc93fea23b43752a'
  is: 'true'
  says: 0x8d353d68 holds the default admin role at the block
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x8d353d68bcb7545771f8a567bc93fea23b43752a'
  min: 20
  says: the admin account has sent transactions
  for:
  - notes
- id: grant
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x8d353d68bcb7545771f8a567bc93fea23b43752a'
  is: 0x
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nongrant
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x55ca4a8aeeec0f253a983725792b1e10034dcbdc'
  reverts_with: '0xe2517d3f'
  says: the signer itself cannot grant the role
  for:
  - notes
- id: no1271
  selector: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x55ca4a8aeeec0f253a983725792b1e10034dcbdc'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  is: '15278322'
  says: the contract holds 15.278322 USDT
  for:
  - whose
- id: reserve-now
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: erc20Reserves(address)(uint256)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '11278322'
  says: 11.278322 USDT is unbound reserve
  for:
  - whose
- id: bound-2
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: getNFTTokenAmount(uint256,address)(uint256)
  args:
  - '2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '1000000'
  says: 1 USDT bound to NFT 2
  for:
  - whose
- id: bound-10
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: getNFTTokenAmount(uint256,address)(uint256)
  args:
  - '10'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '2000000'
  says: 2 USDT bound to NFT 10
  for:
  - whose
- id: bound-11
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: getNFTTokenAmount(uint256,address)(uint256)
  args:
  - '11'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '1000000'
  says: 1 USDT bound to NFT 11
  for:
  - whose
- id: owner-2
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  is: '0x2feef4dd8ff6c09b69812fe861880a5677ae4a8d'
  says: NFT 2 is held by a user
  for:
  - whose
- id: owner-10
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: ownerOf(uint256)(address)
  args:
  - '10'
  is: '0xdcfa6a07067b50241ec820a07f0062dd3c5239d2'
  says: NFT 10 is held by a user
  for:
  - whose
- id: owner-11
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  fn: ownerOf(uint256)(address)
  args:
  - '11'
  is: '0x93724236644e943e0db61efc2116441d9a9aa4df'
  says: NFT 11 is held by a user
  for:
  - whose
- id: recover-ok
  call: '0x5a938a4af4f43cd153c92c3be73154da121a8c8e'
  data: '0x4c39756b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000ac17f20000000000000000000000008d353d68bcb7545771f8a567bc93fea23b43752a'
  from: '0x8d353d68bcb7545771f8a567bc93fea23b43752a'
  is: 0x
  says: the admin can recover the whole unbound reserve, so that part is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a938a4a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says not established; it should say mixed: 4 USDT bound to three holders'' NFTs
    and 11.28 USDT operator reserve the admin can recover (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified ''Bushido Legends'' NFT contract whose claims bind USDT it holds to a new NFT when
    a key with SIGNER_ROLE signs the claim; a zero recovery is refused and there is no ERC-1271 path. The admin,
    a live account with no code, can grant the role to a new key. Dormant since the last recorded claims (blocks
    23,541,571 to 23,546,530), no call in 90 days. Re-rated LOW to INFORMATIONAL (PQ-17): nothing breaks unless
    the signer''s account takes real code. Bytecode evidence (a real claim re-run passes, and reverts once the signer''s
    role is cleared by override), so the card stays a candidate. Author and refuter agree on mechanism, rating and
    action; reader''s correction on the refuter''s objection: whose is mixed, not unestablished, since of the 15.28
    USDT held 11.28 is reserve the admin can recover and 4 is bound to three users'' NFTs, with the refuter''s checks
    added.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real claim passes and reverts with UnauthorizedSigner when the role is cleared, the live admin can grantRole, and the bytecode has no isValidSignature or paused() selector"
  claims: "98beb815b7b32f60f539e26086bc544c1ba67fe39c03baaef69f6c5128e61f26"
related: []
---

## What happens

This NFT contract lets a user claim an NFT, with USDT it holds bound to it, when a key with the signer role signs the claim. If that key's account takes real code, claims stop; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

## Evidence

- [A real claim](https://etherscan.io/tx/0x265b243261243a1bbb4081388be56d12ce8ff07c33ab523032f43e193ad307e2) passes with the signer's signature, and fails once the signer's role is removed.
- The [contract's code](https://etherscan.io/address/0x5a938a4af4f43cd153c92c3be73154da121a8c8e#code) has no ERC-1271 check, and its admin can grant the signer role.

## Reviewer notes

### Mechanism

Unverified bytecode. claimWithSignature and claimWithTokensAndSignature recover a signature over a claim and require the recovered address to hold SIGNER_ROLE (AccessControl), else revert UnauthorizedSigner() (0xca31867a). The real claim of block 23,541,571 (NFT 4 with 2 USDT bound) re-run at block 23,541,570 returns 4; with the signer's role slot cleared by a state override it reverts with UnauthorizedSigner, so the role check of the recovered address decides it. SIGNER_ROLE is held at the block by 0x55ca4a8a... (an account with no code, nonce 0), granted at deployment by 0x8d353d68... The role admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE, held by 0x8d353d68... (no code, nonce 20); a grantRole call from it succeeds at the block, from the signer it reverts. The admin also holds MINTER_ROLE (safeMint, safeMintWithTokens), so it can mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: A dead admin: the admin is an account with no code and nonce 20 that holds DEFAULT_ADMIN_ROLE at the block, and grantRole from it succeeds.
- Ruled out: A rated issue: no replays are recorded for this code and no fixed gas amount was found by the scanner; the claim is a user's own transaction checked once, not a signature held by another party.
- Ruled out: Use: the dossier lists no call in the 90 days to the block; the recorded recoveries are 5 claims between blocks 23,541,571 and 23,546,530. The signed path is still open: nothing pauses it that I found.
- Ruled out: whose: of the 15.278322 USDT held, 11.278322 is unbound reserve the admin can recover with recoverFunds (operator's), and 4 USDT is bound to NFTs 2, 10 and 11, held by three users: mixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
