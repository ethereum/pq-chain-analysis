---
id: winnablespacks-90f6a08c-rotate-signer-before-migrating
format: 2
title: Winnables Packs signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; an admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  name: WinnablesPacks
  code: verified
  code_url: https://etherscan.io/address/0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key with setRole and revoke the old one before the signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  file: contracts/WinnablesPacks.sol
  lines:
  - 194
  - 197
  has: return ECDSA.recover(hash, signature);
  says: the signer of a claim is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  file: contracts/WinnablesPacks.sol
  lines:
  - 84
  - 92
  has: if (!_hasRole(signer, 1)) {
  says: withdraw pays ETH only when the recovered signer holds role 1
  for:
  - evidence-1
  - what
  - whose
- id: prize
  source: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  file: contracts/WinnablesPacks.sol
  lines:
  - 130
  - 140
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: claimERC20Prize pays a token prize to the caller after the role-1 signature check
  for:
  - evidence-1
  - what
  - whose
- id: deposit
  source: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  file: contracts/WinnablesPacks.sol
  lines:
  - 53
  - 55
  has: function deposit() external payable {
  says: users deposit ETH into the contract
  for:
  - whose
- id: setrole
  source: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  file: contracts/Roles.sol
  line: 41
  has: function setRole(address user, uint8 role, bool status) external virtual onlyRole(0) {
  says: a holder of role 0 can grant or revoke any role, including the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sweep
  source: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  file: contracts/WinnablesPacks.sol
  lines:
  - 202
  - 215
  has: function withdrawETH(uint256 amount) external onlyRole(0) {
  says: role 0 can withdraw tokens, NFTs and ETH without a signature
  for:
  - what
- id: role1
  call: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  fn: getRoles(address)(bytes32)
  args:
  - '0x70aaba1ecad6f05412783bb194701567d0760af0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 0x70aaba1e... holds role 1, the signer role
  for:
  - justification
  - what
- id: role1code
  code: '0x70aaba1ecad6f05412783bb194701567d0760af0'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: admin1
  call: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  fn: getRoles(address)(bytes32)
  args:
  - '0xd6d8da1a43ecf686265e5edacba4d1a11815f80b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xd6d8da1a... holds role 0, the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin2
  call: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  fn: getRoles(address)(bytes32)
  args:
  - '0x752cfcaebeb148726d2655b74d767de37c3b7850'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x752cfcae... holds role 0, the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin1code
  code: '0xd6d8da1a43ecf686265e5edacba4d1a11815f80b'
  is: empty
  says: the first admin has no code
  for:
  - evidence-2
- id: admin2code
  code: '0x752cfcaebeb148726d2655b74d767de37c3b7850'
  is: empty
  says: the second admin has no code
  for:
  - evidence-2
- id: admin1live
  nonce: '0xd6d8da1a43ecf686265e5edacba4d1a11815f80b'
  min: 600
  says: the first admin has sent transactions
  for:
  - notes
- id: grant1
  logs: '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  topic: '0x3e4657b0da61ffd251af36cb52bd766075e299a246b4cb5f3a200bdbdea2c093'
  from: 22839523
  to: 22841000
  count: 2
  says: the signer role was granted to 0x70aaba1e... and revoked from 0x36279fdd... in this range
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c'
  is: '780207133895189'
  says: the contract holds 0.00078 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90f6a08c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): WinnablesPacks pays withdrawals and prizes only on an
    ECDSA signature from a role-1 key (no code); two live role-0 admins can swap it with setRole and sweep assets
    without a signature, so nothing is locked. whose mixed. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; a role-gated ECDSA signer that a live admin can replace: a PQ-17 notice at INFORMATIONAL."
  claims: "afb581d27194552bed161078ae09b5955f9c5a781c10b48b7aef67343ab0cbe2"
related: []
---

## What happens

It pays ETH withdrawals and ERC-20 or NFT prizes when a key with its signer role signs the claim with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Admins can grant the role to a new key and withdraw the ETH, tokens and NFTs held.

## Evidence

- [withdraw](https://etherscan.io/address/0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c#code) recovers the signer with ECDSA and requires it to hold role 1; the prize claims do the same.
- [setRole](https://etherscan.io/address/0x90f6a08cdd536cffbd09e5cb4a093e8f62ba0e7c#code) lets any holder of role 0 grant or revoke a role; two accounts without code hold role 0.

## Reviewer notes

### Mechanism

withdraw, claimERC20Prize and claimNFTPrize (WinnablesPacks.sol lines 67-188) hash the claim with the contract id and msg.sender, recover the signer through _getSigner (lines 194-197, OpenZeppelin ECDSA.recover, which calls ecrecover with all gas) and revert unless _hasRole(signer, 1). Roles are bits in a private mapping (Roles.sol); setRole (line 41) is onlyRole(0). At block 26,438,999 getRoles shows 0x70aaba1e... holds role 1 (0x02) and has no code; 0xd6d8da1a... (nonce 610) and 0x752cfcae... (nonce 90) hold role 0 and have no code. The deployer 0xf9446621... and the first signer 0x36279fdd... hold no role any more (RoleUpdated logs show the first signer revoked at block 22,839,622 and the deployer at 24,350,014), so keys have been rotated before. Admin functions withdrawTokens, withdrawNFT and withdrawETH (lines 202-220) move funds out without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _getSigner only calls ECDSA.recover and compares the result with the role bits (lines 194-197, 84-88).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 152).
- Ruled out: funds locked by the change: role 0 admins can sweep ETH, tokens and NFTs without a signature (lines 202-220).
- Ruled out: use: the dossier shows no transaction calling the contract in the 90 days to the block; the last recovery it lists is at block 23,117,000. The card does not claim either, and does not claim the contract holds nothing: only its ETH balance (0.00078 ETH) was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
