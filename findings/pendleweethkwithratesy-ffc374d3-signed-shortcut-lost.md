---
id: pendleweethkwithratesy-ffc374d3-signed-shortcut-lost
format: 2
title: SY-weETHk holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  name: PendleWEEthkWithRateSY
  label: SY King Karak LRT
  code: verified
  code_url: https://etherscan.io/address/0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32#code
  proxy_of: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: call approve directly instead of signing a permit once your account takes real code.'
evidence_level: source
checks:
- id: permit-recover
  source: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-internal
  source: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 272
  - 277
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no pause check
  for:
  - what
- id: pausehook
  source: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: pause only blocks token transfers, mints and burns
  for:
  - what
- id: mint
  source: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposits mint shares to the depositor's receiver
  for:
  - notes
- id: name
  call: '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  fn: name()(string)
  is: SY King Karak LRT
  says: the token is SY King Karak LRT
  for:
  - what
- id: yield
  call: '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  fn: yieldToken()(address)
  is: '0x7223442cad8e9cA474fC40109ab981608F8c4273'
  says: the wrapped token is at 0x7223…4273
  for:
  - what
- id: weethk
  call: '0x7223442cad8e9ca474fc40109ab981608f8c4273'
  fn: symbol()(string)
  is: weETHk
  says: the wrapped token's symbol is weETHk
  for:
  - evidence-2
  - what
- id: supply
  call: '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  fn: totalSupply()(uint256)
  is: '391089805432967463'
  says: about 0.391 SY-weETHk shares are outstanding
  for:
  - evidence-2
- id: held
  call: '0x7223442cad8e9ca474fc40109ab981608f8c4273'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '391089805432967463'
  says: the proxy holds about 0.391 weETHk, equal to the share supply
  for:
  - evidence-2
- id: notpaused
  call: '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - notes
- id: no1271s
  bytecode: '0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form
  for:
  - notes
- id: eeth
  call: '0x35fa164735182de50811e8e2e824cfb9b6118ac2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '0'
  says: the proxy holds no eETH
  for:
  - notes
- id: wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '0'
  says: the proxy holds no wstETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '0'
  says: the proxy holds no WETH
  for:
  - notes
- id: weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '0'
  says: the proxy holds no weETH
  for:
  - notes
- id: selfsy
  call: '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '0'
  says: the proxy holds none of its own shares
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xffc374d301f2ea381ee313da0324ea7bf0dbfddf'
  is: '0'
  says: the proxy holds no ETH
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
- who: r-ffc374d3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY King Karak LRT (SY-weETHk) proxy: permit accepts only the owner''s ECDSA signature, no
    ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (the
    pause covers only transfers, mints and burns). Refuter agreed; value.whose was cleared because value.usd is
    0, as AGENTS.md asks.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PendleERC20PermitUpg.sol:51-52), approve uses msg.sender (PendleERC20Upg.sol:144-146); live: paused() false, _approve has no pause check"
  claims: "653a7b9268722ebb936bfae29cb820b7190a5321ee220d270aec2683450936ea"
related: []
---

## What happens

This token wraps weETHk into SY-weETHk shares and lets a holder approve a spender by ECDSA-signed permit, live at the block: not paused, and pause never blocks approvals. A holder whose account takes real code cannot sign a permit; an EIP-7702 delegation keeps working, and direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xbbf8cfc9f38d8ad4eaea405170743c9f4a982d32#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller as owner.
- The [proxy](https://etherscan.io/address/0xffc374d301f2ea381ee313da0324ea7bf0dbfddf#code) holds 0.391 weETHk, equal to the SY-weETHk supply, and is not paused.

## Reviewer notes

### Mechanism

The proxy runs PendleWEEthkWithRateSY. permit (PendleERC20PermitUpg.sol, lines 36-55) checks only the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover and requires signer == owner, then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (PendleERC20Upg.sol, lines 144-147) sets the allowance for msg.sender with no signature. _approve (lines 272-277) has no pause check; pause (owner only, SYBaseUpg.sol lines 170-172) only blocks _beforeTokenTransfer (line 178); paused() is false at the block. Deposits mint shares to the receiver (SYBaseUpg.sol, line 60); the proxy holds 391089805432967463 weETHk, equal to the share supply, so the holdings back users' shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: the implementation bytecode has neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a rated issue: the recovery goes through OpenZeppelin ECDSA with no fixed gas, and nothing else here checks a signature another party already holds.
- Ruled out: other holdings: Etherscan lists eETH, wstETH, WETH, weETH and SY-weETHk transfers to the proxy; each balance is 0 at the block; ETH balance is 0.
- Ruled out: filing the implementation: this proxy is the address in use; the implementation 0xbbf8cfc9 is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
