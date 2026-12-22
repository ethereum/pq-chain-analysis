---
id: lazynft-5c477203-fixed-signer
format: 2
title: LazyNFT voucher redemptions stop if the minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter's account takes real code; the voucher's recipient sends the call, so the
  minter cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  name: LazyNFT
  code: verified
  code_url: https://etherscan.io/address/0x5c4772038757ae9603737f16ba2e0d2ff06e545d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a replacement contract with a new minter key before the minter's account takes real code.
evidence_level: source
checks:
- id: hash
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  lines:
  - 89
  - 96
  has: keccak256("NFTVoucher(uint256 tokenId,address recipient,string uri)")
  says: the signed digest is the EIP-712 hash of tokenId, recipient and uri
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  line: 114
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  lines:
  - 46
  - 48
  has: address signer = _verify(voucher);
  says: redeem first verifies the voucher and gets the signer address
  for:
  - what
- id: role
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  line: 51
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: the recovered address must hold MINTER_ROLE
  for:
  - evidence-1
  - what
- id: caller
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  line: 54
  has: require(msg.sender == voucher.recipient, "You are not authorized to redeem this code");
  says: only the voucher's recipient can send the redemption
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  lines:
  - 57
  - 61
  has: _transfer(signer, redeemer, voucher.tokenId);
  says: a valid redemption mints the token and transfers it to the redeemer
  for:
  - what
- id: ctor
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: contracts/LazyNFT.sol
  lines:
  - 19
  - 23
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor grants MINTER_ROLE to the minter argument only
  for:
  - action
  - evidence-2
  - what
- id: setup
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 205
  - 207
  has: _grantRole(role, account);
  says: _setupRole grants the role through _grantRole
  for:
  - action
  - evidence-2
  - what
- id: grant-internal
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 227
  - 232
  has: _roles[role].members[account] = true;
  says: _grantRole sets the member flag and no admin role
  for:
  - evidence-2
  - what
- id: grant
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: granting a role needs its admin role
  for:
  - action
  - evidence-2
  - what
- id: default-admin
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 57
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: DEFAULT_ADMIN_ROLE is the zero role
  for:
  - evidence-2
  - what
- id: ecdsa-zero
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - justification
  - what
- id: ecdsa-recover
  source: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 104
  - 108
  has: _throwError(error);
  says: recover reverts when the signature is invalid
  for:
  - what
- id: minter-role
  call: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xb25cb65fed4ceb0a40dbdcda19679caf41af489c'
  is: true
  says: the minter holds MINTER_ROLE at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admin-zero
  call: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of MINTER_ROLE is the zero role
  for:
  - action
  - evidence-2
  - what
- id: minter-no-admin
  call: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb25cb65fed4ceb0a40dbdcda19679caf41af489c'
  is: false
  says: the minter does not hold the admin role
  for:
  - action
  - evidence-2
  - what
- id: signer-cannot-call
  call: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: redeem(address,(uint256,address,string,bytes))
  args:
  - '0x00000000000000000000000000000000000000bb'
  - - 1
    - '0x00000000000000000000000000000000000000aa'
    - x
    - '0x208047f0e7ddde3ab701bb262492f6c4b262132d6328f7920d662857f39346203ead75b3e7744a547623fa20b81118aeedc7696fc8904dbc8b2526e4ce9f46581b'
  from: '0xb25cb65fed4ceb0a40dbdcda19679caf41af489c'
  override:
    '0x5c4772038757ae9603737f16ba2e0d2ff06e545d':
      stateDiff:
        '0x2992d43fcd896acb61415fad3fb3ded25dd936d1758ca5f902315cd1ff8e713e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: You are not authorized to redeem this code
  says: with a test key holding the role, a call from the minter for another account's voucher reverts at the recipient
    check
  for:
  - evidence-3
  - justification
  - what
- id: recipient-calls
  call: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: redeem(address,(uint256,address,string,bytes))(uint256)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - - 1
    - '0x00000000000000000000000000000000000000aa'
    - x
    - '0x208047f0e7ddde3ab701bb262492f6c4b262132d6328f7920d662857f39346203ead75b3e7744a547623fa20b81118aeedc7696fc8904dbc8b2526e4ce9f46581b'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x5c4772038757ae9603737f16ba2e0d2ff06e545d':
      stateDiff:
        '0x2992d43fcd896acb61415fad3fb3ded25dd936d1758ca5f902315cd1ff8e713e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '1'
  says: with a test key holding the role, the voucher's recipient reaches the check and returns token id 1
  for:
  - what
- id: minter-code
  code: '0xb25cb65fed4ceb0a40dbdcda19679caf41af489c'
  is: empty
  says: the minter account has no code at the block
  for:
  - action
  - evidence-3
- id: minter-nonce
  nonce: '0xb25cb65fed4ceb0a40dbdcda19679caf41af489c'
  is: 44
  says: the minter has sent 44 transactions
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-1271
  selector: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-setter
  selector: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner selector
  for:
  - evidence-2
  - what
- id: no-setminter
  selector: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: setMinter(address)
  absent: true
  says: the runtime code has no setMinter selector
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x5c4772038757ae9603737f16ba2e0d2ff06e545d'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip-vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch needs the signer's own code to run first in the transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c477203, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: LazyNFT: redeem requires msg.sender == voucher.recipient (LazyNFT.sol line 54) and recovers
    the voucher signer with ECDSA, requiring hasRole(MINTER_ROLE, signer). The constructor grants MINTER_ROLE only
    to the minter 0xb25c...489c and never DEFAULT_ADMIN_ROLE; getRoleAdmin(MINTER_ROLE) is 0x00 and no function
    grants roles, so the minter is fixed. The voucher''s recipient must send the call and the contract does not
    call the minter, so the minter''s code cannot run first to vouch: PQ-17 INFORMATIONAL migration notice, impact
    liveness, unfixed no-vouch under the lead''s interim on #209. signer-cannot-call and recipient-calls use eth_call
    state overrides to grant MINTER_ROLE to a test key, since the minter cannot sign a voucher. No setter, upgrade
    or ERC-1271. Refuter r-5c477203 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers the voucher signer and requires MINTER_ROLE held only by the constructor-set minter; the recipient sends redeem and cannot make it vouch (no-vouch); no other card covers it."
  claims: "88b7407862d2748105c042c71695a8cea813dc3079e53d374285b787f5f9fb34"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The voucher's recipient submits the voucher and loses the mint; the minter does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "0465bf1c0eaeb29930c57b82f6351b6d0d5edc4d984fbd6ffa119953dd8c86bc"
related: []
---

## What happens

LazyNFT mints a token when a voucher signed by its fixed minter is redeemed. If that key's account takes real code, every valid redemption reverts: the recipient loses the mint, the minter does not lose; EIP-7702 delegations still work. The recipient sends the call, so the minter cannot vouch.

## Evidence

- [redeem](https://etherscan.io/address/0x5c4772038757ae9603737f16ba2e0d2ff06e545d#code) checks the ECDSA signer holds MINTER_ROLE and the caller is the voucher's recipient.
- [The constructor](https://etherscan.io/address/0x5c4772038757ae9603737f16ba2e0d2ff06e545d#code) grants MINTER_ROLE to one minter and never the admin role; grantRole needs that admin role.
- The [minter](https://etherscan.io/address/0xb25cb65fed4ceb0a40dbdcda19679caf41af489c) has no code and 44 transactions at the block; its call for a voucher addressed to another account reverts.

## Reviewer notes

### Mechanism

Its constructor calls _setupRole(MINTER_ROLE, minter) (LazyNFT.sol 19-23); _setupRole calls _grantRole (AccessControl.sol 205-207), which sets only the member flag and no admin role (227-232). grantRole (144) requires getRoleAdmin(role); getRoleAdmin(MINTER_ROLE) reads 0x00 (DEFAULT_ADMIN_ROLE, 57), the minter does not hold it, and nothing else grants a role, so no function replaces the minter. redeem (LazyNFT.sol 46-67) calls _verify (112-115), which hashes tokenId, recipient and uri under EIP-712 (89-96) and calls ECDSA.recover (ECDSA.sol 104-108); it requires hasRole(MINTER_ROLE, signer) (51) and msg.sender == voucher.recipient (54), then mints tokenId to the signer (57), sets the URI (58) and transfers it to redeemer (61). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers); OpenZeppelin's tryRecover returns InvalidSignature for a zero answer (ECDSA.sol 171-174) and recover reverts, so every valid redemption fails once the minter has real code. The voucher's recipient loses the mint and the minter does not lose. The caller is the voucher's recipient, not the minter; redeem makes no call to the minter before the recovery, so the minter's code cannot run first to vouch. At the block the minter holds MINTER_ROLE, has no code and nonce 44; the contract's ETH balance is 0; activity is not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: redeem calls ECDSA.recover only; no isValidSignature selector in the runtime code.
- Ruled out: a way to replace the minter: the constructor grants MINTER_ROLE to the minter only; grantRole needs getRoleAdmin(MINTER_ROLE) = 0x00, which the minter lacks and no path grants; no setter or upgrade selector.
- Ruled out: an empty answer taken as a match: tryRecover returns InvalidSignature for a zero recovery and recover reverts (ECDSA.sol 171-174).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas; no replay of this address is in the dossier.
- Ruled out: PQ-15: the signature is checked in the same call that mints the token; nothing is stored for a later check.
- Ruled out: a direct path around the signature: redeem is the only function that mints.
- Ruled out: a dormant path: no pause, cap or expiry; the minter holds MINTER_ROLE at the block.
- Ruled out: a signer that can send the checking call: the voucher's recipient must be the caller (line 54); a call from the minter for another's voucher reverts 'You are not authorized to redeem this code'.
- Ruled out: the interim no-vouch reading: the voucher's recipient loses the mint and the minter (signer) does not lose; third-party holds (#3442, #3437; #4368).
- Ruled out: activity: not established; no use leads and no log scan was run.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
