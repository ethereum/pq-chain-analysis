---
id: pendleusdesy-ca4fe886-signed-shortcut-lost
format: 2
title: Dormant SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  name: PendleUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xca4fe88658073cadafd40045ba1c170a684d6e78#code
  copies: 4
  family: 0f3c1c699fabf57bb514ebb41ddbb6fc
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's USDe and mint shares to any receiver
  for:
  - what
- id: pause-gate
  source: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: name
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: name()(string)
  is: SY Ethena USDe
  says: the token's name at the block
  for:
  - notes
- id: ytok
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: yieldToken()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the token wraps USDe
  for:
  - what
- id: owner
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the token's owner at the block
  for:
  - notes
- id: not-paused
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: paused()(bool)
  is: 'false'
  says: 'the token is not paused: deposits stay open'
  for:
  - what
- id: cap
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: supplyCap()(uint256)
  is: '1000000000000000000000000'
  says: the supply cap is 1,000,000 SY
  for:
  - what
- id: supply
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: 1 SY is outstanding at the block
  for:
  - what
  - whose
- id: usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  is: '1000000000000000000'
  says: the token holds 1 USDe, backing the 1 SY
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: seed-logs
  logs: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 19317483
  to: 19317483
  count: 3
  has: 39cd9cb33da6b5eb2a22cbe0a07647e2c3c76d23
  says: at block 19,317,483 the 1 SY is minted and passed on in two Transfers
  for:
  - notes
- id: first-owner
  logs: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 19317478
  to: 19317478
  count: 1
  has: 1fccc097db89a86bfc474a1028f93958295b1fb7
  says: at block 19,317,478 ownership passes from 0x1fccc097, the token's first owner
  for:
  - whose
- id: yt-bal
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2eb42c5a9554583c92891b930eb128e306dec096'
  is: '500000000000000000'
  says: the YT holds 0.5 SY
  for:
  - what
  - whose
- id: yt-name
  call: '0x2eb42c5a9554583c92891b930eb128e306dec096'
  fn: name()(string)
  is: YT Ethena USDe 25APR2024
  says: the holder 0x2eb42c5a is Pendle's YT Ethena USDe 25APR2024
  for:
  - what
- id: yt-sy
  call: '0x2eb42c5a9554583c92891b930eb128e306dec096'
  fn: SY()(address)
  is: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  says: the YT's SY is this token
  for:
  - notes
- id: yt-expired
  call: '0x2eb42c5a9554583c92891b930eb128e306dec096'
  fn: isExpired()(bool)
  is: 'true'
  says: the YT has expired
  for:
  - what
- id: yt-expiry
  call: '0x2eb42c5a9554583c92891b930eb128e306dec096'
  fn: expiry()(uint256)
  is: '1714003200'
  says: its expiry is 2024-04-25 00:00 UTC
  for:
  - what
- id: yt-supply
  call: '0x2eb42c5a9554583c92891b930eb128e306dec096'
  fn: totalSupply()(uint256)
  is: '500000000000000000'
  says: 0.5 YT is outstanding
  for:
  - whose
- id: yt-key
  call: '0x2eb42c5a9554583c92891b930eb128e306dec096'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  is: '500000000000000000'
  says: 0x1fccc097 holds the whole YT supply
  for:
  - whose
- id: mkt-bal
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  is: '500000000000000000'
  says: the market holds the other 0.5 SY
  for:
  - what
  - whose
- id: mkt-name
  call: '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  fn: name()(string)
  is: Pendle Market
  says: the holder 0x4bafdf59 is a Pendle Market
  for:
  - what
- id: mkt-tokens
  call: '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  fn: readTokens()(address,address,address)
  is:
  - '0xca4FE88658073CAdafD40045BA1c170A684D6E78'
  - '0x05402A3A056563187c75C4e1d6799d55e2442B7c'
  - '0x2EB42C5a9554583C92891b930EB128e306dEc096'
  says: the market's SY is this token and its YT is 0x2eb42c5a
  for:
  - notes
- id: mkt-expired
  call: '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  fn: isExpired()(bool)
  is: 'true'
  says: the market has expired
  for:
  - what
- id: lp-supply
  call: '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  fn: totalSupply()(uint256)
  is: '500000000000000000'
  says: 0.5 LP is outstanding
  for:
  - whose
- id: lp-key
  call: '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  is: '499999999999999000'
  says: 0x1fccc097 holds all the LP but 1,000 wei
  for:
  - whose
- id: lp-one
  call: '0x4bafdf5932c3f39288fe8ff5e6e40641debdb3ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '1000'
  says: the other 1,000 wei of LP sit at 0x...01
  for:
  - whose
- id: key-code
  code: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  is: empty
  says: 0x1fccc097 has no code
  for:
  - whose
- id: key-nonce
  nonce: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  is: 4415
  says: 0x1fccc097 has nonce 4,415
  for:
  - notes
- id: no-1271
  bytecode: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
- id: copy-name
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: name()(string)
  is: SY Ethena USDe
  says: the copy 0x42862f48 is also SY Ethena USDe
  for:
  - notes
- id: copy-owner
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: it has the same owner
  for:
  - notes
- id: copy-supply
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: totalSupply()(uint256)
  is: '379774365945682608466175'
  says: 379,774.37 shares are outstanding there
  for:
  - notes
- id: copy-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42862f48eade25661558afe0a630b132038553d0'
  is: '379774365945682608466175'
  says: it holds as many USDe, backing those shares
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
- who: r-ca4fe886-3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-USDe copy (PendleUSDESY; owner 0x2ad6...f31e). permit requires ECDSA.recover == owner,
    no ERC-1271; approve does the same act; the pause gates neither (not paused). Re-rated LOW -> INFORMATIONAL
    PQ-19 notice, impact liveness, stating the dormancy: 1 SY outstanding, backed by 1 USDe, held half by the YT
    and half by the market of 25APR2024 (both expired), whose YT and LP (all but 1,000 wei) belong to 0x1fcc...1fb7,
    the deployer and first owner (whose operator); no events in the last 90 days; deposits open. The richer copy
    0x4286...53d0 has its own row. History: proposed as a removal (unused copy); both refuters rejected it (it holds
    1 USDe; deposits open, so dormant, not closed); the reader agreed and sent it back; the author rewrote it as
    this notice; the third refuter agreed with no objection.'
related: []
---

## What happens

This Pendle token wraps USDe; a holder approves a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works. It is dormant: its 1 SY sits in a Pendle YT and market that expired in April 2024, and deposits stay open.

## Evidence

- [permit](https://etherscan.io/address/0xca4fe88658073cadafd40045ba1c170a684d6e78#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts), requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the caller's allowance with no signature. The token is SY Ethena USDe: deposit (SYBase.sol lines 38-54) takes USDe and mints shares one for one to any receiver; it is not paused and its cap is 1,000,000 SY. At the block 1 SY is outstanding, backed by 1 USDe, minted at block 19,317,483 and split between Pendle's YT Ethena USDe 25APR2024 (0x2eb42c5a) and its Pendle Market (0x4bafdf59), 0.5 SY each; both expired at 1714003200 (2024-04-25 00:00 UTC). The whole YT supply and all the market's LP but 1,000 wei (at 0x...01) are held by 0x1fccc097db89a86bfc474a1028f93958295b1fb7, an account with no code and nonce 4,415, the token's first owner (OwnershipTransferred at block 19,317,478). The study's data count no call to the token in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a path closed for good: deposits stay open (not paused, cap 1,000,000 SY), so anyone who deposits USDe holds SY and can use permit; the token is dormant, not retired. An earlier draft of this row proposed removal; both refuters and the reader rejected it.
- Ruled out: a proxy or implementation: the tool reads no proxy, and the address is not upgradeable.
- Ruled out: the copy 0x42862f48eade25661558afe0a630b132038553d0 (SY Ethena USDe, same owner, 379,774.37 shares backed by as many USDe, another code hash of this family) is in use and has its own row; this card is about this address alone.
- Ruled out: a conflict with the filed Pendle SY cards (SY-USDe at 0xf3dbde76, SY-sUSDE at 0xd2887555 and 0xe877b2a8): none; same permit and approve path, same INFORMATIONAL notice and wording.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
