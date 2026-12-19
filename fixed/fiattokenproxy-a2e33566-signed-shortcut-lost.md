---
id: fiattokenproxy-a2e33566-signed-shortcut-lost
format: 2
title: wBETH permit and transfer authorizations stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  name: WrapTokenV3ETH
  code: verified
  code_url: https://etherscan.io/address/0x9e021c9607bd3adb7424d3b25a2d35763ff180bb#code
  proxy_of: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  copies: 2
  family: 573c1a66d0702541fb4bcb0881e03034
  upgradeable: 'yes'
  admin: '0xa3ee6926edcce93bacf05f4222c243c4d9f6d853'
value:
  usd: 2716460
  whose: users
  basis: held
activity:
  txs_90d: 4623
impact: liveness
action: Tell holders whose accounts take real code to call approve and transfer directly; signed permits and authorizations
  stop for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  says: the proxy's implementation slot holds WrapTokenV3ETH
  for:
  - proxy_of
  - what
- id: impl-slot-src
  source: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  file: FiatTokenProxy.sol
  lines:
  - 305
  - 306
  has: IMPLEMENTATION_SLOT = 0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3
  says: the proxy delegates to the address in this slot
  for:
  - proxy_of
- id: admin-slot
  storage: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0xa3ee6926edcce93bacf05f4222c243c4d9f6d853'
  says: the proxy's admin slot is set
  for:
  - admin
  - upgradeable
- id: admin-slot-src
  source: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  file: FiatTokenProxy.sol
  lines:
  - 409
  - 410
  has: ADMIN_SLOT = 0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b
  says: the admin is kept in this slot
  for:
  - admin
- id: upgrade-fn
  source: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  file: FiatTokenProxy.sol
  line: 472
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: permit-recover
  source: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  file: centre-tokens/contracts/v2/EIP2612.sol
  lines:
  - 80
  - 85
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered signer to equal the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-recover
  source: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  file: centre-tokens/contracts/v2/EIP3009.sol
  lines:
  - 111
  - 117
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: a transfer authorization requires the recovered signer to equal the payer, then moves its tokens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  file: centre-tokens/contracts/util/ECRecover.sol
  lines:
  - 70
  - 71
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile, and a zero result reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  file: centre-tokens/contracts/v1/FiatTokenV1.sol
  lines:
  - 208
  - 218
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  file: centre-tokens/contracts/v1/FiatTokenV1.sol
  lines:
  - 272
  - 282
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-mint
  source: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  file: contracts/wrapped-tokens/staking/upgrade/WrapTokenV3ETH.sol
  lines:
  - 22
  - 28
  has: _mint(msg.sender, wBETHAmount);
  says: deposit takes the sender's ETH and mints wBETH to it
  for:
  - whose
- id: name
  call: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  fn: name()(string)
  is: Wrapped Binance Beacon ETH
  says: the token's name at the block
  for:
  - what
- id: symbol
  call: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  fn: symbol()(string)
  is: wBETH
  says: the token's symbol at the block
  for:
  - what
- id: supply
  call: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  fn: totalSupply()(uint256)
  is: '3305327288934137700135859'
  says: 'wBETH outstanding at the block: the proxy is in use'
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  is: '1505330554788530875409'
  says: the proxy holds about 1,505 ETH from deposits
  for:
  - whose
- id: not-paused
  call: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xa2e3356610840701bdf5611a53974510ae27e2e1'
  fn: owner()(address)
  is: '0x099d699c07bbc8ee6eb5703746063e04b2aa62a7'
  says: the token's owner() is the address the tool reads as admin
  for:
  - notes
- id: impl-unused-name
  call: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  fn: name()(string)
  is: ''
  says: the implementation address has no name of its own
  for:
  - notes
- id: impl-unused-supply
  call: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation address has no tokens outstanding
  for:
  - notes
- id: no-1271
  bytecode: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: permit-sel
  selector: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the implementation code
  for:
  - notes
- id: twa-sel
  selector: '0x9e021c9607bd3adb7424d3b25a2d35763ff180bb'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: transferWithAuthorization is in the implementation code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a2e33566, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: wBETH (''Wrapped Binance Beacon ETH''): FiatTokenProxy whose zeppelinos implementation slot holds
    the verified WrapTokenV3ETH 0x9e02...80bb (Circle FiatTokenV2_1 code). permit, transferWithAuthorization, receiveWithAuthorization
    and cancelAuthorization check ECDSA only (ECRecover.recover, reverts on a zero result), with no ERC-1271 selector;
    approve and transfer do the same acts with no signature under the same pause and blacklist checks (not paused).
    Re-rated LOW -> INFORMATIONAL PQ-19 migration notice, impact liveness. The author stated the proxy''s upgrade
    admin as 0xa3ee...d853 (zeppelinos admin slot, a live EOA) under facts with a storage check, replacing the tool''s
    0x099d...62a7, which is the token''s owner/pauser/blacklister; the refuter confirmed admin() returns 0xa3ee...d853.
    1,505.33 ETH held from users'' deposits. The other address sharing the code is the implementation itself (empty
    name, zero supply), so no row is added. Refuter agreed with no objection.'
related: []
---

## What happens

wBETH (Wrapped Binance Beacon ETH) lets a holder approve or pay with an ECDSA signature (permit, transfer authorizations) or call approve and transfer itself. A holder whose account takes real code loses the signed paths and keeps the direct ones; an EIP-7702 delegation keeps both.

## Evidence

- [permit and authorizations](https://etherscan.io/address/0x9e021c9607bd3adb7424d3b25a2d35763ff180bb#code) require the ECDSA-recovered signer to equal the owner or payer, with no ERC-1271 path.
- [approve and transfer](https://etherscan.io/address/0x9e021c9607bd3adb7424d3b25a2d35763ff180bb#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy keeps its implementation in the zeppelinos slot (0x7050c9e0...), which holds WrapTokenV3ETH 0x9e021c96...80bb, a Circle FiatTokenV2_1 derivative. permit (FiatTokenV2 lines 190-200, EIP2612.sol lines 61-86) requires EIP712.recover(...) == owner, then sets the allowance. transferWithAuthorization and receiveWithAuthorization (EIP3009.sol lines 89-164) require the recovered signer to equal from, then transfer from's tokens; receiveWithAuthorization also requires the caller to be the payee. cancelAuthorization (lines 174-195) requires the signer to be the authorizer. All go through ECRecover.recover, which calls ecrecover with all gas and reverts on a zero result (lines 70-71). Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so these paths revert for it; an EIP-7702 delegation still recovers. approve (FiatTokenV1 lines 208-218) and transfer (lines 272-282) act for msg.sender with no signature, under the same pause and blacklist modifiers as the signed paths, so the holder keeps both acts by calling directly. The proxy holds 1,505 ETH from deposit (WrapTokenV3ETH line 28 mints wBETH to the depositor); the token is not paused at the block. Proxy admin (upgrades) is 0xa3ee...d853; the token's owner() is 0x099d...62a7.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a holder with code: every signed function calls only ECRecover.recover; neither 0x1626ba7e nor 0x20c13b0b is in the implementation code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas; the dossier lists no replays for this code.
- Ruled out: a signature others rely on: a payer can void an authorization by cancelAuthorization or by moving its balance; a permit only sets an allowance.
- Ruled out: cancelAuthorization lost: an authorization signed before the holder takes real code no longer recovers to it, so nothing is left to cancel.
- Ruled out: a pause or blacklist closing only the signed paths: both kinds carry the same modifiers, and paused() is false.
- Ruled out: unused implementation: this proxy is in use (3.3 million wBETH); the other address with this code is the implementation itself (name empty, supply 0).
- Ruled out: the tool's admin 0x099d...62a7 is owner(); the upgrade admin is the zeppelinos admin slot, 0xa3ee...d853.
- Ruled out: filed FiatToken cards (fiattoken-0489a4ed, stablecoinv2-c5f0f7b6): same INFORMATIONAL reading; this code has no ERC-1271 route for authorizations.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-07: header facts re-read after the tool learned the ZeppelinOS proxy slots: name is the implementation's (was the proxy's).
