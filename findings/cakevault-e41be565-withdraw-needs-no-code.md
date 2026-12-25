---
id: cakevault-e41be565-withdraw-needs-no-code
format: 2
title: Users whose account has code cannot take their EHX out of this vault
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves its account to code; then the vault refuses to return its deposit.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  name: CakeVault
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe41be5650e9a177d9cc2bf95552afc41cc7770a0#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xa55cde11b2932954603ec754ba0385c650df36be'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.
evidence_level: source
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c2-f48c-72d9-89c8-36634b6820e3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: notContract and origin guards match source, 8 coded holders read as delegation with stakes, shares, held EHX and earlier tx match."
  claims: "645b0210ec1f81c320a96fd547afc9e06a98add44e97e71c81b88c405302e947"
- who: "skylenet:T-01a2a10b-8d43-760d-810c-bfceb75812c9, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and withdrawAll refuse a coded caller and pay only the caller; shares, given-stake and given-code back the recount of 138 depositors with 9 delegated"
  claims: "6267040d650884d69f7afbd3ebb60ff72a489b67f8fb6564c45ca91ce25e4552"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "980dc5aaed27cb6551a755f75193a6aa08030046a5453fe97d58c78e80ab5bd0"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "cc2d77042a75eefece109183a84ee7881d56c4268af66e5b7a37b6b017573203"
related: []
checks:
- id: plain
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  data: '0x853828b6'
  is: 0x
  from: '0xc823a1eaa5b271fcd9ecc419e8cc2e78c08d3d38'
  says: an account without code can call withdrawAll
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  data: '0x853828b6'
  reverts_with: contract not allowed
  from: '0xc823a1eaa5b271fcd9ecc419e8cc2e78c08d3d38'
  override:
    '0xc823a1eaa5b271fcd9ecc419e8cc2e78c08d3d38':
      code: '0x00'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action
  - notes
- id: their-code
  code: '0x2394dea7ca33e3996d703599d4cb14505740a41d'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - what
  - notes
- id: refused
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  data: '0x853828b6'
  reverts_with: contract not allowed
  from: '0x2394dea7ca33e3996d703599d4cb14505740a41d'
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  data: '0x853828b6'
  is: 0x
  from: '0x2394dea7ca33e3996d703599d4cb14505740a41d'
  override:
    '0x2394dea7ca33e3996d703599d4cb14505740a41d':
      code: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: stake
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  fn: userInfo(address)(uint256)
  args:
  - '0xc823a1eaa5b271fcd9ecc419e8cc2e78c08d3d38'
  is: '629208785446530142738179'
  says: 0xc823a1ea has 629,208.79 vault shares
  for:
  - what
  - notes
- id: their-stake
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  fn: userInfo(address)(uint256)
  args:
  - '0x2394dea7ca33e3996d703599d4cb14505740a41d'
  is: '2293816065967428592'
  says: 0x2394dea7 has 2.29 vault shares
  for:
  - evidence-2
  - what
  - notes
- id: pool
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  fn: balanceOf()(uint256)
  is: '3612045265175102272556907'
  says: the vault counts 3,612,045.27 EHX, what it stakes in a farm included
  for:
  - what
  - whose
  - notes
- id: shares
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  fn: totalShares()(uint256)
  is: '3314855787504437071773483'
  says: the vault has 3,314,855.79 shares outstanding
  for:
  - whose
  - notes
- id: paid
  tx: '0xa85915eff08362fbaa975ac6d1320f0762f08f4bcb15066e9dfdc12275dd06fb'
  to: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  ok: true
  says: an earlier withdrawal paid its caller in EHX
  for:
  - what
  - evidence-1
  - notes
- id: registered
  tx: '0x8cc63e42c7ef1780631cdbd5d89e1cf3325d2b804a59113403b236d5d1c8e86c'
  to: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  ok: true
  says: the admin's registerStakes gave 57 accounts their stakes
  for:
  - notes
- id: given-stake
  call: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  fn: userInfo(address)(uint256)
  args:
  - '0x98cbda9a45955af7722f7515613159d55309f65a'
  is: '66500000000000000000000'
  says: 0x98cbda9a, one of those accounts, has 66,500 vault shares
  for:
  - what
  - notes
- id: given-code
  code: '0x98cbda9a45955af7722f7515613159d55309f65a'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - what
  - notes
- id: stuck
  selector: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  fn: inCaseTokensGetStuck(address)
  says: the code has the function the notes name for the admin
  for:
  - notes
- id: gate
  source: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  file: contracts/autocompound.sol
  line: 974
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  file: contracts/autocompound.sol
  line: 1256
  has: size := extcodesize(addr)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-all
  source: '0xe41be5650e9a177d9cc2bf95552afc41cc7770a0'
  file: contracts/autocompound.sol
  line: 1013
  has: function withdrawAll() external notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: code-2
  code: "0x98ffaf291c3caf8cfd6b0fc3dfd6c8bfd9b55301"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-2
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x98ffaf291c3caf8cfd6b0fc3dfd6c8bfd9b55301"
  is: "2000000000000000000"
  says: "0x98ffaf29 has 2.00 vault shares"
  for:
  - notes
- id: code-3
  code: "0x8e57fe4360fab5103e2b4af9c45abe19568c5786"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-3
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x8e57fe4360fab5103e2b4af9c45abe19568c5786"
  is: "1164513156008664045"
  says: "0x8e57fe43 has 1.16 vault shares"
  for:
  - notes
- id: code-4
  code: "0x905337deebbabcc2c57803069188e35378adf310"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-4
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x905337deebbabcc2c57803069188e35378adf310"
  is: "1150802546773434462"
  says: "0x905337de has 1.15 vault shares"
  for:
  - notes
- id: code-5
  code: "0x8b4b093d823559c08f6e4fb5231b5770c582f5bd"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-5
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x8b4b093d823559c08f6e4fb5231b5770c582f5bd"
  is: "830824481694964069"
  says: "0x8b4b093d has 0.83 vault shares"
  for:
  - notes
- id: code-6
  code: "0x6895cf0c00e416dcb7e2e78254015118a4c8f84e"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-6
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x6895cf0c00e416dcb7e2e78254015118a4c8f84e"
  is: "2000000000000000000"
  says: "0x6895cf0c has 2.00 vault shares"
  for:
  - notes
- id: code-7
  code: "0xa50ffabfe1514ae344d76fb2ddb646dc3ff40e4d"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-7
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0xa50ffabfe1514ae344d76fb2ddb646dc3ff40e4d"
  is: "1142687717249166287"
  says: "0xa50ffabf has 1.14 vault shares"
  for:
  - notes
- id: code-8
  code: "0x29f7a08cae67ea66dca1f51a5266c5471f7bc96f"
  is: delegation
  says: "one of the 8 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-8
  call: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x29f7a08cae67ea66dca1f51a5266c5471f7bc96f"
  is: "1087992494672874379"
  says: "0x29f7a08c has 1.09 vault shares"
  for:
  - notes
- id: origin
  source: "0xe41be5650e9a177d9cc2bf95552afc41cc7770a0"
  file: "contracts/autocompound.sol"
  line: 975
  has: "require(msg.sender == tx.origin, \"proxy contract not allowed\");"
  says: "the check also requires the caller to be the transaction's origin"
  for:
  - notes
- id: head-code
  code: '0x2394dea7ca33e3996d703599d4cb14505740a41d'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
---

## What happens

This vault keeps users' EHX and gives it back only to the user itself, in a call that refuses an account with code. A user whose account moves to code can no longer get its EHX back. 9 accounts with a deposit already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xe41be5650e9a177d9cc2bf95552afc41cc7770a0#code) refuse every account with code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x2394dea7ca33e3996d703599d4cb14505740a41d) with 2.29 vault shares already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and withdrawAll read the caller's code size and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The vault stakes the EHX in a farm. Its admin can pull everything from the farm (emergencyWithdraw) and take tokens out with inCaseTokensGetStuck; nothing obliges it to repay a refused user. At the block 138 accounts have a deposit, 3,314,855.79 shares in all, every share outstanding, against 3,612,045.27 EHX counted by the vault; 9 of them have code, EIP-7702 delegations, with 66,511.67 shares. 57 of the stakes were given by the admin's registerStakes before the first deposit; 9 of those accounts never sent the vault a transaction. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 9 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- eth_getCode at block 26,660,000: 17,349 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xa55cde11b2932954603ec754ba0385c650df36be
- Sourcify for 0xe41be5650e9a177d9cc2bf95552afc41cc7770a0: verified, name CakeVault
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the user, for up to four users without code and four with a delegation; all gave the same answers.
- Every account that ever sent the contract a transaction, appears in its events or in a call to it, or was given a stake by registerStakes was listed, and its deposit and code read at the block; the deposits add up to totalShares.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-23: #4734: recounted from the vault's own state: 138 depositors, not 129, with every share outstanding, and 9 with code, not 8; 9 stakes the admin gave by registerStakes were missing.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 138 accounts; at 26,699,774, 9 have EIP-7702 delegations: 0x2394dea7ca33e3996d703599d4cb14505740a41d, 0x98cbda9a45955af7722f7515613159d55309f65a, 0x98ffaf291c3caf8cfd6b0fc3dfd6c8bfd9b55301, 0x8e57fe4360fab5103e2b4af9c45abe19568c5786, 0x905337deebbabcc2c57803069188e35378adf310, 0x8b4b093d823559c08f6e4fb5231b5770c582f5bd, 0x6895cf0c00e416dcb7e2e78254015118a4c8f84e, 0xa50ffabfe1514ae344d76fb2ddb646dc3ff40e4d, 0x29f7a08cae67ea66dca1f51a5266c5471f7bc96f.
