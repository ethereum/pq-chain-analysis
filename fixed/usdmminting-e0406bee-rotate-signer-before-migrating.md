---
id: usdmminting-e0406bee-rotate-signer-before-migrating
format: 2
title: 'USDm minting: replace a delegated order signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegated signer moves its account to real code; its benefactor can name another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  name: USDmMinting
  code: verified
  code_url: https://etherscan.io/address/0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2#code
  copies: 3
  family: 7b0f60f17b73581456b0adaec1eef0fc
  upgradeable: 'no'
  admin: '0xbcfc599bcf30063b5d371a95af7b17c07b95c178'
value:
  usd: 1594662
  whose: users
  basis: held
activity: {}
impact: liveness
action: Ask benefactors to name a new delegate with setDelegatedSigner before a delegated signer's account takes
  real code.
evidence_level: source
checks:
- id: mint-role
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: onlyRole(MINTER_ROLE)
  says: only a minter may call mint
  line: 241
  for:
  - what
- id: mint-verify
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: verifyOrder(order, signature);
  says: mint checks the benefactor's order signature
  line: 248
  for:
  - what
- id: redeem-role
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: onlyRole(REDEEMER_ROLE)
  says: only a redeemer may call redeem
  line: 315
  for:
  - what
- id: redeem-verify
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: verifyOrder(order, signature);
  says: redeem checks the benefactor's order signature
  line: 322
  for:
  - what
- id: ecdsa
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP712 branch recovers the signer with ECDSA
  line: 512
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: '|| delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED)) {'
  says: the recovered address must be the benefactor or a delegate the benefactor has, else the order reverts
  lines:
  - 513
  - 516
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the EIP1271 branch asks the benefactor's own code, never a delegate
  lines:
  - 517
  - 523
  for:
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegate by a direct call
  lines:
  - 357
  - 360
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate confirms by a direct call
  lines:
  - 363
  - 369
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegate by a direct call
  lines:
  - 372
  - 375
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oz-zero
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  lines:
  - 190
  - 193
  for:
  - what
- id: oz-revert
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: revert ECDSAInvalidSignature();
  says: recover then reverts, so the order reverts
  line: 277
  for:
  - what
- id: set-delegate-call
  call: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 0x
  says: a benefactor can propose a new delegate at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-delegate-call
  call: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  data: '0x40e49216000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 0x
  says: a benefactor can remove a delegate at the block
  for:
  - evidence-2
- id: confirm-plain
  call: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  data: '0x157a40280000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: an address the benefactor did not propose cannot confirm itself (DelegationNotInitiated)
  for:
  - action
  - evidence-2
- id: global
  call: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  fn: globalConfig()(uint128,uint128)
  is:
  - '10000000000000000000000000'
  - '10000000000000000000000000'
  says: minting and redeeming are not disabled at the block
  for:
  - what
- id: bf-count
  storage: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000057'
  says: 87 benefactors are whitelisted
  for:
  - evidence-3
- id: bf0
  storage: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x0000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  says: the first whitelisted benefactor is 0x3aa3...0b00
  for:
  - evidence-3
- id: bf0-white
  call: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: true
  says: 0x3aa3...0b00 is a whitelisted benefactor
  for:
  - evidence-3
- id: bf0-code
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: that benefactor has no code
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  is: '1593458065953'
  says: the contract holds about 1.59 million USDC
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: claims
  ref: https://github.com/ethereum/pq-chain-analysis/blob/b054bb59d40d2a4634c6db222dfc8c58433b83f3/usdm-claims/README.md
  says: 20,385,148 USDm issued against orders here and not redeemed by the block, against 1,593,458 USDC
  for: [whose, notes]
- id: owed
  source: '0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2'
  file: src/USDmMinting.sol
  line: 327
  has: usdm.burnFrom(order.benefactor, order.usdm_amount);
  says: a redemption burns USDm and pays its holder
  for: [whose, notes]
- id: bridged-returns
  logs: "0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"
  topic: "0xefed6d3500546b29533b128a29e3a94d70788727f0507505ac12eaf2e578fd9c"
  topics: ["0x66ad65e8bd2e1cc289c4be6d4d071c6499fb9b1fd1c97be5600bd007fa35d2ff", "0x00000000000000000000000064471d103a7f77262529383d53bdd28b260b1ae8"]
  from: 26407083
  to: 26407083
  min: 1
  has: "0000000000000000000000000000000000000000000003f1735cd904d8f98000"
  says: "USDm comes back over the bridge and is minted here again, 18,621 USDm at block 26,407,083"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (USDmMinting.sol:512-516) trusts a stored delegate; benefactors replace it by direct setDelegatedSigner (357-360); no other path signs for a delegate"
  claims: "d205a2db869e09cc8dd317d948a0bde902be7ed07e8a259220c239f1f41c7e17"
- who: "skylenet:T-01a2d09f-2588-7597-ac78-f2fe64b47251, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users: 20,385,148 USDm issued and unredeemed at the block exceeds the 1,593,458 USDC held; redeem burns USDm and pays out USDC, and bridged USDm returned before the block."
  claims: "85196d71210c194bfb1d27e7c1ec8e6ca62be5e33c5502a524d90d777facc6fe"
related: [safe-141c03ab-admin-owner-keys]
---

## What happens

Minters fill a benefactor's USDm order only if ECDSA recovers the benefactor or a signer it delegated; a benefactor with real code signs through ERC-1271. A delegated signer with real code is refused until its benefactor names another; an EIP-7702 delegation keeps working.

## Evidence

- [verifyOrder](https://etherscan.io/address/0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- The [contract](https://etherscan.io/address/0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2) has 87 whitelisted benefactors, the first without real code, and holds about 1.59 million USDC.

## Reviewer notes

### Mechanism

mint and mintWETH are minter-only (241, 277) and redeem redeemer-only (315); each calls verifyOrder (504-546). For type EIP712 it recovers the order hash with OpenZeppelin ECDSA.recover (512) and requires the benefactor or a delegate with delegatedSigner[signer][benefactor] == ACCEPTED (513-516). For type EIP1271 it asks the benefactor's own isValidSignature (517-523); a delegate is never asked that way. ECDSA.recover reverts when ecrecover gives no address. A delegate with real code is refused until its benefactor names a new one (357-360, confirmed 363-369) or removes it (372-375), by direct calls with no admin step. This deployment differs from the parent card's: other code hash, 87 whitelisted benefactors, about 1.59M USDC held.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a direct path: mint and redeem need the minter or redeemer role (241, 315), so this is not a signed-shortcut notice.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: delegates in use: not listable without DelegatedSignerAdded logs; the notice holds either way.
- Whose money: the USDm holders'. A redemption burns USDm and pays out USDC (owed). Issued here and not redeemed at the block were 20.4 million USDm, against 1.59 million USDC held (claims). Most of it is on another chain and can come back to redeem (bridged-returns).
- Ruled out: recent use: no call in the last 90 days was read; use rests on the USDC held and the whitelist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2027-01-01: whose money it is, measured by the USDm issued and not redeemed (the census's ruling on #6877).
