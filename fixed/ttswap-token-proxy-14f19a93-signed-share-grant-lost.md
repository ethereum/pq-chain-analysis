---
id: ttswap-token-proxy-14f19a93-signed-share-grant-lost
format: 2
title: TTSwap Token admins whose accounts take real code lose signed share grants
status: confirmed
severity: INFORMATIONAL
justification: Only a token admin that moves its own account to real code loses signed grants; addShare stays open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  name: TTSwap_Token_Proxy
  code: verified
  code_url: https://etherscan.io/address/0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have token admins grant shares with addShare instead of signing permitShare once their accounts take real
  code.
evidence_level: source
checks:
- id: ps-verify
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  line: 641
  has: signature.verify(
  says: permitShare verifies a signature over the share terms
  for:
  - what
- id: ps-admin
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  line: 651
  has: 'userConfig[signer].isTokenAdmin() ? signer : address(0)'
  says: the expected signer is the named address only if it holds the token admin role
  for:
  - evidence-1
  - justification
  - what
- id: ps-grant
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  line: 653
  has: _addShare(_share, msg.sender);
  says: after the signature check the share is granted to the caller
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/libraries/L_SignatureVerification.sol
  lines:
  - 54
  - 56
  has: if (signer != claimedSigner) revert InvalidSigner();
  says: verify recovers with ecrecover only and requires the recovered address to equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: addshare
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  lines:
  - 305
  - 311
  has: if (!userConfig[msg.sender].isTokenAdmin()) revert TTSwapError(63);
  says: addShare lets a token admin grant a share to a named owner by a direct call, through the same _addShare
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlymain
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  line: 85
  has: if (!ttstokenconfig.ismain()) revert TTSwapError(61);
  says: addShare's onlymain guard needs ttstokenconfig to mark the main chain
  for:
  - action
  - evidence-2
- id: ismain-bit
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/libraries/L_TTSTokenConfig.sol
  line: 15
  has: b := shr(255, config)
  says: ismain is the top bit of ttstokenconfig
  for:
  - notes
- id: setratio
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/libraries/L_TTSTokenConfig.sol
  line: 45
  has: config := shl(32, shr(32, config))
  says: setratio keeps the upper bits of ttstokenconfig, the main-chain bit included
  for:
  - notes
- id: set-admin
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  lines:
  - 110
  - 112
  has: userConfig[_recipient] = userConfig[_recipient].setTokenAdmin(result);
  says: a DAO admin grants or revokes the token admin role
  for:
  - notes
- id: fallback
  source: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  file: src/TTSwap_Token_Proxy.sol
  lines:
  - 56
  - 61
  has: let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call it does not define to the stored implementation
  for:
  - evidence-3
- id: impl-slot
  storage: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  slot: '0x6'
  is: '0x0000000000000000000000009fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  says: at the block the proxy runs the TTSwap_Token code at 0x9fa8…f1a1, and the implementation is not zero
  for:
  - evidence-3
- id: config
  call: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  fn: ttstokenconfig()(uint256)
  args: []
  is: '57896044618658097711785492504343953926634992332820282019728792003956564819968'
  says: at the block ttstokenconfig is 2**255, its top bit set, so addShare's main-chain guard passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: left
  call: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  fn: left_share()(uint128)
  args: []
  is: '45000000000000000000'
  says: at the block left_share is 45e18, the starting value the source sets
  for:
  - notes
- id: left-start
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/TTSwap_Token.sol
  line: 43
  has: uint128 public override left_share = 45_000_000_000_000_000_000;
  says: left_share starts at 45e18 in the source
  for:
  - notes
- id: dao
  call: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  fn: userConfig(address)(uint256)
  args:
  - '0x7dd021acb5c550e60a0d175ef3648da28ea02893'
  is: '112173586448650064316584391727166410732855297644839296413224534507665844338688'
  says: at the block userConfig of 0x7dd0…2893 has bits 251 to 255 set, bits 254 and 255 among them
  for:
  - action
- id: bit-dao
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/libraries/L_UserConfig.sol
  line: 25
  has: return (config&(1 << 255))>0;
  says: isDAOAdmin is bit 255 of userConfig
  for:
  - notes
- id: bit-token
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/libraries/L_UserConfig.sol
  line: 38
  has: return (config&uint256(2**254))>0;
  says: isTokenAdmin is bit 254 of userConfig
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14f19a93, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TTSwap Token''s permitShare grants a share only when ecrecover returns a token admin; a token admin
    can make the same grant directly with addShare, open on the main chain this token is set to, and the known admin
    is an account without code. A signed shortcut with a direct twin: moved from LOW PQ-17 to INFORMATIONAL PQ-19
    (issue signed-share-grant-lost); confirmed. The refuter agreed after one read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitShare needs ecrecover to return a token admin (ps-admin, ecrecover); addShare gives the same grant directly and is open on main chain (addshare, onlymain, config); related to the permit card"
  claims: "cffb2c7c672b0bca660da27c7890e0108aa6efcab3d07c57758c4723bb93cecb"
related: [ttswap-token-proxy-14f19a93-signed-shortcut-lost]
---

## What happens

TTSwap Token grants a caller a share when it shows an ECDSA signature of a token admin; a token admin can also grant it directly with addShare. A token admin whose account takes real code can no longer sign grants; addShare still works, and an EIP-7702 delegation keeps signing working.

## Evidence

- [permitShare](https://etherscan.io/address/0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1#code) grants the share only when ecrecover returns the named signer and that signer is a token admin.
- [addShare](https://etherscan.io/address/0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1#code) lets a token admin grant the same share by a direct call on the main chain, which this token is set to.
- The [token](https://etherscan.io/address/0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261#code) forwards these calls to that code.

## Reviewer notes

### Mechanism

The address is TTSwap_Token_Proxy; its fallback delegatecalls the implementation in slot 6, TTSwap_Token. permitShare (lines 633-654) checks the caller's deadline, hashes the share terms with the caller, its current share and its nonce, and calls L_SignatureVerification.verify with the named signer if userConfig marks it a token admin, else address(0). verify recovers with ecrecover, reverts on a zero result and requires the recovered address to equal that signer (lines 54-56). Then _addShare grants the share to the caller within left_share and the metric caps. addShare (lines 305-312) runs the same _addShare for any owner a token admin names, by a direct call, behind onlymain, which needs the top bit of ttstokenconfig; setratio, the only writer of ttstokenconfig in this code, keeps that bit (L_TTSTokenConfig line 45). At the block ttstokenconfig is 2**255, so onlymain passes and the direct path is open. At the block 0x7dd0…2893 has bits 255 (DAO admin) and 254 (token admin) of userConfig set, by the L_UserConfig layout, so it can call addShare itself and, as DAO admin, grant the token admin role to another key with setTokenAdmin. left_share is 45e18 at the block, its starting value. A token admin whose account takes real code no longer recovers under EIP-8151 and loses only the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verify only recovers with ecrecover (L_SignatureVerification lines 29-57).
- Ruled out: a zero signer: a signer without the token admin role is replaced by address(0), and verify reverts on a zero recovery (line 55).
- Ruled out: a key that must be rotated (the row's old root issue): a DAO admin can replace token admins with setTokenAdmin (lines 110-112), but the same grant stays open to the admin by addShare, so the code shows a signed shortcut, not a lost signer.
- Ruled out: the holders' permit: filed as its own card for this address; not this card.
- Ruled out: a gas budget fixed in the code: verify calls ecrecover as a builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
