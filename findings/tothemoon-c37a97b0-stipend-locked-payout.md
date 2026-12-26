---
id: tothemoon-c37a97b0-stipend-locked-payout
format: 2
title: 'ToTheMoon refunds a deposit only by a 2,300-gas transfer the owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner refunds deposits, by transfer to each depositor; a depositor whose code can''t take it gets nothing back.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc37a97b06b5586f18f64c69c88f13343b3350c4b"
  name: "ToTheMoon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc37a97b06b5586f18f64c69c88f13343b3350c4b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xee595dbfd1801f83ffdfd63be33e8d916ccfec17"
value:
  usd: 1574
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Refund each remaining deposit before the depositor''s account takes code that can''t accept a 2,300-gas transfer.'
evidence_level: onchain
checks:
- id: deposit
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  lines: [55, 59]
  has: 'receive() external payable { require(msg.value > 0, "must be greater than 0"); require(block.timestamp < deadline, "deadline passed"); deposits[msg.sender] += msg.value; totalDeposits += msg.value;'
  says: 'ETH sent before the deadline is booked as the sender''s deposit'
  for: [what, evidence-1, whose]
- id: no-withdraw
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  lines: [63, 70]
  has: '// function withdraw(uint256 amount) external nonReentrant {'
  says: 'the depositor''s own withdraw is commented out'
  for: [what, evidence-1, notes]
- id: drain-owner
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  line: 107
  has: 'function drain(address[] calldata accounts) external onlyOwner nonReentrant {'
  says: 'drain is external and onlyOwner'
  for: [what, evidence-1, justification]
- id: push
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  lines: [113, 117]
  has: 'uint256 amount = deposits[accounts[i]]; deposits[accounts[i]] = 0; totalDeposits -= amount; amounts[i] = amount; payable(accounts[i]).transfer(amount);'
  says: 'drain pays each listed depositor its own deposit by a 2,300-gas transfer'
  for: [what, evidence-1, justification, action]
- id: swap-owner
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  lines: [73, 77]
  has: 'function swap( uint256 amountOutMin ) external onlyOwner { require(totalBought == 0, "already bought"); uint256 amountIn = address(this).balance;'
  says: 'the owner''s swap turns the whole balance into tokens'
  for: [notes]
- id: owner
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  fn: owner()(address)
  is: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  says: 'the owner is 0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  for: [evidence-1, notes]
- id: owner-eoa
  code: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  is: empty
  says: 'the owner is an account with no code'
  for: [notes]
- id: owner-nonce
  nonce: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  is: 22
  says: 'the owner has sent 22 transactions'
  for: [notes]
- id: owner-nonce-2024
  nonce: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  is: 22
  at: 20042000
  says: 'the owner had sent the same 22 transactions by block 20,042,000'
  for: [notes]
- id: deadline
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  fn: deadline()(uint256)
  is: 1717747200
  says: 'deposits closed on 2024-06-07'
  for: [notes]
- id: not-bought
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  fn: totalBought()(uint256)
  is: 0
  says: 'nothing has been bought, so drain is still open'
  for: [notes]
- id: total-deposits
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  fn: totalDeposits()(uint256)
  is: 1050000000000000000
  says: 'deposits still booked total 1.05 ETH'
  for: [whose, notes]
- id: deposit-a424
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  fn: deposits(address)(uint256)
  args: ['0xa424f97476b89705ba25964747264c61ab14df5b']
  is: 1000000000000000000
  says: '0xa424f97476b89705ba25964747264c61ab14df5b has a 1 ETH deposit'
  for: [evidence-2, whose, notes]
- id: deposit-5ea9
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  fn: deposits(address)(uint256)
  args: ['0x5ea9ccef88538cfbb0aa3976fafb51dcab847e10']
  is: 50000000000000000
  says: '0x5ea9ccef88538cfbb0aa3976fafb51dcab847e10 has a 0.05 ETH deposit'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc37a97b06b5586f18f64c69c88f13343b3350c4b']
  is: 1050000000000000000
  says: 'the contract holds 1.05 ETH, exactly the booked deposits'
  for: [whose, notes]
- id: depositor-eoa
  code: '0xa424f97476b89705ba25964747264c61ab14df5b'
  is: empty
  says: 'the 1 ETH depositor is an account with no code'
  for: [notes]
- id: drain-ok
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  data: '0x01fa415000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a424f97476b89705ba25964747264c61ab14df5b'
  from: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  is: '0x'
  says: 'the owner can refund the 1 ETH deposit to its depositor'
  for: [what, evidence-2, justification]
- id: drain-reverts-code
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  data: '0x01fa415000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a424f97476b89705ba25964747264c61ab14df5b'
  from: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  override:
    '0xa424f97476b89705ba25964747264c61ab14df5b':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the depositor, the same refund reverts'
  for: [what, evidence-2, justification, action]
- id: drain-other
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  data: '0x01fa415000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a424f97476b89705ba25964747264c61ab14df5b'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'nobody but the owner can refund it'
  for: [what, evidence-1, justification]
- id: swap-ok
  call: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  data: '0x94b918de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xee595dbfd1801f83ffdfd63be33e8d916ccfec17'
  is: '0x'
  says: 'the owner can still swap the balance into tokens'
  for: [notes]
- id: emergency
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  lines: [122, 126]
  has: 'function emergency() external onlyOwner { require(totalBought > 0, "bought none"); uint256 amount = IERC20(token).balanceOf(address(this)); IERC20(token).safeTransfer(msg.sender, amount); }'
  says: 'the owner can move the tokens to the owner with emergency after a swap'
  for: [notes]
- id: drain-guard
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  line: 108
  has: 'require(totalBought == 0, "already bought");'
  says: 'drain works only while totalBought is 0, which swap changes'
  for: [notes]
- id: claim-tokens
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: ToTheMoon.sol
  line: 103
  has: 'IERC20(token).safeTransfer(msg.sender, amount);'
  says: 'claim pays the depositor ERC-20 tokens, not ETH'
  for: [notes]
- id: transfer-owner
  source: '0xc37a97b06b5586f18f64c69c88f13343b3350c4b'
  file: Ownable.sol
  line: 69
  has: 'function transferOwnership(address newOwner) public virtual onlyOwner {'
  says: 'the owner can transfer ownership with transferOwnership'
  for: [notes]

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: drain is onlyOwner and pays each depositor by transfer; swap is onlyOwner, closes drain and leaves tokens the owner can take with emergency; the depositor is no code; with revert-only code drain reverts; 1.05 ETH held."
  claims: "e8a65b1b42aa7641b0e6d1d1791c6f68817b10e18afbe695554bfa2fee4cccd6"
related: []
---

## What happens

ToTheMoon pooled ETH deposits to buy a token. Nothing was bought, and the owner refunds deposits with drain, which pays each depositor by transfer. If a depositor's account has code that can't take the 2,300-gas stipend, drain reverts and the deposit stays.

## Evidence

- [drain](https://etherscan.io/address/0xc37a97b06b5586f18f64c69c88f13343b3350c4b#code) is onlyOwner and pays each depositor its deposit by transfer; the depositor's own withdraw is commented out.
- A 1 ETH deposit remains: [drain](https://etherscan.io/address/0xc37a97b06b5586f18f64c69c88f13343b3350c4b#code) refunds it from the owner and reverts with revert-only code at its depositor.

## Reviewer notes

### Mechanism

receive (lines 55-61) books msg.value as deposits[msg.sender] until the deadline. The depositor's withdraw (lines 63-70) is commented out, so no depositor can take ETH back. drain (lines 107-120) is onlyOwner and, while totalBought is 0, pays each listed depositor its own deposit with payable(accounts[i]).transfer(amount) (line 117); a failed transfer reverts the whole drain, so the deposit stays booked. The owner's other path, swap (lines 73-93), is onlyOwner and turns the whole balance into tokens held by the contract; each depositor then claims tokens itself with claim() (lines 95-105), an ERC-20 transfer that does not call the depositor's receive code. swap and drain both require totalBought == 0 (lines 76 and 108), so once the owner swaps, drain is closed for good; the owner's emergency() (lines 122-126) can move the tokens to the owner. swap does not pay the depositor's ETH: the ETH goes to the router, and the depositor's ETH refund path remains drain's 2,300-gas transfer. The owner 0xee595dbfd1801f83ffdfd63be33e8d916ccfec17 can transfer ownership with transferOwnership(address) (Ownable.sol line 69). The contract is not a proxy.

At block 26,660,000 the contract holds 1.05 ETH, exactly the booked deposits, so the balance is the users'. Deposits closed on 2024-06-07 and nothing was bought. Two deposits remain: 1 ETH of 0xa424f97476b89705ba25964747264c61ab14df5b (no code) and 0.05 ETH of 0x5ea9ccef88538cfbb0aa3976fafb51dcab847e10. The owner 0xee595dbfd1801f83ffdfd63be33e8d916ccfec17 has no code and the same nonce, 22, at block 20,042,000 (June 2024): the path is dormant, but a quiet key is presumed live and can still refund.

### Checks

- Header facts: this address alone, at block 26,660,000.
- drain of the 1 ETH depositor from the owner returns; with revert-only code at the depositor it reverts; from another caller it reverts with the Ownable message. swap(0) from the owner returns.
- Ruled out: a depositor's own exit for ETH (withdraw commented out; claim pays tokens only after a swap); the owner's swap is not an exit for the depositor's ETH: it is onlyOwner, sends the ETH to the router, closes drain for good (totalBought > 0), and leaves tokens that the owner can take with emergency; no upgrade path.
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant owner does not take it out.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
