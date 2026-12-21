---
id: maple-84f8e9a6-rotate-signer-before-migrating
format: 2
title: "CoinList's Maple deposits stop if the swap signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the stored signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  name: "Maple"
  project: coinlist
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84f8e9a6c9cc12fe911259372efca5582c4ae557#code
  proxy_of:
  copies: 1
  family: "0x325d8185d43ebe20498c0d080ada6f290381c8c1ee514911ac9eed3d69a20e67"
  upgradeable: "no"
  admin: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another signer with setCoinListAddress before the signer's account takes code."
evidence_level: "source"
checks:
- id: swap-verify
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/swap/v2/Swap.sol
  lines: [104, 123]
  has: "require(ECDSA.recover(digest, r, vs) == coinList, Unauthorized());"
  says: every swap must carry a signature that recovers to the stored coinList address
  for: [what, evidence-1]
- id: swap-calls-verify
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/swap/v2/Swap.sol
  line: 64
  has: "verify(VerifyRequest(side, payment, msg.sender, attribution, userData.count, expiry, amount), r, vs);"
  says: swap, the users' entry, runs the signature check before the deposit
  for: [what, evidence-1]
- id: deposit
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/maple/Maple.sol
  line: 139
  has: "IRouter(router).deposit(net, depositData);"
  says: a buy deposits the payment, net of the fee, through Maple's router
  for: [what]
- id: no-1271
  bytecode: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1]
- id: no-1271-legacy
  bytecode: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [evidence-1]
- id: signer-set
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/swap/v2/Swap.sol
  lines: [85, 91]
  has: "function setCoinListAddress(address addr) external onlyOwner returns (bool) {"
  says: the owner rotates the stored signer
  for: [justification, action, evidence-2]
- id: signer
  call: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  fn: coinList()(address)
  is: "0x07dda92f3e581073c17bd310880c2e36bb7f5372"
  says: the stored signer at the block
  for: [what, action, evidence-3]
- id: signer-code
  code: "0x07dda92f3e581073c17bd310880c2e36bb7f5372"
  is: empty
  says: "the signer's account has no code: an ECDSA key controls it"
  for: [action, evidence-3]
- id: owner
  call: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  fn: owner()(address)
  is: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
  says: the owner that can set another signer
  for: [justification, action, evidence-2]
- id: owner-safe
  call: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two of its owners' signatures
  for: [evidence-2]
- id: guard-stopped
  call: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  fn: stopped()(bool)
  is: false
  says: "guard: the contract is not stopped, so swap's active modifier passes"
  for: [what, notes]
- id: guard-paused
  call: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  fn: paused()(uint32)
  is: 0
  says: "guard: no pause level is set"
  for: [what, notes]
- id: guard-authorized
  call: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  fn: authorized()(bool)
  is: true
  says: "guard: the contract is an authorized Maple lender, so buy can deposit"
  for: [what, notes]
- id: project
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/maple/Maple.sol
  line: 19
  has: "CoinList's lender on Maple's syrupUSDC pool."
  says: the verified source names CoinList as the team that runs it
  for: [project, what]
- id: fee-kept
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/maple/Maple.sol
  line: 125
  has: "the fee stays here"
  says: what the contract keeps is the operator's fee; the user's shares go to the user
  for: [whose]
- id: fee-balance
  call: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  fn: tokenBalance(address)(uint256)
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 4976
  says: it holds 0.004976 USDC of kept fees at the block
  for: [whose, notes]
- id: no-delegatecall
  bytecode: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  has: 5af4
  absent: true
  says: no GAS DELEGATECALL sequence in the code
  for: [upgradeable]
- id: no-upgrade-to
  bytecode: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  has: 3659cfe6
  absent: true
  says: no upgradeTo selector in the code
  for: [upgradeable]
- id: no-upgrade-to-and-call
  bytecode: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  has: 4f1ef286
  absent: true
  says: no upgradeToAndCall selector in the code
  for: [upgradeable]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap requires ECDSA.recover == stored coinList (Swap.sol:123, no 1271), the only user deposit path; owner Safe (threshold 2) rotates via setCoinListAddress; signer has no code"
  claims: "f3cb2ba53e645fe62d5b073c8168fc16e152f2c1a2531eff072df0d46b41002a"
related: []
---

## What happens

CoinList's contract deposits a user's USDC into Maple's syrupUSDC pool only with a signature from its stored coinList signer, recovered with ecrecover. If that signer's account takes real code, the signature no longer recovers and every deposit fails until the owner sets another signer.

## Evidence

- [verify](https://etherscan.io/address/0x84f8e9a6c9cc12fe911259372efca5582c4ae557#code) requires each swap's signature to recover to the stored coinList address; the code never asks that account.
- [setCoinListAddress](https://etherscan.io/address/0x84f8e9a6c9cc12fe911259372efca5582c4ae557#code) lets the owner, a [Safe](https://etherscan.io/address/0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d) with a threshold of 2, set another signer.
- The signer at the block, [0x07dd…5372](https://etherscan.io/address/0x07dda92f3e581073c17bd310880c2e36bb7f5372), is an account without code.

## Reviewer notes

### Mechanism

swap() builds the EIP-712 VerifyRequest digest over the side, payment token, sender, attribution, the user's count, expiry and amount, and verify() requires ECDSA.recover(digest, r, vs) to return the stored coinList address (Solady ECDSA; no ERC-1271 call). The coinList address is set in the constructor and changed only by setCoinListAddress (onlyOwner). The contract is buy-only: buy() deposits the payment net of the fee through Maple's router and sends the pool shares to the caller; the fee stays in the contract and the owner moves it with transfer(). No other function lets a user deposit: authorize() is the owner's one-time lender setup. Under EIP-8151 a coinList signer whose account has real code is not recovered, and every swap reverts Unauthorized until rotation; an EIP-7702 delegation still recovers. Nothing is locked: the contract holds only the operator's fees.

### Checks

- Block 26,590,000: coinList() is 0x07dd…5372, no code, nonce 0 (never sent a transaction; presumed live). owner() is a Safe proxy (masterCopy selector in its code), threshold 2 of 4 owners, nonce 52.
- Guards on swap: stopped() false, paused() 0, paymentTokens(USDC) true, authorized() true; the path is live. pause() and stop() are the owner's; stop() is permanent.
- Totals for USDC buys: 2 deposits, 4,976 fee units (0.004976 USDC) kept, which tokenBalance(USDC) shows.
- Ruled out: an upgrade path. Not a proxy (EIP-1967 slots empty), no upgrade selector, and the verified source has no delegatecall; the one 0xf4 byte outside push data is in the trailing metadata.
- Ruled out: ERC-1271; neither isValidSignature selector is in the code.
- Row 336 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x325d8185`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): named CoinList as the project (verified source), set upgradeable to no and whose to operator with checks, rewrote title and What happens around the deposit, added the signer, owner, guard and ERC-1271 checks and two Evidence bullets.
