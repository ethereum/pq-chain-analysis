---
id: staker-c8bddeff-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their Occult NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a staker moves its account to code; then the only call that returns its NFTs refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc8bddeffd870f2a66409d888f4d1517b78bd8312"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc8bddeffd870f2a66409d888f4d1517b78bd8312#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd3dec93c8ce4d21831e06b9763418b1b9321522e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  file: Staker.sol
  line: 277
  has: 'require(Address.isContract(msg.sender) == false, "Staking: no contracts");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  file: Address.sol
  line: 34
  has: size := extcodesize(account)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  file: Staker.sol
  line: 270
  has: function withdraw(uint16[] memory tokenIds)
  says: withdraw is the exit
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  data: '0x21130faf0000000000000000000000001e3a4d8d5941008e4515933a5f6ccf6ae865a279'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000002dc00000000000000000000000000000000000000000000000000000000000002fc00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000004df000000000000000000000000000000000000000000000000000000000000049500000000000000000000000000000000000000000000000000000000000004c5000000000000000000000000000000000000000000000000000000000000053d00000000000000000000000000000000000000000000000000000000000005430000000000000000000000000000000000000000000000000000000000000549000000000000000000000000000000000000000000000000000000000000054b00000000000000000000000000000000000000000000000000000000000005af00000000000000000000000000000000000000000000000000000000000005d600000000000000000000000000000000000000000000000000000000000006ad00000000000000000000000000000000000000000000000000000000000006be'
  says: token 732 is staked by 0x1e3a4d8d
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  data: '0x081bc3f10000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002dc'
  from: '0x1e3a4d8d5941008e4515933a5f6ccf6ae865a279'
  is: 0x
  says: that staker, without code, can call withdraw
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  data: '0x081bc3f10000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002dc'
  from: '0x1e3a4d8d5941008e4515933a5f6ccf6ae865a279'
  override:
    '0x1e3a4d8d5941008e4515933a5f6ccf6ae865a279':
      code: '0x00'
  reverts_with: 'Staking: no contracts'
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x594d888deb4c0c66f495f48f55c61faadf0f63d8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8bddeffd870f2a66409d888f4d1517b78bd8312'
  is: 16
  says: the contract holds 16 Occult tokens
  for:
  - whose
  - notes
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, the 3 stakers and 16 Occult NFTs held re-run at the block; no other function returns a staked NFT."
  claims: "513f30a46c13ace1331294e55470bdace8a0abbf65728cbe6a41dfe8dc4616e2"
related: []
---

## What happens

This pool keeps Occult NFTs that users stake and gives them back only to the staker itself. The call that does so refuses an account that has code. A staker whose account moves to code can no longer get its NFTs back.

## Evidence

- [withdraw](https://etherscan.io/address/0xc8bddeffd870f2a66409d888f4d1517b78bd8312#code) refuses a caller that has code. No other function returns a staked NFT.
- [The contract](https://etherscan.io/address/0xc8bddeffd870f2a66409d888f4d1517b78bd8312#code) holds 16 Occult NFTs. 0x1e3a4d8d has 14 of them staked and can take them out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw(uint16[]) starts with a check, which reads the caller's code size, and returns a token only to its recorded staker. The owner has no function that moves a staked NFT.

At the block, 3 accounts have 16 Occult NFTs staked; none of them has code. The pool holds 16. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1e3a4d8d, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the pool a transaction or moved an Occult token with it was listed, and its staked tokens and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
