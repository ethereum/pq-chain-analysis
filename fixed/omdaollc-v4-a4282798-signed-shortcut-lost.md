---
id: omdaollc-v4-a4282798-signed-shortcut-lost
format: 2
title: OMD holders lose the permit shortcut when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a holder whose account takes real code loses only the gasless permit path (a 7702
  delegation keeps it).'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4282798c2199a1c58843088297265acd748168c'
  name: OMDAOLLC_V4
  code: verified
  code_url: https://etherscan.io/address/0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74#code
  proxy_of: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4abfdffbefec367b1e58a6123bea7931c983af0f'
value:
  usd: 2996
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Tell holders: once your account takes real code, approve spenders with the direct call; permit stops working.'
evidence_level: source
checks:
- id: permit
  source: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit() recovers each approval signature and requires it to equal the holder named in the call, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover that permit() calls runs the ecrecover precompile itself
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve() sets the allowance from the caller's own account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0xa4282798c2199a1c58843088297265acd748168c'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x502c9b1619dd420f8d2abe87cef5d4dea66ddfd5c977a820a19b8f68cd8a5ad8'
  says: the token's domain separator at the block equals the EIP-712 domain of this address on chain 1, so permit
    verifies signatures made today
  for:
  - what
- id: symbol
  call: '0xa4282798c2199a1c58843088297265acd748168c'
  fn: symbol()(string)
  is: OMD
  says: the token at the block is OMD
  for:
  - what
- id: buy
  source: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  file: contracts/OMDAOLLC_V4.sol
  lines:
  - 87
  - 92
  has: usdt.safeTransferFrom(_msgSender(), address(this), _amount);
  says: buyToken() pulls USDT from the buyer into the contract and mints the buyer the same number of tokens
  for:
  - what
  - whose
- id: sell
  source: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  file: contracts/OMDAOLLC_V4.sol
  lines:
  - 100
  - 106
  has: usdt.safeTransfer(_msgSender(), amount);
  says: sellToken() burns the caller's tokens and pays USDT out of the contract to the caller
  for:
  - what
  - whose
- id: logs0
  logs: '0xa4282798c2199a1c58843088297265acd748168c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25790999
  to: 26438999
  count: 0
  says: the token emitted no transfer event in the 90 days to the block
  for:
  - what
- id: paused0
  storage: '0xa4282798c2199a1c58843088297265acd748168c'
  slot: '0x65'
  is: 0
  says: 'the pause flag is 0 at the block: transfers are not paused'
  for:
  - notes
- id: fee0
  storage: '0xa4282798c2199a1c58843088297265acd748168c'
  slot: '0x133'
  is: 0
  says: the fee is 0 at the block, so buys mint what was paid and sells pay out what was burned
  for:
  - notes
- id: supply
  call: '0xa4282798c2199a1c58843088297265acd748168c'
  fn: totalSupply()(uint256)
  is: 2998976250
  says: 2,998,976,250 six-decimal units of OMD are outstanding at the block
  for:
  - notes
- id: self0
  call: '0xa4282798c2199a1c58843088297265acd748168c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4282798c2199a1c58843088297265acd748168c'
  is: 0
  says: the token contract holds none of its own supply
  for:
  - notes
- id: reserve
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4282798c2199a1c58843088297265acd748168c'
  is: 2998976250
  says: the contract holds 2,998,976,250 six-decimal units of USDT, one per unit of OMD outstanding
  for:
  - notes
- id: eip712name
  storage: '0xa4282798c2199a1c58843088297265acd748168c'
  slot: '0xc9'
  is: '0xbec85297fa012fcbb2f2a433762029bad97aceca8da66a70fde499c131211f67'
  says: the EIP-712 name hash set when the token was initialized is keccak of 'OM DAO LLC'
  for:
  - notes
- id: eip712ver
  storage: '0xa4282798c2199a1c58843088297265acd748168c'
  slot: '0xca'
  is: '0xc89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc6'
  says: the EIP-712 version hash is keccak of '1'
  for:
  - notes
- id: typehash
  source: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/draft-EIP712Upgradeable.sol'
  line: 34
  has: EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)
  says: the domain type hash in the code is the standard EIP-712 one
  for:
  - notes
- id: tokenname
  call: '0xa4282798c2199a1c58843088297265acd748168c'
  fn: name()(string)
  is: OM DAO LLC
  says: the token's name at the block is OM DAO LLC
  for:
  - notes
- id: safetx
  call: '0x30346df38fc57f12c2894618dcd215045894b109'
  fn: getThreshold()(uint256)
  is: 2
  says: the token's owner contract needs two signatures to act
  for:
  - notes
- id: safecopy
  storage: '0x30346df38fc57f12c2894618dcd215045894b109'
  slot: '0x0'
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: 'the owner''s slot 0 names the Gnosis Safe 1.3.0 singleton: the owner is a Safe multisig'
  for:
  - notes
- id: implinit
  storage: '0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74'
  slot: '0x0'
  is: 0
  says: at its own address the implementation was never initialized (flag 0), so the state on this card is the proxy's
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a4282798, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OMDAOLLC_V4 behind the transparent proxy 0xa4282798 is an OpenZeppelin 4.9 upgradeable ERC20
    (''OM DAO LLC'', OMD) bought and sold 1:1 for USDT, with a permit path. permit() recovers the signature with
    ecrecover and has no ERC-1271 branch (selector absent from the verified source and the runtime code), so a holder
    whose account takes real code loses only the gasless permit; approve(), transfers and sells are direct calls
    that keep working, and an EIP-7702 delegation keeps permit working. The signed path is live at the block: pause
    flag 0, fee 0, canonical DOMAIN_SEPARATOR; 2,998,976.25 OMD outstanding backed by the same number of USDT units
    held by the contract (users'' redeemable reserve; the owner is a two-signature Safe that can sweep). Migration
    notice, PQ-19, INFORMATIONAL down from the study''s LOW: nothing locks, and value and activity never change
    a rating. Fix: tell holders to approve spenders with the direct call before moving their account to real code.
    Corrections: none; the refuter agreed on every part, and I re-read the ERC-1271 absence in the source and the
    supply/reserve/decimals reads myself.'
- who: "reader-30"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only check is ECDSAUpgradeable's ecrecover with no ERC-1271 branch in the verified source, the direct approve remains, and the guards read live at the block."
  claims: "587a39448d959cbe73296c5d9af94923a25d0540e02ff6ddddb7995185e78c17"
related: []
---

## What happens

This contract issues OMD, a token bought and sold for USDT. A holder approves a spender by permit or by a direct approve call. When a holder's account takes real code, the permit signature stops verifying; the direct call still works. The token saw no transfer in the 90 days to the block.

## Evidence

- [permit()](https://etherscan.io/address/0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74#code) takes an ECDSA signature and requires the recovered address to equal the holder named in the call.
- [approve()](https://etherscan.io/address/0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74#code) sets the same allowance from the holder's own account and takes no signature.

## Reviewer notes

### Mechanism

The proxy delegates to OMDAOLLC_V4 at 0xc037dfc6985d59af575eea8ddefd9aecb5fd2d74, an OpenZeppelin 4.9 upgradeable ERC20 with permit, pausable and owned. permit() (draft-ERC20PermitUpgradeable, lines 56-75) hashes Permit(owner, spender, value, nonce, deadline), wraps it in the EIP-712 domain and calls ECDSAUpgradeable.recover, which calls ecrecover (line 157) and has no ERC-1271 branch; require(signer == owner) then _approve(owner, spender, value). approve() (ERC20Upgradeable, lines 141-143), increaseAllowance and decreaseAllowance set the allowance from the holder's own account, with no signature. Slots 201 and 202 hold keccak of 'OM DAO LLC' and of version '1'; DOMAIN_SEPARATOR() at the block equals the EIP-712 domain of this address on chain 1, so permit verifies signatures made today. State at the block: not paused, fee 0, 2,998,976.25 OMD outstanding (six decimals) and none of it held by the contract, which holds 2,998.976250 USDT, one unit per unit of OMD. The owner is a Gnosis Safe 1.3.0 multisig with threshold 2 that can pause, set the fee and sweep any token; the proxy's admin is a ProxyAdmin owned by an EOA. No transfer event in the 90 days to the block. Under EIP-8151, ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so a holder who moves its account to real code reverts in permit and keeps approve, transfers and sells.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder whose account has code: permit() goes from recover() straight to _approve() (lines 71-74) and recover() calls only ecrecover.
- Ruled out: A second signed path beside permit: the code makes one precompile call, from ECDSAUpgradeable.recover, which only permit() reaches; the rest of the token takes no signature.
- Ruled out: A fixed gas for the recovery: the code calls the precompile with all gas forwarded, so nothing fails for everyone at activation.
- Ruled out: The desk being closed at the block: the pause flag is 0 and the fee is 0, so buys, sells and approvals are live.
- Ruled out: The state living at the implementation: at its own address it was never initialized, so the card reads the proxy's storage, as the row says.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
