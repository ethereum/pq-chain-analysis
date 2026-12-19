---
id: ryxex-56a20f5c-signed-shortcut-lost
format: 2
title: RyxEx makers whose accounts take real code can no longer sign orders
status: confirmed
severity: INFORMATIONAL
justification: Only the signed order is lost when a maker moves to real code; posting the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56a20f5c2ad2d88d635783780a7a1ad0e50df492'
  name: RyxEx
  code: verified
  code_url: https://etherscan.io/address/0x56a20f5c2ad2d88d635783780a7a1ad0e50df492#code
  copies: 2
  family: 3bb1b5884238a05f59141f434601701d
  upgradeable: 'no'
  admin: '0x00e5894db35fbaee76732aa5eed712ba67e90662'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders on chain with order() instead of signing them, before moving a maker's account to real code.
evidence_level: source
checks:
- id: signed-order
  source: '0x56a20f5c2ad2d88d635783780a7a1ad0e50df492'
  file: RyxEx.sol
  line: 253
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade() takes an order posted on chain or one whose ECDSA signature recovers to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x56a20f5c2ad2d88d635783780a7a1ad0e50df492'
  file: RyxEx.sol
  lines:
  - 243
  - 247
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker post an order by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x56a20f5c2ad2d88d635783780a7a1ad0e50df492'
  file: RyxEx.sol
  line: 212
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - what
  - whose
- id: fallback
  source: '0x56a20f5c2ad2d88d635783780a7a1ad0e50df492'
  file: RyxEx.sol
  lines:
  - 177
  - 179
  has: revert();
  says: the fallback rejects plain ETH transfers, so ETH arrives through deposit()
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56a20f5c2ad2d88d635783780a7a1ad0e50df492'
  is: '1000000000000000'
  says: the contract holds 0.001 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56a20f5c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RyxEx, an EtherDelta-style exchange: trade() fills an order the maker posted with order() or
    signed with ECDSA; posting, cancelling and withdrawing need no signature, and withdraw forwards all gas. A migration
    notice (PQ-19, INFORMATIONAL, was LOW). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signed-order and post-order checks settle it: trade() (RyxEx.sol:253) takes orders[user][hash] or ecrecover==user while order() posts the same order by direct call, fitting PQ-19"
  claims: "e7e87cb38fc3c67a9907fcbde63a8cf9bb3ea7f3367ecd6f4f4608099234737f"
related: []
---

## What happens

RyxEx, an order-book exchange, fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code loses the signed order and keeps the on-chain one; an EIP-7702 delegation keeps working. It holds 0.001 ETH.

## Evidence

- [trade()](https://etherscan.io/address/0x56a20f5c2ad2d88d635783780a7a1ad0e50df492#code) accepts an order posted with order() or one whose ECDSA signature recovers to the maker.

## Reviewer notes

### Mechanism

trade() (lines 249-260) hashes the order with sha256(this, ...) and requires orders[user][hash] or ecrecover(sha3(prefix, hash), v, r, s) == user, then moves balances in tradeBalances. order() (lines 243-247) sets orders[msg.sender][hash] with no signature, so a maker can post the same order by a direct call. availableVolume and cancelOrder use the same test; cancelOrder of an on-chain order works by a direct call. withdraw() and withdrawToken() pay the caller its own balance with no signature, and withdraw forwards all gas. The fallback reverts, so ETH arrives only through deposit(), credited to the sender. No ERC-1271 path. The admin (an EOA, nonce 3) can change only the admin, fee account, account-levels contract and fees; no upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: trade() has none (line 253).
- Ruled out: a lock of funds: withdraw() and withdrawToken() need no signature (lines 216-237), and withdraw() forwards all gas through call.value.
- Ruled out: a rated issue: no fixed gas for the recovery (Solidity ecrecover forwards the gas), and no signature that another party already holds is rechecked later against the signer's will; the dossier lists no replays.
- Ruled out: the other address that runs the same code is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
