---
id: basedpowells-b1f0796b-rotate-signer-before-migrating
format: 2
title: NFT drop refuses mint requests signed by minters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a minter key moves to real code; the admin can grant the minter role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  name: BasedPowells
  code: verified
  code_url: https://etherscan.io/address/0xb1f0796b56ef7b90f6ee70437d71c0179938ff13#code
  copies: 1
  admin: '0xdb4483707d46d993438e3f7fc45b8ed28af52e55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 158
impact: liveness
action: Grant the minter role to a new signing key, and revoke the old one, before moving a minter's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC721.sol
  line: 56
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cansign
  source: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  file: src/BasedPowells.sol
  line: 293
  has: return hasRole(minterRole, _signer);
  says: only a holder of the minter role may sign mint requests
  for:
  - evidence-1
  - justification
  - what
- id: process
  source: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC721.sol
  lines:
  - 29
  - 30
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: verify accepts the request only if the recovered signer may sign
  for:
  - evidence-1
  - what
- id: grant
  source: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  file: node_modules/@thirdweb-dev/contracts/extension/Permissions.sol
  lines:
  - 81
  - 82
  has: function grantRole(bytes32 role, address account) public virtual override { _checkRole(_getRoleAdmin[role],
    msg.sender);
  says: a holder of a role's admin role can grant it
  for:
  - action
  - justification
- id: revoke
  source: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  file: node_modules/@thirdweb-dev/contracts/extension/Permissions.sol
  lines:
  - 97
  - 99
  has: function revokeRole(bytes32 role, address account) public virtual override { _checkRole(_getRoleAdmin[role],
    msg.sender); _revokeRole(role, account);
  says: a holder of a role's admin role can revoke it
  for:
  - action
- id: admin-role
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-live
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xdb4483707d46d993438e3f7fc45b8ed28af52e55'
  says: the DEFAULT_ADMIN_ROLE holder is 0xdb44…2e55
  for:
  - action
  - justification
- id: admin-nonce
  nonce: '0xdb4483707d46d993438e3f7fc45b8ed28af52e55'
  is: 17
  says: the admin account has sent transactions
  for:
  - notes
- id: minters
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 2
  says: two accounts hold the minter role
  for:
  - what
- id: minter-0
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xdb4483707d46d993438e3f7fc45b8ed28af52e55'
  says: the admin is a minter
  for:
  - what
- id: minter-1
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 1
  is: '0x4ddabd87f4e398f169eb2c5cc9c72b039fae4c30'
  says: 0x4dda…4c30 is the second minter
  for:
  - what
- id: minter-1-code
  code: '0x4ddabd87f4e398f169eb2c5cc9c72b039fae4c30'
  is: empty
  says: the second minter has no code
  for:
  - notes
- id: admin-code
  code: '0xdb4483707d46d993438e3f7fc45b8ed28af52e55'
  is: empty
  says: the admin has no code
  for:
  - notes
- id: minted
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: totalMinted()(uint256)
  is: 1722
  says: 1,722 tokens are minted
  for:
  - what
- id: max
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: maxTotalSupply()(uint32)
  is: 7777
  says: the cap is 7,777
  for:
  - what
- id: lazy
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: nextTokenIdToMint()(uint256)
  is: 7778
  says: tokens up to 7,777 are lazy-minted and can be claimed
  for:
  - notes
- id: claim-open
  call: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  fn: claimCondition()(uint256,uint256,uint256,uint256,bytes32,uint256,address,string)
  is:
  - 1691694000
  - 7777
  - 0
  - 300
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 30000000000000000
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  - ipfs://QmVu98eczZRpSYcF3UKYRDkHsM2RMQR62KUYmk29UDbWTP/0
  says: a public claim with no allowlist is open since 2023 at 0.03 ETH per token
  for:
  - what
- id: claim-fn
  source: '0xb1f0796b56ef7b90f6ee70437d71c0179938ff13'
  file: node_modules/@thirdweb-dev/contracts/extension/DropSinglePhase.sol
  line: 46
  has: verifyClaim(_dropMsgSender(), _quantity, _currency, _pricePerToken, _allowlistProof);
  says: claim checks the claim condition for the caller, with no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1f0796b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; admin can rotate the minter role; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA and accepts only hasRole(minterRole, signer) (SignatureMintERC721.sol:29-30,56; BasedPowells.sol:293); live admin 0xdb44 can grant and revoke it"
  claims: "30c722f0880b855d78496784f8940c2d1e3e3bda7de207622524eea6c4d93504"
related: []
---

## What happens

This NFT drop mints tokens on a request signed with ECDSA by an account holding its minter role; two accounts hold it, and 1,722 of 7,777 tokens are minted. A minter whose account moves to real code stops counting; an EIP-7702 delegation keeps working. A public paid claim does not need a signature.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xb1f0796b56ef7b90f6ee70437d71c0179938ff13#code) recovers the request's signer with ECDSA and accepts it only if it holds the minter role.

## Reviewer notes

### Mechanism

mintWithSignature (BasedPowells.sol line 200) calls _processRequest, which calls verify (SignatureMintERC721.sol lines 29-30): the EIP-712 hash of the request is recovered with ECDSA (line 56, OpenZeppelin-preset ECDSA calling ecrecover) and the request is accepted only when _canSignMintRequest(signer) holds, which is hasRole(minterRole, signer) (BasedPowells.sol line 293). There is no ERC-1271 branch. At the block the minter role has two members: 0xdb44...2e55 (also the only DEFAULT_ADMIN_ROLE holder and owner, an account without code with nonce 17) and 0x4dda...4c30 (no code, nonce 0). The minter role's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), so the admin can grantRole and revokeRole (Permissions.sol lines 81-99). Supply is not exhausted: 1,722 minted of a max of 7,777, and nextTokenIdToMint is 7,778. Beside the signed path, claim (DropSinglePhase) is open to anyone at 0.03 ETH per token since its start timestamp 1691694000, with 0 claimed through it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a minter with code: verify has no such branch (SignatureMintERC721.sol lines 29-30, 56).
- Ruled out: Key unset or already code: both minter-role members have no code at the block.
- Ruled out: Path closed: the minted count (1,722) is below maxTotalSupply (7,777) and lazy-minted supply reaches 7,777, so signed mints remain possible.
- Ruled out: Breaks by itself: the recovery goes through Solidity's ecrecover with all gas forwarded; the dossier lists no replay and no fixed gas amount.
- Ruled out: Direct path: the public claim needs no signature but charges the admin-set price; free mints (price 0) by request need a minter signature unless the admin sets a free claim condition.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
