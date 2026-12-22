---
id: keevodepositeip712-d3e7e5c6-own-signature-only-exit
format: 2
title: Keevo customers whose accounts take real code can no longer pay signed offers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a customer moves its account to real code; it can withdraw or settle first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  name: KeevoDepositEip712
  project: keevo
  code: verified
  code_url: https://etherscan.io/address/0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9e42711f1a4159897c55e17321822937197344f'
value:
  usd: 199
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell customers to settle signed offers and withdraw their deposits before moving their accounts to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  file: KeevoDepositEip712.sol
  lines:
  - 118
  - 119
  has: address signer = ecrecover(hash, v, r, s); require(signer == offer.customer, "Signature incorrect");
  says: the signature is recovered with ecrecover and must equal the customer named in the offer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlydep
  source: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  file: KeevoDepositEip712.sol
  lines:
  - 107
  - 111
  has: function collectDeposit(KeevoOffer memory offer, uint8 v, bytes32 r, bytes32 s) external payable onlyDepositer
  says: only a holder of the depositer role can call collectDeposit
  for:
  - evidence-1
  - what
- id: pay
  source: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  file: KeevoDepositEip712.sol
  lines:
  - 121
  - 126
  has: clientBalances[signer] -= offer.cost; payable(owner()).transfer(offer.cost);
  says: the offer's cost leaves the signer's deposit and goes to the owner
  for:
  - evidence-1
  - what
- id: credit
  source: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  file: KeevoDepositEip712.sol
  lines:
  - 82
  - 85
  has: clientBalances[msg.sender] += msg.value;
  says: deposit() credits the ETH sent to the sender's own balance
  for:
  - what
  - whose
- id: withdraw
  source: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  file: KeevoDepositEip712.sol
  lines:
  - 92
  - 96
  has: payable(msg.sender).transfer(amount);
  says: withdrawDeposit is a direct call that sends the whole deposit to the caller with transfer (2,300 gas)
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  file: KeevoDepositEip712.sol
  lines:
  - 9
  - 10
  has: '@author Keevo'
  says: the verified source names Keevo as its author
  for:
  - project
- id: owner
  call: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  fn: owner()(address)
  is: '0xa9e42711f1a4159897c55e17321822937197344f'
  says: the owner, who receives collected payments
  for:
  - evidence-3
- id: roleowner
  call: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2561bf26f818282a3be40719542054d2173eb0d38539e8a8d3cff22f29fd2384'
  - '0xa9e42711f1a4159897c55e17321822937197344f'
  is: true
  says: the owner holds DEPOSIT_ROLE
  for:
  - evidence-3
- id: rolebd48
  call: '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2561bf26f818282a3be40719542054d2173eb0d38539e8a8d3cff22f29fd2384'
  - '0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce'
  is: true
  says: 0xbd48...63ce holds DEPOSIT_ROLE
  for:
  - evidence-3
- id: nowner
  nonce: '0xa9e42711f1a4159897c55e17321822937197344f'
  is: 73
  says: the owner has sent 73 transactions by the block
  for:
  - evidence-3
- id: nowner90
  nonce: '0xa9e42711f1a4159897c55e17321822937197344f'
  is: 69
  at: 25790999
  says: the owner had sent 69 transactions 90 days before the block
  for:
  - evidence-3
- id: nbd48
  nonce: '0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce'
  is: 343
  says: the second depositer has sent 343 transactions by the block
  for:
  - evidence-3
- id: nbd4890
  nonce: '0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce'
  is: 306
  at: 25790999
  says: the second depositer had sent 306 transactions 90 days before the block
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  is: 110010000000000000
  says: the contract holds 0.11001 ETH at the block
  for:
  - what
  - whose
- id: bal90
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b'
  is: 110010000000000000
  at: 25790999
  says: it held the same 0.11001 ETH 90 days before the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3e7e5c6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to own-signature-only-exit: the signature checked is the customer''s own (compared with offer.customer),
    not a stored signer; the roles only gate collectDeposit. The direct exit withdrawDeposit pays with a 2,300-gas
    transfer, so a customer whose account takes real code that cannot receive within that stipend loses it; the
    card states this as a condition. INFORMATIONAL PQ-16; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collectDeposit (KeevoDepositEip712.sol:107-126) pays only on ecrecover == offer.customer, no 1271 or other path; withdrawDeposit uses 2,300-gas transfer (96); roles and balances ok on node"
  claims: "a2091bab6204fde041a3c29b08a5230d875826611e9354a3572019fef55660a6"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the customer sends withdrawDeposit itself, with no signature, and the transfer pays it in its own transaction (withdraw), which does not lock under the owner's #3455 ruling; the signed collectDeposit pays the owner, not the customer (pay)."
related: []
---

## What happens

Keevo customers deposit ETH here; a depositer takes an offer's price from a deposit only with that customer's ECDSA signature. A customer whose account takes real code can no longer pay that way; an EIP-7702 delegation keeps working. It holds 0.11 ETH, as 90 days earlier.

## Evidence

- [collectDeposit](https://etherscan.io/address/0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b#code) pays the owner from a deposit only when ecrecover returns the offer's customer; only a depositer calls it.
- [withdrawDeposit](https://etherscan.io/address/0xd3e7e5c6e5d1e63aa937ae7ae8625632690dbd3b#code) sends a deposit with 2,300 gas: it stays locked unless the new code accepts a 2,300-gas transfer.
- The [owner](https://etherscan.io/address/0xa9e42711f1a4159897c55e17321822937197344f) and [a second key](https://etherscan.io/address/0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce) hold the depositer role; both sent transactions in the last 90 days.

## Reviewer notes

### Mechanism

collectDeposit (lines 107-129) is onlyDepositer. It rebuilds the EIP-712 hash of the offer, recovers the signer with ecrecover and requires it to equal offer.customer, then moves offer.cost from that customer's balance to owner() with transfer. The recovered address is compared with the customer named in the call, not with a stored key: the AccessControl roles (DEFAULT_ADMIN_ROLE, DEPOSIT_ROLE) gate only who may call collectDeposit. Deposits are credited by deposit() (line 85). The customer's own exit is withdrawDeposit (lines 92-98), a direct call that sends the whole balance to msg.sender with transfer (2,300 gas). At block 26,438,999 the owner 0xa9e4...344f (an EOA) holds both roles and 0xbd48...63ce (an EOA) holds DEPOSIT_ROLE; both keys sent transactions in the last 90 days, so the signed path is open. The contract holds 0.11001 ETH, the same as 90 days before.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old row's stored-signer reading: the roles that grantRole and revokeRole change gate the caller of collectDeposit; the recovered address is compared with offer.customer (line 119), so there is no key to rotate.
- Ruled out: a rated finding for Keevo, which delivers against a signed offer and collects later: the customer can already take its deposit back without migrating by calling withdrawDeposit, so migrating adds nothing for Keevo.
- Ruled out: an ERC-1271 or code-size path for customers with code: collectDeposit has none (lines 113-128), and it is the only function that recovers a signature.
- Ruled out: another exit for a customer's deposit: only withdrawDeposit (to the customer, line 96) and collectDeposit (to the owner, line 126) send ETH; no owner function moves deposits.
- Ruled out: a break with nobody migrating: ecrecover is the Solidity builtin with all gas forwarded, and the dossier lists no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
