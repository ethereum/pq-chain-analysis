---
id: autopooleth-c7d7f434-signed-shortcut-lost
format: 2
title: Tokemak infinifiUSD vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  name: AutopoolETH
  project: tokemak
  code: verified
  code_url: https://etherscan.io/address/0xb0a44f62bafb6ae524c463dd225712c42c3f428a#code
  proxy_of: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  copies: 30
  family: 3f158592eb16e81589cbbc13332710dd
  upgradeable: 'yes'
  admin: '0x8fdf7c6f1e56f56cf7fa41979164d36cff655833'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell vault shareholders whose accounts take real code to call approve directly; permit stops for them, an
  EIP-7702 delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b0a44f62bafb6ae524c463dd225712c42c3f428a'
  says: the proxy runs the AutopoolETH code at 0xb0a44f62
  for:
  - what
- id: lib
  bytecode: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  has: 3161b8ac6fc85f8d217801136ac6db2ee679c9e4
  says: the implementation is linked to the AutopoolToken library at 0x3161b8ac
  for:
  - notes
- id: name
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: name()(string)
  is: AUTOfinance infinifiUSD
  says: the vault's share token is AUTOfinance infinifiUSD
  for:
  - what
- id: symbol
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: symbol()(string)
  is: infinifiUSD
  says: its symbol is infinifiUSD
  for:
  - notes
- id: domain-name
  source: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  file: src/vault/AutopoolETH.sol
  line: 869
  has: keccak256(bytes("Tokemak")),
  says: the vault's permit domain is named Tokemak
  for:
  - notes
  - project
- id: asset
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  is: '3758967'
  says: the vault holds 3.76 USDC
  for:
  - what
- id: assets
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: totalAssets()(uint256)
  is: '3758867'
  says: the vault counts 3.76 USDC of assets for its shareholders
  for:
  - what
- id: supply
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: totalSupply()(uint256)
  is: '2134191749478261136'
  says: 2.134 shares are outstanding
  for:
  - whose
- id: dead
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '100000000000000000'
  says: 0.1 share sits at the dead address from initialization
  for:
  - whose
- id: bal-0961
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09618943342c016a85ac0f98fd005479b3cec571'
  is: '1000000000000000000'
  says: 0x09618943 holds 1.0 share
  for:
  - whose
- id: bal-92c3
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x92c3a5f226a47a44ad73f04663b305372cc665bf'
  is: '939016470204902170'
  says: 0x92c3a5f2 holds 0.939 share
  for:
  - whose
- id: bal-a11c
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa11ce67cd9ad7295948a681617aa81e0523e0679'
  is: '95175279273358966'
  says: 0xa11ce67c holds 0.095 share
  for:
  - whose
- id: eoa-0961
  code: '0x09618943342c016a85ac0f98fd005479b3cec571'
  is: empty
  says: the largest holder is a plain account
  for:
  - whose
- id: eoa-a11c
  code: '0xa11ce67cd9ad7295948a681617aa81e0523e0679'
  is: empty
  says: 0xa11ce67c is a plain account
  for:
  - whose
- id: not-paused
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: not-shutdown
  call: '0xc7d7f434c015f2a7e77df9763ade300f2171a05a'
  fn: isShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
  for:
  - what
- id: last-transfer
  tx: '0xf43d5f74e5d35cfbb818e1479ac2193e16cce5cc2c6669c84cd83383023f2072'
  to: '0x80608f852d152024c0a2087b16939235fec2400c'
  ok: true
  says: the last holder withdrawal found, a burn of 0x92c3a5f2's shares at block 25,077,996 (2026-05-12), succeeded
  for:
  - evidence-2
  - what
- id: permit-entry
  source: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  file: src/vault/AutopoolETH.sol
  line: 611
  has: $.token.permit(owner, spender, value, deadline, v, r, s);
  says: the vault's permit runs the AutopoolToken library's permit
  for:
  - what
- id: permit-recover
  source: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  file: src/vault/libs/AutopoolToken.sol
  lines:
  - 146
  - 148
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  file: src/vault/libs/AutopoolToken.sol
  line: 151
  has: approve(data, owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-entry
  source: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  file: src/vault/AutopoolETH.sol
  lines:
  - 583
  - 585
  has: return $.token.approve(spender, value);
  says: the vault's approve has no pause check and calls the library's approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  file: src/vault/libs/AutopoolToken.sol
  lines:
  - 78
  - 80
  has: address owner = msg.sender;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-impl
  bytecode: '0xb0a44f62bafb6ae524c463dd225712c42c3f428a'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-lib
  bytecode: '0x3161b8ac6fc85f8d217801136ac6db2ee679c9e4'
  has: 1626ba7e
  absent: true
  says: the AutopoolToken library has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy-lib
  bytecode: '0x3161b8ac6fc85f8d217801136ac6db2ee679c9e4'
  has: 20c13b0b
  absent: true
  says: the AutopoolToken library has no legacy ERC-1271 selector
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
- who: r-c7d7f434, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the linked tx 0xf43d5f74… (block 25,077,996) is not the last share transfer found.
    The last is tx 0xe0c8f36c8fa7b8cff4fbcde7dad5775269d927992fff9bcda24385d2f9ff18dc, block 25,080,427 (2026-05-12),
    a debt report by Tokemak''s reporting keeper that burned 0.77 profit-lock share held by the vault itself; no
    vault log follows up to block 26,538,999. Fix: link 0xe0c8f36c… and write ''The last share transfer found burned
    0.77 share the vault held itself on a debt report in May 2026'', or keep (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tokemak AUTOfinance infinifiUSD autopool (AutopoolETH code; 30 addresses): permit via the AutopoolToken
    library, ECDSA only, no ERC-1271, beside approve; open, not paused; 3.76 USDC held for three holders (users);
    last holder withdrawal found May 2026. LOW -> INFORMATIONAL PQ-19, liveness. Refuter objected that the linked
    transaction is the last holder withdrawal, not the last share transfer; the reader reworded and fixed the check
    text, resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team tokemak rests on `domain-name`: src/vault/AutopoolETH.sol lines 869-869: keccak256(bytes(\"Tokemak\")),"
  claims: "397075fe43ea02a3e76239c8ae784e39a4adf30dc15cc65431a0941059e7cef9"
related: []
---

## What happens

Tokemak's infinifiUSD vault holds 3.76 USDC for its holders, who approve a spender by an ECDSA-signed permit or by approve. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit. It is open but idle: last holder withdrawal found in May 2026.

## Evidence

- [permit](https://etherscan.io/address/0xb0a44f62bafb6ae524c463dd225712c42c3f428a#code) requires ECDSA.recover to return the named owner; approve sets the caller's allowance with no signature.
- [The last holder withdrawal found](https://etherscan.io/tx/0xf43d5f74e5d35cfbb818e1479ac2193e16cce5cc2c6669c84cd83383023f2072) burned a holder's shares in May 2026.

## Reviewer notes

### Mechanism

The proxy runs AutopoolETH at 0xb0a44f62 (EIP-1967 slot), which keeps its ERC-20 logic in the linked AutopoolToken library at 0x3161b8ac. permit (AutopoolETH.sol 601-612) calls the library's permit (AutopoolToken.sol 120-152): it checks the deadline, takes and increments the owner's nonce, builds the EIP-712 digest under the vault's domain (name "Tokemak", version 1), recovers the signer with OpenZeppelin 4.8 ECDSA.recover (line 146), reverts unless it equals the owner named in the call (147-149), then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so ECDSA.recover reverts and permit fails for that owner; an EIP-7702 delegation still recovers. approve (AutopoolETH.sol 583-586, library 78-82) sets msg.sender's allowance with no signature and no pause check, so the same act stays open by a direct call. The vault is not paused or shut down and deposits are open (maxDeposit is non-zero). Holders were rebuilt from all 644 Transfer logs of the proxy from its deployment (block 23,484,273) to block 26,438,999 in 2,000-block ranges: besides the 0.1 share minted to 0xdead at initialization, 0x09618943 (EOA, 1.0 share), 0x92c3a5f2 (a contract, 0.939 share) and 0xa11ce67c (EOA, 0.095 share) hold the 2.134-share supply; the last transfer is a withdrawal burn at block 25,080,427 (2026-05-12). One share is worth about 1.76 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover (line 146), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation or the AutopoolToken library code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA uses Solidity's ecrecover, which forwards no fixed gas amount.
- Ruled out: an unused address: the vault holds 3.76 USDC backing shares held by two EOAs and a contract, not by the operator, and deposits are open.
- Ruled out: a pause that closes permit or approve: neither checks the pause, and paused() and isShutdown() are false at the block.
- Ruled out: the implementation 0xb0a44f62 and the library 0x3161b8ac: they run behind this proxy and hold no shares of their own; other Tokemak autopools (the richest by value held is autoUSD 0xa7569a44f348d3d70d8ad5889e50f78e33d80d35) are separate addresses with their own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
