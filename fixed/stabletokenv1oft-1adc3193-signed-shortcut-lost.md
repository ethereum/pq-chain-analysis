---
id: stabletokenv1oft-1adc3193-signed-shortcut-lost
format: 2
title: Permits on this token stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1adc3193a4b09c5973e5347cd9fc7bc2b9f04ed8'
  name: StableTokenV1OFT
  code: verified
  code_url: https://etherscan.io/address/0x0b5b6444d1aee259faebb2ba2167d2d421f5249e#code
  proxy_of: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x20a38e151f705ade2913cf004e23dba2db423f7f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they can call approve directly.
evidence_level: source
checks:
- id: supply
  call: '0x1adc3193a4b09c5973e5347cd9fc7bc2b9f04ed8'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens have been minted at this address at the block
  for:
  - what
- id: banned
  call: '0x1adc3193a4b09c5973e5347cd9fc7bc2b9f04ed8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'listBanned() returns an empty list: no account is banned at the block'
  data: '0xd86f098e'
  for:
  - evidence-2
- id: owner
  call: '0x1adc3193a4b09c5973e5347cd9fc7bc2b9f04ed8'
  fn: owner()(address)
  is: '0x37cd15376af5612d9c688d7f5a1c2ab20831703f'
  says: the owner, who can mint, ban or unban accounts and upgrade, is set at the block
  for:
  - what
- id: permit-recover
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: permit-bans
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: contracts/StableTokenV1OFT.sol
  lines:
  - 153
  - 158
  has: notBanned(owner)
  says: permit is refused when the caller, the owner or the spender is banned
  for:
  - evidence-2
- id: approve
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-override
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: contracts/StableTokenV1OFT.sol
  lines:
  - 133
  - 140
  has: return super.approve(spender, value);
  says: the token's approve adds only ban checks on the caller and the spender
  for:
  - evidence-2
  - what
- id: pause-update
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 36
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: pause gates only balance updates, not allowances
  for:
  - notes
- id: ban-setter
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: contracts/Bannable.sol
  line: 54
  has: function ban(address account) external onlyOwner {
  says: the owner can ban an account
  for:
  - notes
- id: unban-setter
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: contracts/Bannable.sol
  line: 67
  has: function unban(address account) external onlyOwner {
  says: the owner can unban an account
  for:
  - notes
- id: upgrade
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: contracts/StableTokenV1OFT.sol
  line: 169
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the token
  for:
  - notes
- id: mint
  source: '0x0b5b6444d1aee259faebb2ba2167d2d421f5249e'
  file: contracts/StableTokenV1OFT.sol
  lines:
  - 73
  - 74
  has: _mint(to, amount);
  says: the owner can mint tokens to an account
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
- who: r-1adc3193, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StableTokenV1OFT proxy, owner set, no tokens yet: permit ECDSA-only, approve the direct twin;
    the ban list, empty, blocks both alike. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the owner, approve direct; supply 0 and owner read; ban list empty read; mint by owner in source"
  claims: "1394b69fd7ce57c9ff64ea3c47a0a9505027e294c9fa100b1b8b85399ed82f14"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit that must recover the holder's own address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve by a direct call still works. No tokens exist yet; the owner can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x0b5b6444d1aee259faebb2ba2167d2d421f5249e#code) recovers the signer with ECDSA, requires it to be the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0x0b5b6444d1aee259faebb2ba2167d2d421f5249e#code) sets the caller's allowance with no signature; banned accounts can use neither path, and none is banned.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running StableTokenV1OFT (UUPS; _authorizeUpgrade is onlyOwner). permit (StableTokenV1OFT lines 153-161) applies notBanned to the caller, the owner and the spender, then calls ERC20PermitUpgradeable.permit (lines 47-70): deadline, the owner's nonce, ECDSA.recover (line 64; ecrecover at ECDSA.sol line 148), a revert unless the recovered address equals owner (line 65), then _approve. approve (lines 133-141) has the same ban checks on caller and spender and sets the caller's allowance (ERC20Upgradeable lines 143-146). Pause gates only _update (ERC20PausableUpgradeable line 36), so it stops neither permit nor approve. At the block the owner is set, the ban list is empty and the supply is zero: the signed path is live, but nobody holds tokens yet. The owner can mint (line 73) and ban or unban accounts (Bannable lines 54 and 67); a ban closes permit and approve alike for that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit compares the ECDSA result with owner and has no other branch (ERC20PermitUpgradeable lines 64-67); no SignatureChecker is in the source.
- Ruled out: an address not in use: this proxy holds the token's own state (an owner is set); the supply is zero at the block.
- Ruled out: a rated issue: nothing breaks with nobody migrating; ECDSA.recover forwards all gas to the precompile, and no party holds a permit that is checked later.
- Ruled out: the pause as a guard of the signed path: pause gates only _update, which permit and approve do not call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
