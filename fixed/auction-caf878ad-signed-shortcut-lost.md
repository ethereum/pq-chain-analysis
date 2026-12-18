---
id: auction-caf878ad-signed-shortcut-lost
format: 2
title: Auction depositors lose signed orders once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a depositor that moves its account to real code; direct buy, sell and withdraw calls
  remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0xcaf878adb6e06510557474a11ffdf854594e5cb5#code
  copies: 2
  family: c9828373a737fc0810efecb952d90c1a
  upgradeable: 'no'
value:
  usd: 125
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw ETH with withdraw() and tokens with withdrawToken() before moving the account to real code.
evidence_level: source
checks:
- id: typed-recover
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  line: 470
  has: address signatory = ecrecover(hash, v, r, s);
  says: orders are recovered with ECDSA
  for:
  - justification
  - what
- id: order-match
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  line: 499
  has: require(signedUserAddress == userAddress);
  says: a revealed buy order counts only if the recovered address is the user named in the order
  for:
  - evidence-1
  - justification
  - what
- id: reveal-operator
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  line: 477
  has: require(msg.sender == operator);
  says: only the operator submits signed orders
  for:
  - what
- id: wfu-match
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  lines:
  - 872
  - 873
  has: require(signatory == u);
  says: a signed withdrawal counts only if the ECDSA-recovered address is the user
  for:
  - evidence-1
  - justification
  - what
- id: wfu-operator
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  lines:
  - 868
  - 869
  has: require(msg.sender == operator);
  says: only the operator submits signed withdrawals
  for:
  - what
- id: direct-buy
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  lines:
  - 377
  - 380
  has: buy_(t, msg.sender, p, a, buyCount);
  says: a user places a buy order directly, without a signature
  for:
  - justification
- id: withdraw-send
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  line: 799
  has: require(msg.sender.send(a));
  says: the direct ETH withdrawal pays the caller with send (2,300 gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-token
  source: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  file: Auction.sol
  lines:
  - 852
  - 860
  has: require(Token(t).transfer(msg.sender, a));
  says: a user withdraws tokens directly by a token transfer
  for:
  - action
- id: no-1271
  bytecode: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: admin
  storage: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  slot: '0x3'
  is: '0x000000000000000000000000240838a434815a0ae32bdac48babf2191a9c0eb4'
  says: the admin is 0x2408..0eb4
  for:
  - whose
- id: bal-admin
  call: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  fn: getBalance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x240838a434815a0ae32bdac48babf2191a9c0eb4'
  is: '19098781564000000'
  says: the admin's address holds 0.0191 ETH on the ledger as a depositor
  for:
  - whose
- id: bal-u2
  call: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  fn: getBalance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x7d85b2a00e99f3f308ceaf5b7e1de8dc0485ab8d'
  is: '1214376000000'
  says: a second depositor holds a small ETH balance
  for:
  - whose
- id: bal-u3
  call: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  fn: getBalance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x6bb5d28b3c2f95e97b7add312bd3959b9cf9a35f'
  is: '50000000000000000'
  says: a third depositor holds 0.05 ETH
  for:
  - whose
- id: bal-fee
  call: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  fn: getBalance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xd7d958b1b64c820ce4e99f9ce427692562d1d1cd'
  is: '4060000000'
  says: the fee account holds the rest of the ETH
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  is: '69100000000000000'
  says: the contract holds 0.0691 ETH, the sum of those ledger balances
  for:
  - whose
- id: operator
  storage: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  slot: '0x4'
  is: '0x0000000000000000000000003c55f884493c6fe133cf7db35b38cf6d9e678795'
  says: the operator is 0x3c55..8795
  for:
  - notes
- id: operator-live
  nonce: '0x3c55f884493c6fe133cf7db35b38cf6d9e678795'
  min: 608
  says: the operator is an account that has sent transactions
  for:
  - notes
- id: auction-time
  call: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  fn: getNextAuctionTime(address)(uint256)
  args:
  - '0x5870e4481bc94758f2188ac5655a9970bb05eb23'
  is: '1542398400'
  says: the listed token's last auction was set for November 2018
  for:
  - what
- id: auction-active
  storage: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  slot: '0xb31f999d6f033f0c84f122194d0848845dfdfe8019b37250356e03fc8ddc360b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: that auction is still marked active and not yet executed (activeAuction set, toBeExecuted clear)
  for:
  - what
- id: token-list
  storage: '0xcaf878adb6e06510557474a11ffdf854594e5cb5'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one token has ever been listed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-caf878ad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VEN auction contract: operator-submitted signed orders and signed withdrawals need the depositor''s
    ECDSA signature; direct buy, sell, withdraw and withdrawToken stay open, but direct ETH withdraw sends 2,300
    gas, so funds-locked for ETH. PQ-19, INFORMATIONAL (re-rated from LOW), candidate (open question on setVerifiedContract
    and migrate). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Auction.sol 476-499 and 868-873 require ecrecover == user (operator-only); direct buy (377), withdraw (793-799, send) and withdrawToken (852) remain; eth_call withdraw(0.05 ETH) succeeds at the block."
  claims: "7214cccf1950e73996f1f7c9ce9dab67d89b14631d43fc2be0a461c133d99ad2"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The depositor vouches for the withdrawal signature. The operator sends withdrawForUser, which pays with call.value and forwards the remaining gas (Auction.sol 868-881). The 2,300-gas direct withdraw is not the only payout."
related: []
---

## What happens

The operator submits orders and withdrawals that depositors signed with ECDSA. Its one token's auction has sat unexecuted since November 2018. Depositors whose accounts take real code lose the signed path; an EIP-7702 delegation keeps working. The direct ETH withdrawal sends only 2,300 gas.

## Evidence

- [revealBuy_ and withdrawForUser](https://etherscan.io/address/0xcaf878adb6e06510557474a11ffdf854594e5cb5#code) require the ECDSA-recovered address to equal the depositor.
- [withdraw](https://etherscan.io/address/0xcaf878adb6e06510557474a11ffdf854594e5cb5#code) pays the caller with send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

revealBuys/revealSells (operator only, lines 476-551) recover each order with recoverTypedSignatory or recoverHashSignatory (ecrecover, lines 458-473) and require the address to equal the registered user named in the order, then place it with that user's balance. withdrawForUser (operator only, lines 868-891) recovers a signed withdrawal and requires it to equal u, then pays u with a full-gas call. The same acts stay open by direct call: buy/sell (377-389), withdraw (793-800, msg.sender.send, 2,300 gas) and withdrawToken (852-864). So a depositor with real code keeps its tokens, and gets its ETH out directly only if its new code accepts a 2,300-gas transfer; otherwise the remaining exits are the operator-free migrate() to a contract the admin approved (line 918) or nothing. State at the block: one token (VEN) listed; its auction is marked active with next auction time 1542398400 (Nov 2018), reveal never started, no orders; the order-reveal path needs someone to execute that auction and the operator to start a new one. withdrawForUser has no timing guard. Operator 0x3c55..8795 and admin 0x2408..0eb4 are EOAs with nonces 608 and 152. The 0.0691 ETH held is the ledger balances of three registered users (one of them the admin's address) and the fee account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for signers: the code has no isValidSignature call (no 0x1626ba7e in the bytecode) and the recovered address is only compared with the user.
- Ruled out: A failure with nobody migrating: recoveries use the plain ecrecover precompile through Solidity with all gas; no fixed gas amount.
- Ruled out: A rated signature-rechecked case: orders and withdrawals are checked when submitted, and the signer can still act directly.
- Ruled out: The copy at 0x20a1ffc4262a7a9fc2b29a262f82acec91258b08 runs the same code; its state was not read here and it is its own row.

### Questions

- Has the admin ever approved a contract with setVerifiedContract, so that migrate() is an exit beside the 2,300-gas withdraw? No event records it; only the admin's transactions show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
