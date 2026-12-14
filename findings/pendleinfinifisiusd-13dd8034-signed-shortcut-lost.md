---
id: pendleinfinifisiusd-13dd8034-signed-shortcut-lost
format: 2
title: PendleInfiniFi-siUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  name: PendleInfinifiSIUSD
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code
  proxy_of: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder; nothing asks the holder's account
  for:
  - action
  - evidence-1
  - what
- id: approve-body
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no final ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: proxy-slot
  storage: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000054fd342bb5578792ce83305fbd2ca4869352cb4'
  says: the proxy at this address points at that implementation as its code
  for:
  - notes
- id: supply
  call: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  fn: totalSupply()(uint256)
  is: '4522408792485616595683'
  says: the token at this proxy has holders' supply
  for:
  - what
  - whose
- id: unpaused
  call: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: symbol
  call: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  fn: symbol()(string)
  is: PendleInfiniFi-siUSD
  says: the token's symbol is PendleInfiniFi-siUSD
  for:
  - what
- id: owner-pause
  call: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: owner() returns the address the source names PENDLE_PAUSE_CONTROLLER
  for:
  - notes
- id: pause-const
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol
  line: 40
  has: address public constant PENDLE_PAUSE_CONTROLLER = 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e;
  says: the verified source names that address as the pause controller
  for:
  - notes
- id: pause-gate
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause applies to transfers only; permit and approve are not gated by it
  for:
  - notes
- id: siusd-held
  call: '0xdbdc1ef57537e34680b898e1febd3d68c7389bcb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  is: '4522408792485616595683'
  says: the deposits held here, as the siUSD receipts the deposit path takes
  for:
  - notes
- id: team
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol
  line: 33
  has: contract PendleInfinifiSIUSD is PendleERC4626UpgSYV2
  says: the verified source names the contract as Pendle's SY for InfiniFi's siUSD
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
- who: r-13dd8034, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Copy of the PendleInfinifiSIUSD family card in use: the live proxy whose implementation slot points
    at the family implementation and runs the same code. This address''s own state is check-backed at the block:
    4,522.4 shares held by external holders, not paused, the owner the pause controller, and the vault holding the
    same 4,522.4 siUSD receipts - different state from the idle implementation and the sibling proxy, both named
    as their own rows. PQ-19, INFORMATIONAL (the row was LOW): permit recovers only with ECDSA (no ERC-1271), so
    a holder whose account takes real code loses permit while approve keeps working; a delegation keeps verifying.
    Refuter agreed with no objections (13 attempts, 12 parts and 18 checks); reader settled from the sheet. Re-settled
    unchanged after its retraction from findings/: the filing waits for the row this card was added from to reach
    main; it files once this pull request merges.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the proxy's implementation slot names the PendleInfinifiSIUSD code (re-read), permit recovers the EIP-712 digest with ECDSA and requires the holder (source lines 51-52 re-read) with neither ERC-1271 selector in the implementation bytecode, approve sets the caller's own allowance without a signature (lines 144-146), and the token is live at the block: 4,522,408,792,485,616,595,683 base units of shares (18 decimals) held, not paused, the vault holding the same raw amount of siUSD receipts its deposit path takes. Under EIP-8151 a holder whose account takes real code loses permit while approve keeps working - the PQ-19 shape - and an EIP-7702 delegation still recovers. The refuter's live call reverts exactly at the require, proving no ERC-1271 branch stands beside it. INFORMATIONAL fits; whose left unset is honest given the brief's open question about naming the holders. project=pendle comes from the verified source. The card follows the settled sibling proxy card for the same code. No other card covers this address."
  claims: "07fc57123a789fe7bfedacaca2214d49ebb64f1acdb23291e1c2072c6f2c00cf"
related: []
---

## What happens

The PendleInfiniFi-siUSD share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block 4,522.4 of its shares are held and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy: its implementation slot holds PendleInfinifiSIUSD (0x054fd342bb5578792ce83305fbd2ca4869352cb4) and its admin slot holds 0xa28c08f165116587d4f3e708743b4dee155c5e64, so calls run that implementation's code against this proxy's state. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 Permit digest, recovers the signer with OpenZeppelin ECDSA.recover (line 51), which calls the precompile through Solidity's ecrecover (ECDSAUpgradeable.sol, line 139), and requires it to equal owner (line 52) before _approve. approve (PendleERC20Upg.sol, lines 144-146) sets the caller's own allowance. Neither isValidSignature selector is in the implementation code. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. At the block the token is live: 4,522,408,792,485,616,595,683 base units of shares (18 decimals) are held, the token is not paused, and owner() returns the address the source names PENDLE_PAUSE_CONTROLLER (pause is owner-only and applies to transfers, not to permit or approve). The vault holds 4522408792485616595683 base units of the siUSD receipts its deposit path takes, the same raw amount as the shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation code, and permit has no such branch (lines 36-55).
- Ruled out: an unused address: 4,522.4 shares are held here and paused() is false at the block.
- Ruled out: another signed function: no other function in the implementation's source recovers a signature; the deposit and redeem paths use none.
- Ruled out: a fixed gas amount: the recovery runs through Solidity's ecrecover (ECDSAUpgradeable.sol, line 139), which forwards all gas.
- Ruled out: a pause closing the path: pause is owner-only (SYBaseUpg.sol, lines 170-176) and applies to transfers only (line 178); the token is not paused at the block.
- Ruled out: other copies of this code: the idle implementation 0x054fd342bb5578792ce83305fbd2ca4869352cb4 and the sibling proxy 0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920 are their own filed rows; this card is about 0x13dd8034601ae91d1abcef4632083474fb043bb6 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
