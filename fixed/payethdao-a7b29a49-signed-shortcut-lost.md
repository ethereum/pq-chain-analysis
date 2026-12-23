---
id: payethdao-a7b29a49-signed-shortcut-lost
format: 2
title: PAY holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; approve and delegate stay open, and an EIP-7702 delegation
  keeps signing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  name: PayETHDAO
  code: verified
  code_url: https://etherscan.io/address/0xa7b29a49840ba72caed95bcdda786b2f1ac8401a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve and delegate directly, not permit or delegateBySig, before or after moving an account to real
  code.
evidence_level: source
checks:
- id: permit
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: '@openzeppelin/contracts-v5/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit approves only when the ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - what
- id: delegate-sig
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: '@openzeppelin/contracts-v5/governance/utils/Votes.sol'
  lines:
  - 155
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: '@openzeppelin/contracts-v5/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile, called with all gas
  for:
  - justification
  - what
- id: zero
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: '@openzeppelin/contracts-v5/utils/cryptography/ECDSA.sol'
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns nothing is an invalid signature
  for:
  - justification
  - what
- id: approve
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: '@openzeppelin/contracts-v5/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: '@openzeppelin/contracts-v5/governance/utils/Votes.sol'
  lines:
  - 136
  - 138
  has: address account = _msgSender();
  says: delegate sets the caller's delegatee with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no PAY has been minted at the block
  for:
  - what
- id: claim-gate
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  lines:
  - 124
  - 126
  has: require(totalRaised >= milestone1, "Sale has not filled");
  says: claimPay opens only once the sale has raised milestone1
  for:
  - what
- id: mint
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  line: 206
  has: _mint(account, amount);
  says: claiming mints PAY to the contributor
  for:
  - what
- id: milestone
  call: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  fn: milestone1()(uint256)
  args: []
  is: '700000000000000000000'
  says: milestone1 is 700 ETH
  for:
  - what
- id: contribute
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  lines:
  - 80
  - 81
  has: _contribute(msg.sender, msg.value, address(0));
  says: anyone can contribute ETH to the sale
  for:
  - what
- id: sale-active
  call: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  fn: saleState()(uint8)
  args: []
  is: '0'
  says: the sale is Active at the block
  for:
  - what
- id: raised
  call: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  fn: totalRaised()(uint256)
  args: []
  is: '10100000000000000'
  says: the sale has raised 0.0101 ETH
  for:
  - whose
- id: refund
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  lines:
  - 109
  - 119
  has: _safeTransferETH(msg.sender, contribution);
  says: below 700 ETH raised, each contributor can withdraw its own contribution
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  is: '10100000000000000'
  says: the address holds 0.0101 ETH, the contributions raised
  for:
  - whose
- id: sale-computed
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  lines:
  - 88
  - 94
  has: if (totalRaised == SALE_GOAL || (countdown > 0 && block.timestamp >= countdown)) {
  says: the sale state is computed from the amount raised and the countdown; no flag sets it
  for:
  - what
- id: goal
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  line: 16
  has: uint256 public constant SALE_GOAL = 2000 ether;
  says: the sale goal is a constant 2,000 ETH
  for:
  - what
- id: countdown-gate
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  lines:
  - 291
  - 295
  has: countdown = block.timestamp + 28 days;
  says: anyone can start a 28-day countdown, once only, and only after 700 ETH is raised
  for:
  - what
- id: countdown-zero
  call: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  fn: countdown()(uint256)
  args: []
  is: '0'
  says: no countdown has started at the block
  for:
  - what
- id: no-owner
  selector: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  fn: owner()
  absent: true
  says: the contract has no owner function
  for:
  - what
- id: treasury-only
  source: '0xa7b29a49840ba72caed95bcdda786b2f1ac8401a'
  file: contracts/PayETHDAO.sol
  lines:
  - 286
  - 289
  has: function changeTreasury(address payable newTreasury) external onlyTreasury {
  says: the treasury's only restricted function replaces the treasury address and does not touch the sale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-a7b29a49, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the sale is called open without saying who can change it; it should say nobody can close
    or change it (saleState is computed, no admin), it ends only at 2,000 ETH or 28 days after 700 ETH (the card
    was edited after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PayETHDAO: permit and delegateBySig are ECDSA-only; approve and delegate are direct. PQ-19, INFORMATIONAL
    from LOW. The refuter''s one point (nobody can close the sale) is now stated with source checks.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate are direct; saleState computed, no owner (lines 88-94, 291-295)"
  claims: "11085436cda9b8b8d89c09b6aa69a49763dc3259154d88ca65ded81590a7a523"
related: []
---

## What happens

Holders can approve and delegate votes by an ECDSA signature anyone submits, or by calling approve and delegate themselves. A holder that moves to real code loses the signed forms. No PAY exists until 700 ETH is raised; no one can close the sale, which ends at 2,000 ETH or 28 days after 700 ETH.

## Evidence

- [permit](https://etherscan.io/address/0xa7b29a49840ba72caed95bcdda786b2f1ac8401a#code) requires the ECDSA-recovered address to equal the owner; there is no ERC-1271 path.
- [delegateBySig](https://etherscan.io/address/0xa7b29a49840ba72caed95bcdda786b2f1ac8401a#code) delegates the votes of the address ECDSA recovers.
- [approve and delegate](https://etherscan.io/address/0xa7b29a49840ba72caed95bcdda786b2f1ac8401a#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

PayETHDAO inherits OpenZeppelin v5 ERC20Permit and ERC20Votes. permit (ERC20Permit lines 42-64) recovers with ECDSA.recover and requires the result to equal owner. delegateBySig (Votes lines 144-162) delegates for the recovered address. ECDSA.tryRecover calls ecrecover with all gas (ECDSA line 190) and treats a zero result as InvalidSignature, so under EIP-8151 both revert for a holder whose account has real code. approve (ERC20 lines 120-123), transfer and delegate (Votes lines 136-139) act for msg.sender with no signature. At the block totalSupply is 0: PAY is minted only by claimPay/claimPayAndDelegate (lines 124-133, 206) once totalRaised reaches milestone1 (700 ETH). The sale is Active (countdown 0, totalRaised 0.0101 ETH) and anyone can contribute (lines 80-86, 160); nobody can close or change it: saleState is computed from totalRaised and countdown (lines 88-94), the sale ends only at 2,000 ETH or 28 days after a countdown anyone may start once 700 ETH is raised (lines 291-295), there is no owner, and onlyTreasury guards only changeTreasury (line 286).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: OpenZeppelin v5 ERC20Permit and Votes have none; both use ECDSA.recover only.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (ECDSA line 190), so nothing breaks with nobody migrating.
- Ruled out: the path closed for good: the sale is active with no deadline set (countdown 0), and contributions from anyone can bring it to 700 ETH, after which PAY is minted and the signed paths matter.
- Ruled out: a separate forwarder: the recovery is in this address's own code (permit and delegateBySig inherited by PayETHDAO).
- Ruled out: copies: the dossier lists none; the family has one address, this one.
- Ruled out: an upgrade or admin: no proxy; the only privileged function is changeTreasury, which moves no funds and touches no signature path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
