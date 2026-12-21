---
id: binaryoption-e9a3217b-stipend-locked-payout
format: 2
title: 'BinaryOption returns a winning stake only by a 2,300-gas transfer'
status: candidate
severity: INFORMATIONAL
justification: 'Only the escrow closes a session, paying a winning stake by transfer; an investor whose code can''t take it gets nothing.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a"
  name: "BinaryOption"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 8585
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Close the open session or return its stake before the investor''s account takes code that can''t accept a 2,300-gas transfer.'
evidence_level: onchain
checks:
- id: crowdsale-reopen-other
  call: '0x8d80de8a78198396329dfa769ad54d24bf90e7aa'
  data: '0xf5d97789000000000000000000000000e9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can set it'
  for: [evidence-3, notes]
- id: only-escrow
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  line: 597
  has: 'require(msg.sender==escrow);'
  says: 'onlyEscrow requires the escrow'
  for: [what, evidence-1, justification]
- id: close-session
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  lines: [811, 814]
  has: 'function closeSession (uint _priceClose) public onlyEscrow {'
  says: 'closeSession is public and onlyEscrow'
  for: [what, evidence-1, justification]
- id: investor-stored
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  lines: [774, 776]
  has: 'session.investor[session.investorCount] = msg.sender; session.win[session.investorCount] = _choose; session.amountInvest[session.investorCount] = msg.value;'
  says: 'invest stores the sender as the investor with its choice and stake'
  for: [what, evidence-1, whose]
- id: push
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  lines: [824, 827]
  has: 'if (session.win[i]==result) { etherToBuy = (session.amountInvest[i] - session.amountInvest[i] * rateFee / 100) * rateWin / 100; uint etherReturn = session.amountInvest[i] - session.amountInvest[i] * rateFee / 100; (session.investor[i]).transfer(etherReturn);'
  says: 'a winning investor gets its stake less the fee by a 2,300-gas transfer'
  for: [what, evidence-1, justification, action]
- id: buy-nac
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  line: 831
  has: 'namiContract.buy.value(etherToBuy)(session.investor[i]);'
  says: 'every investor''s close also buys NAC from the crowdsale for the investor'
  for: [notes]
- id: buy-gate
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  line: 344
  has: 'require(now <= 1522281600 || msg.sender == binaryAddress);'
  says: 'the crowdsale''s buy after March 2018 accepts only its binaryAddress'
  for: [evidence-3, notes]
- id: withdraw-multisig
  source: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  file: BinaryOption.sol
  lines: [671, 690]
  has: 'namiMultiSigWallet.transfer(_amount); } } /// @dev safe withdraw Ether to one of owner of nami multisignature wallet /// @param _withdraw address to withdraw function safeWithdraw(address _withdraw, uint _amount) public onlyEscrow { NamiMultiSigWallet namiWallet = NamiMultiSigWallet(namiMultiSigWallet); if (namiWallet.isOwner(_withdraw)) { _withdraw.transfer(_amount); }'
  says: 'the escrow''s withdrawals pay only the Nami multisig or one of its owners'
  for: [what, whose, notes]
- id: escrow
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  fn: escrow()(address)
  is: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  says: 'the escrow is 0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  for: [evidence-1, notes]
- id: escrow-eoa
  code: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  is: empty
  says: 'the escrow is an account with no code'
  for: [notes]
- id: escrow-nonce
  nonce: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  is: 7236
  says: 'the escrow has sent 7,236 transactions'
  for: [notes]
- id: escrow-nonce-2021
  nonce: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  is: 7236
  at: 12000000
  says: 'the escrow had sent the same 7,236 transactions by block 12,000,000'
  for: [notes]
- id: session
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  fn: session()(uint256,uint256,uint256,bool,bool,bool,uint256)
  is: [0, 0, 1526158809, false, true, true, 1]
  says: 'a session opened on 2018-05-12 is still open for investment, with one investor'
  for: [evidence-2, whose, notes]
- id: investors
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  fn: getInvestors()(address[20])
  is: ['0x34aacf300fc1625f0b16012d196ed0bdd3bf0deb', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000']
  says: 'the session''s one investor is 0x34aacf300fc1625f0b16012d196ed0bdd3bf0deb'
  for: [evidence-2, whose, notes]
- id: amounts
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  fn: getAmount()(uint256[20])
  is: [110000000000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  says: 'its stake is 0.11 ETH'
  for: [evidence-2, whose, notes]
- id: fee
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  fn: rateFee()(uint256)
  is: 5
  says: 'the fee is 5% of the stake'
  for: [what, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a']
  is: 5725770000000000000
  says: 'the contract holds 5.72577 ETH'
  for: [whose, notes]
- id: investor-not-owner
  call: '0x4e237f139582708a592a14034b3c1a5b38da45a6'
  fn: isOwner(address)(bool)
  args: ['0x34aacf300fc1625f0b16012d196ed0bdd3bf0deb']
  is: false
  says: 'the investor is not an owner of the Nami multisig, so safeWithdraw cannot pay it'
  for: [what, notes]
- id: crowdsale-binary
  call: '0x8d80de8a78198396329dfa769ad54d24bf90e7aa'
  fn: binaryAddress()(address)
  is: '0xca293800147768bece42669bb29995f1b238d456'
  says: 'the crowdsale''s binaryAddress is not this contract'
  for: [evidence-3, notes]
- id: crowdsale-reopen
  call: '0x8d80de8a78198396329dfa769ad54d24bf90e7aa'
  data: '0xf5d97789000000000000000000000000e9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  from: '0xca293800147768bece42669bb29995f1b238d456'
  is: '0x'
  says: 'the crowdsale''s escrow can set binaryAddress back to this contract'
  for: [evidence-3, notes]
- id: crowdsale-escrow-eoa
  code: '0xca293800147768bece42669bb29995f1b238d456'
  is: empty
  says: 'the crowdsale''s escrow is an account with no code'
  for: [notes]
- id: close-invest-ok
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  data: '0x2c710cc80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  is: '0x'
  says: 'the escrow can close the session''s investment window'
  for: [notes]
- id: close-today
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  data: '0xa3bfdf470000000000000000000000000000000000000000000000000000000000000002'
  from: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  override:
    '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000100'
  reverts: true
  says: 'with the window closed at price 1, closing at price 2 reverts while the crowdsale refuses this contract''s buy'
  for: [notes]
- id: close-ok
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  data: '0xa3bfdf470000000000000000000000000000000000000000000000000000000000000002'
  from: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  override:
    '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000100'
    '0x8d80de8a78198396329dfa769ad54d24bf90e7aa':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000e9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  is: '0x'
  says: 'with the window closed at price 1 and the crowdsale accepting this contract, the escrow closes the session at price 2 as a win'
  for: [what, evidence-2, justification]
- id: close-reverts-code
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  data: '0xa3bfdf470000000000000000000000000000000000000000000000000000000000000002'
  from: '0x59eda0839bb10479d20258a7c264a30a43e88bc9'
  override:
    '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000100'
    '0x8d80de8a78198396329dfa769ad54d24bf90e7aa':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000e9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
    '0x34aacf300fc1625f0b16012d196ed0bdd3bf0deb':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the investor, the same close reverts'
  for: [what, evidence-2, justification, action]
- id: close-other
  call: '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  data: '0xa3bfdf470000000000000000000000000000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000100'
    '0x8d80de8a78198396329dfa769ad54d24bf90e7aa':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000e9a3217b3e9c7384dd62c0159ab05ea00ab4093a'
  reverts: true
  says: 'nobody but the escrow can close it'
  for: [what, evidence-1, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

BinaryOption takes ETH stakes on whether the ETH price rises. Only the escrow closes a session, and it returns a winner's stake less a 5% fee with transfer. If the investor's account has code that can't take the 2,300-gas stipend, the close reverts and the stake stays.

## Evidence

- [closeSession](https://etherscan.io/address/0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a#code) is onlyEscrow and pays investor.transfer(etherReturn) to the address invest stored; no investor can withdraw.
- An open session holds a 0.11 ETH stake. Simulated with the crowdsale accepting this game again, [closeSession](https://etherscan.io/address/0xe9a3217b3e9c7384dd62c0159ab05ea00ab4093a#code) as a win succeeds, but reverts with revert-only code at the investor.
- Closed today, but it can reopen: the [crowdsale](https://etherscan.io/address/0x8d80de8a78198396329dfa769ad54d24bf90e7aa#code) that closeSession buys from accepts another address, and its escrow 0xca293800 can set this contract back.

## Reviewer notes

### Mechanism

invest (lines 767-779) stores msg.sender, its choice and msg.value in the open session. closeInvest (lines 783-792) and closeSession (lines 811-848) are onlyEscrow (line 597). closeSession compares the escrow's closing price with the opening price; an investor who chose right gets its stake less rateFee (5%) by investor.transfer (line 827), and every investor's NAC purchase is sent to the crowdsale's buy (line 831). A failed transfer reverts the whole close, so the session and its stake stay. A losing investor is paid no ETH. There is no investor withdrawal or cancel. The escrow's withdrawEther and safeWithdraw (lines 671-690) pay only the Nami multisig 0x4e237f13 or one of its owners, and the investor is not an owner. changeEscrow (lines 608-613) only changes who closes. The contract is not a proxy.

At block 26,660,000 the contract holds 5.72577 ETH. The session opened on 2018-05-12 is still open for investment, with one investor, 0x34aacf300fc1625f0b16012d196ed0bdd3bf0deb (no code), who staked 0.11 ETH on a rise. The rest of the balance is not booked to any investor, so the balance is mixed. The escrow 0x59eda0839bb10479d20258a7c264a30a43e88bc9 has no code and the same nonce, 7,236, at block 12,000,000 (March 2021): the path is dormant, but a quiet key is presumed live and can still close.

Today closeSession also reverts for any investor: the crowdsale 0x8d80de8a's buy after March 2018 accepts only its binaryAddress (line 344), which is 0xca293800, not this contract. The crowdsale's escrow 0xca293800 (no code) can set binaryAddress back to this contract, so the guard has a setter and the path can reopen.

Reopening condition: the crowdsale's binaryAddress must be this contract again. Setter: changeBinaryAddress(address) on 0x8d80de8a78198396329dfa769ad54d24bf90e7aa, only its escrow 0xca293800147768bece42669bb29995f1b238d456. Until then closeSession reverts.

### Checks

- Header facts: this address alone, at block 26,660,000.
- The escrow can close the investment window. With the window closed at price 1 (slots 3 and 6) and the crowdsale's binaryAddress (slot 11) set to this contract, closing at price 2 from the escrow returns; with revert-only code at the investor it reverts; from another caller it reverts. Without the crowdsale change it reverts.
- Ruled out: another exit for the stake (no investor withdraw; the escrow's withdrawals pay only the multisig or its owners; no upgrade path).
- Ruled out: PQ-16/17/19: no signature is checked on the path.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant escrow does not take it out.
- 2026-12-21: #4209: the setting that must be put back, and its setter, stated as a reopening condition (the lead, 21:51 UTC).
