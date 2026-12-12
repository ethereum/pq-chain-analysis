---
id: tokenerc20-b600c54d-signed-shortcut-lost
format: 2
title: KLR holders and minter whose accounts take real code lose their signed paths
status: confirmed
severity: INFORMATIONAL
justification: Holders and the minter lose only the signed way, and only by moving to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0x99000870988e4b7de36bfa9238a63bb0eeb99362#code
  proxy_of: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  copies: 468
  family: bde87a66c1969f86ed5da0ba58a1cfff
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint with mintTo if the minter's account takes real code; tell holders that permit and delegateBySig stop
  if theirs does.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  has: 363d3d373d3d3d363d7399000870988e4b7de36bfa9238a63bb0eeb993625af4
  says: the address is a minimal clone that delegates every call to the fixed implementation 0x9900…9362
  for:
  - evidence-1
  - evidence-2
  - upgradeable
- id: clone-size
  code: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  is: contract
  bytes: 45
  says: the address runs 45 bytes of clone code, with no storage-held implementation
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - upgradeable
- id: no-1271
  bytecode: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 189
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-3
  - justification
  - what
- id: delegate-body
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - evidence-3
  - justification
  - what
- id: approve-fn
  selector: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-3
- id: delegate-fn
  selector: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - evidence-3
- id: symbol
  call: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  fn: symbol()(string)
  is: KLR
  says: the token's symbol is KLR
  for:
  - what
- id: supply
  call: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: minter-count
  call: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: MINTER_ROLE has one member
  for:
  - what
- id: minter
  call: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x672496468038fae72d64bcc3cd62bb3407977c15'
  says: the minter is 0x6724…7c15
  for:
  - what
- id: admin
  call: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x672496468038fae72d64bcc3cd62bb3407977c15'
  says: the same account is the admin, who can grant MINTER_ROLE
  for:
  - notes
- id: minter-eoa
  code: '0x672496468038fae72d64bcc3cd62bb3407977c15'
  is: empty
  says: the minter's account has no code
  for:
  - what
- id: minter-live
  nonce: '0x672496468038fae72d64bcc3cd62bb3407977c15'
  min: 14
  says: the minter has sent transactions
  for:
  - what
- id: mintto
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 164
  - 166
  has: require(hasRole(MINTER_ROLE, _msgSender()), "not minter.");
  says: a MINTER_ROLE holder mints directly with mintTo
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-sig
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 172
  has: hasRole(MINTER_ROLE, signer)
  says: a signed mint request needs a signer holding MINTER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfers-open
  call: '0xb600c54dc2dec8487c70fec6e6db0acfa7f8d590'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8502233096d909befbda0999bb8ea2f3a6be3c138b9fbf003752a4c8bce86f6c'
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: transfers are not restricted
  for:
  - notes
- id: mint-recover
  source: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 259
  has: _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature)
  says: a mint request's signer is recovered with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintto-fn
  selector: '0x99000870988e4b7de36bfa9238a63bb0eeb99362'
  fn: mintTo(address,uint256)
  says: the code has a direct mintTo
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b600c54d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: KLR (TokenERC20 clone) holders lose permit/delegateBySig and the minter
    loses signed mint requests if their accounts take real code; approve/delegate/mintTo remain; card corrected
    after the refuter''s objection, refuter re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KLR holders and minter whose accounts take real code lose their signed paths: all 26 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card c"
  claims: "4e008f1d658dc4af1436ae722154ffd021b69d725d6fa5a6725f320be845669b"
related: []
---

## What happens

KLR lets a holder approve and delegate votes by ECDSA signature or by direct call, and its minter sign mint requests or call mintTo. No tokens exist yet; the one minter has no real code. Whoever takes real code loses the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x99000870988e4b7de36bfa9238a63bb0eeb99362#code) recover the signer with ECDSA and act for that holder; the code never asks the holder's account.
- [mintWithSignature](https://etherscan.io/address/0x99000870988e4b7de36bfa9238a63bb0eeb99362#code) recovers the request's signer with ECDSA and requires it to hold the minter role.
- [approve, delegate and mintTo](https://etherscan.io/address/0x99000870988e4b7de36bfa9238a63bb0eeb99362#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

A 45-byte clone delegates every call to the fixed implementation 0x9900…9362, which has no upgrade function. permit (ERC20PermitUpgradeable, lines 56-75) recovers the signer with ECDSA (line 71) and requires it to equal the owner (line 72). delegateBySig (ERC20VotesUpgradeable, lines 173-190) recovers the signer (line 182) and delegates its votes (line 189). mintWithSignature (TokenERC20, lines 176-185) recovers the request's signer with ECDSA (line 259) and requires it to hold MINTER_ROLE (line 172). approve, delegate and mintTo (TokenERC20, lines 164-166) act for the caller with no signature. State: totalSupply is 0 and no ETH is held, so permit and delegateBySig are dormant; the minter is the only key with a signed path in use. The only MINTER_ROLE and DEFAULT_ADMIN_ROLE member is the EOA 0x6724…7c15 (nonce 14); it can mint, or grant MINTER_ROLE to another key. Transfers are open (address zero holds TRANSFER_ROLE), which the admin can revoke. Under EIP-8151 a signer with real code recovers no address, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 468 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and the ECDSA library has no such branch.
- Ruled out: a closed path: totalSupply is 0 but the minter EOA 0x6724…7c15 has no real code and has sent 14 transactions, and can mint at any time; the path is dormant, not closed.
- Ruled out: money at stake: totalSupply is 0 and the address holds no ETH, so whose is left empty.
- Ruled out: a gas fault: the ECDSA library forwards all gas to the precompile; the dossier lists no replay for this code.
- Ruled out: other copies of this code (467 more addresses in the family): each has its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
