---
id: pendlecurvepool2tokensyupg-ba04c9a4-signed-shortcut-lost
format: 2
title: SY-Curve-GHOUSR permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  name: PendleCurvePool2TokenSYUpg
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x3a786a99b1f0262afa84a077899b97b8d4e70f94#code
  proxy_of: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - justification
  - what
- id: approve-direct
  source: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 55
  - 61
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - notes
- id: pause-gate
  source: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseWithRewardsUpg.sol
  lines:
  - 85
  - 87
  has: function _beforeTokenTransfer(address from, address to, uint256) internal virtual override whenNotPaused
    {
  says: the pause sits in the transfer hook, which approve and permit do not call
  for:
  - notes
- id: name
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: name()(string)
  is: SY Curve.fi GHOUSR
  says: the token's name at the block
  for:
  - notes
- id: symbol
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: symbol()(string)
  is: SY-Curve-GHOUSR
  says: the token's symbol at the block
  for:
  - notes
- id: supply
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: totalSupply()(uint256)
  is: '10560723853181586839067'
  says: 10,560.723853181586839067 shares are outstanding at the block
  for:
  - evidence-2
  - whose
- id: gauge-stake
  call: '0xc372ccdd24bb0753ceb78bbac4d24eb7de4abe4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  is: '10560723853181586839067'
  says: the gauge holds 10,560.723853181586839067 shares for this token, equal to its whole supply
  for:
  - evidence-2
  - whose
- id: crv-dust
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  is: '5659719760512546209'
  says: the token's own balance is 5.659719760512546209 CRV of unclaimed rewards; the holders' stake is the gauge
    position
  for:
  - notes
- id: lp
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: lp()(address)
  is: '0x4628f13651ead6793f8d838b34b8f8522fb0cc52'
  says: the token wraps the Curve LP token of the pool it reads
  for:
  - what
- id: token0
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: token0()(address)
  is: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  says: the pool's first coin
  for:
  - what
- id: token0-symbol
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: symbol()(string)
  is: GHO
  says: the pool's first coin is GHO
  for:
  - what
- id: token1
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: token1()(address)
  is: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  says: the pool's second coin
  for:
  - what
- id: token1-symbol
  call: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  fn: symbol()(string)
  is: USR
  says: the pool's second coin is USR
  for:
  - what
- id: yield-token
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: yieldToken()(address)
  is: '0xc372ccdd24bb0753ceb78bbac4d24eb7de4abe4e'
  says: the token's yield token is the Curve gauge
  for:
  - notes
- id: not-paused
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner that can pause the token
  for:
  - notes
- id: owner-code
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: no-1271
  bytecode: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
- id: approve-sel
  selector: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - notes
- id: proxy-impl
  storage: '0xba04c9a4297484aa671fd3425364994cf2ac8037'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3a786a99b1f0262afa84a077899b97b8d4e70f94'
  says: the proxy's implementation slot holds the address of the code the card reads
  for:
  - notes
- id: admin-code
  code: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  is: contract
  says: the proxy's admin is a contract that can change the implementation
  for:
  - notes
- id: team
  ref: https://github.com/pendle-finance/Pendle-SY-Public/blob/f81b1ec5820305b880697654c0c40932af453e6a/deployments/1-markets/CURVE-GHOUSR-MAINNET-JUL2025.json
  says: Pendle's own deployments file names this address the SY of its CURVE-GHOUSR market, deployed at block 21,828,475
    with expiry 31 July 2025
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0xba04c9a4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY for the Curve GHOUSR pool, 0xba04c9a4 (PQ-19, INFORMATIONAL): a verified PendleERC20PermitUpg
    token behind a transparent proxy; permit recovers with OZ ECDSA (the ecrecover precompile, all gas forwarded)
    and requires the signer to equal the named owner, with no ERC-1271 selector anywhere, so under EIP-8151 a holder
    whose account takes real code loses permit while approve (no signature, no pause guard) still works. The whole
    10,560.72-share supply sits as gauge stake, so holders remain, and the pause sits in the transfer hook only.
    Refuter agreed, no corrections. Settled re-rated from LOW to INFORMATIONAL: a migration notice - the loss needs
    the holder itself to move its account to code, and the direct path stays open.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: OZ permit recovery matched to the named owner, no ERC-1271 selector, unsigned approve beside it, whole supply in the gauge."
  claims: "c5246b47e54df6d238241ea9944df6803815cd55ee70c8316a6e9638b1a73dbb"
related: []
---

## What happens

This Pendle token wraps a Curve pool of GHO and USR and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x3a786a99b1f0262afa84a077899b97b8d4e70f94#code) requires the ECDSA-recovered signer to equal the owner; approve needs no signature.
- The [Curve gauge](https://etherscan.io/address/0xc372ccdd24bb0753ceb78bbac4d24eb7de4abe4e#code) holds 10,560.723853181586839067 shares for this token, equal to its whole supply.

## Reviewer notes

### Mechanism

permit (PendleERC20PermitUpg.sol lines 44-55) builds the EIP-712 Permit digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile at ECDSA.sol line 139; Solidity's builtin, which forwards all gas) and requires it to equal the owner named in the call (line 52) before setting that owner's allowance (line 54). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol lines 144-148) sets the caller's allowance with no signature, so the same act stays open by a direct call. The token is Pendle's SY for the Curve GHOUSR pool, behind a transparent proxy whose implementation slot holds the code read here; deposit (SYBaseUpg.sol lines 46-62) turns GHO, USR or the pool's LP into gauge stake and mints shares for it. At the block 10,560.723853181586839067 shares are outstanding, the gauge holds the same stake for this token, and Pendle's own deployments file names this address the SY of its CURVE-GHOUSR market, deployed at block 21,828,475 with expiry 31 July 2025. The owner 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e can pause; the pause sits in the transfer hook (SYBaseWithRewardsUpg.sol lines 85-87), which approve and permit do not call, and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: the recovery is Solidity's builtin ecrecover at the cited line, which forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in the transfer hook, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a rated recheck of a signature another party already holds and acts on: a permit is spent in the call that carries it, so this stays a notice.
- Ruled out: another signed function beside permit: the only signature recovery in the verified source is permit's.
- Ruled out: an empty or retired token: 10,560.723853181586839067 shares are outstanding and the Curve gauge holds the same stake for this token, so holders remain.
- Ruled out: the sender's own gas limit: the recovery forwards all gas, and the dossier lists no replay for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
