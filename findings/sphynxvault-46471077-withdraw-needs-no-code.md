---
id: sphynxvault-46471077-withdraw-needs-no-code
format: 2
title: Users whose account has code cannot take their SPHYNX out of this vault
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves its account to code; then the vault refuses to return its deposit.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  name: SphynxVault
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4647107731a21107ba24cb487b8558a9f80fffb9#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: '0x0ddab4ca1da09e3c3e2a060454e7f5dfeea9a2b1'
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: notContract refuses an account with code, 2 coded holders read as delegation with stakes, shares and held SPHYNX match, origin guard and admin exit source match."
  claims: "b28ec3109762e5ac48555f6bd5cbf874f97a98e99aa7a5cccb037aeeca106f0d"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "4be28a570da0146c36d7d2c874d4e78cc57c189df98ab5c22df45894ce3493cf"
related: []
checks:
- id: plain
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  data: '0x853828b6'
  is: 0x
  from: '0xd946f9b357753e2978d612c7421c13478b75e20b'
  says: an account without code can call withdrawAll
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  data: '0x853828b6'
  reverts_with: contract not allowed
  from: '0xd946f9b357753e2978d612c7421c13478b75e20b'
  override:
    '0xd946f9b357753e2978d612c7421c13478b75e20b':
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
  code: '0x9ec7e00cc5cded7e2d82051e8621def12b46c500'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - what
  - notes
- id: refused
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  data: '0x853828b6'
  reverts_with: contract not allowed
  from: '0x9ec7e00cc5cded7e2d82051e8621def12b46c500'
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  data: '0x853828b6'
  is: 0x
  from: '0x9ec7e00cc5cded7e2d82051e8621def12b46c500'
  override:
    '0x9ec7e00cc5cded7e2d82051e8621def12b46c500':
      code: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: stake
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  fn: userInfo(address)(uint256)
  args:
  - '0xd946f9b357753e2978d612c7421c13478b75e20b'
  is: '6138986906392109743206453'
  says: 0xd946f9b3 has 6,138,986.91 vault shares
  for:
  - what
  - notes
- id: their-stake
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  fn: userInfo(address)(uint256)
  args:
  - '0x9ec7e00cc5cded7e2d82051e8621def12b46c500'
  is: '29045042119535166259195'
  says: 0x9ec7e00c has 29,045.04 vault shares
  for:
  - evidence-2
  - what
  - notes
- id: pool
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  fn: balanceOf()(uint256)
  is: '16983916701107096194665726'
  says: the vault counts 16,983,916.70 SPHYNX, what it stakes in a farm included
  for:
  - what
  - whose
  - notes
- id: shares
  call: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  fn: totalShares()(uint256)
  is: '15509480254513419151524183'
  says: the vault has 15,509,480.25 shares outstanding
  for:
  - whose
  - notes
- id: paid
  tx: '0x4138adc3a466317ac1ecce1c3db0db7652047af364f0388248a6e9836a52c32a'
  to: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  ok: true
  says: an earlier withdrawal paid its caller in SPHYNX
  for:
  - what
  - evidence-1
  - notes
- id: stuck
  selector: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  fn: inCaseTokensGetStuck(address)
  says: the code has the function the notes name for the admin
  for:
  - notes
- id: gate
  source: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  file: contracts/AutoSphynx.sol
  line: 911
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  file: contracts/AutoSphynx.sol
  line: 1176
  has: size := extcodesize(addr)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-all
  source: '0x4647107731a21107ba24cb487b8558a9f80fffb9'
  file: contracts/AutoSphynx.sol
  line: 950
  has: function withdrawAll() external notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: code-2
  code: "0x51c0a19fc731b41411616eaf52e255d9ca128b46"
  is: delegation
  says: "the other account with a deposit that has code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-2
  call: "0x4647107731a21107ba24cb487b8558a9f80fffb9"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x51c0a19fc731b41411616eaf52e255d9ca128b46"
  is: "3669512562461403439403"
  says: "0x51c0a19f has 3,669.51 vault shares"
  for:
  - notes
- id: origin
  source: "0x4647107731a21107ba24cb487b8558a9f80fffb9"
  file: "contracts/AutoSphynx.sol"
  line: 912
  has: "require(msg.sender == tx.origin, \"proxy contract not allowed\");"
  says: "the check also requires the caller to be the transaction's origin"
  for:
  - notes
- id: head-code
  code: '0x9ec7e00cc5cded7e2d82051e8621def12b46c500'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
---

## What happens

This vault keeps users' SPHYNX and gives it back only to the user itself, in a call that refuses an account with code. A user whose account moves to code can no longer get its SPHYNX back. 2 accounts with a deposit already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x4647107731a21107ba24cb487b8558a9f80fffb9#code) refuse every account with code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x9ec7e00cc5cded7e2d82051e8621def12b46c500) with 29,045.04 vault shares already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and withdrawAll read the caller's code size and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The vault stakes the SPHYNX in a farm. Its admin can pull everything from the farm (emergencyWithdraw) and take tokens out with inCaseTokensGetStuck; nothing obliges it to repay a refused user. At the block 25 accounts have a deposit, 15,509,480.25 shares in all, against 16,983,916.70 SPHYNX counted by the vault; 2 of them have code, EIP-7702 delegations, with 32,714.55 shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- eth_getCode at block 26,660,000: 9,892 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,660,000: 0x0ddab4ca1da09e3c3e2a060454e7f5dfeea9a2b1
- Sourcify for 0x4647107731a21107ba24cb487b8558a9f80fffb9: verified, name SphynxVault
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the user, for up to four users without code and four with a delegation; all gave the same answers.
- Every account that ever sent the contract a transaction was listed, and its deposit and code read at the block. Shares credited by a deposit for another user can be missing from that list.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 25 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x9ec7e00cc5cded7e2d82051e8621def12b46c500, 0x51c0a19fc731b41411616eaf52e255d9ca128b46.
