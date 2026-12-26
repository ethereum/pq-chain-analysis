---
id: chickens-b5e76f21-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their Chickens NFTs'
status: confirmed
severity: INFORMATIONAL
justification: 'The only unstake refuses an account with code; 24 accounts with a stake already have some. The owner can let one in.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb5e76f213a39b0a294e563edff69ca9db2de78bf"
  name: "Chickens"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5e76f213a39b0a294e563edff69ca9db2de78bf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1a88cb989c496ac3e2637798b2e6318093d8ddb4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Unstake before the account moves to code; a delegated account can clear its delegation first and then unstake.'
evidence_level: onchain
checks:
- id: gate
  source: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  file: Chickens.sol
  line: 1995
  has: (msg.sender == tx.origin && size == 0)
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  file: Chickens.sol
  line: 1991
  has: size := extcodesize(acc)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: exit-doaction
  source: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  file: Chickens.sol
  lines:
  - 2050
  - 2053
  has: noCheaters
  says: doAction carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  file: Chickens.sol
  line: 2081
  has: _transfer(address(this), chickenOwner, id);
  says: unstaking transfers the token back to the staker
  for:
  - what
  - notes
- id: auth
  source: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  file: Chickens.sol
  line: 1904
  has: function setAuth(address add, bool isAuth) external onlyOwner
  says: the owner can let an account through the check
  for:
  - what
  - justification
  - notes
- id: plain-stake
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  data: '0x0d1657e80000000000000000000000000000000000000000000000000000000000000057'
  is: '0x000000000000000000000000fa2517ef09d710cbb034955ca49d87f09ee59d2500000000000000000000000000000000000000000000000000000000640942670000000000000000000000000000000000000000000000000000000000000001'
  says: 0xfa2517ef is the recorded staker of token 87
  for:
  - notes
- id: plain
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000000570000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfa2517ef09d710cbb034955ca49d87f09ee59d25'
  is: 0x
  says: an account without code can take that out
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000000570000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfa2517ef09d710cbb034955ca49d87f09ee59d25'
  override:
    '0xfa2517ef09d710cbb034955ca49d87f09ee59d25':
      code: '0x00'
  reverts_with: you're trying to cheat!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x54cd47c2f0fb09c468e15344fd68c54272d57246'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  data: '0x0d1657e80000000000000000000000000000000000000000000000000000000000000040'
  is: '0x00000000000000000000000054cd47c2f0fb09c468e15344fd68c54272d57246000000000000000000000000000000000000000000000000000000006409bd070000000000000000000000000000000000000000000000000000000000000001'
  says: 0x54cd47c2 is the recorded staker of token 64
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x54cd47c2f0fb09c468e15344fd68c54272d57246'
  reverts_with: you're trying to cheat!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x54cd47c2f0fb09c468e15344fd68c54272d57246'
  override:
    '0x54cd47c2f0fb09c468e15344fd68c54272d57246':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5e76f213a39b0a294e563edff69ca9db2de78bf'
  is: 920
  says: the contract holds 920 of its own tokens
  for:
  - whose
  - notes
- id: head-code
  code: '0x54cd47c2f0fb09c468e15344fd68c54272d57246'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a074-1298-7399-8af4-e60d5eebc092, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: doAction and claim carry noCheaters; an uncoded staker can unstake, the same call with code reverts, and the owner can setAuth."
  claims: "588d1d502aa9abcdfe0256fd8f218e6bb7ae04247a908c560edf77c2d1a0e5e3"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "c66b45ff2b1cb7ff233e16dfb9f2e347db13bbdaef9e8b37acd9240c2c15330b"
related: []
---

## What happens

This game holds the Chickens NFTs that users stake and gives them back only when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't unstake until the game's owner lets it. 24 stakers already have code.

## Evidence

- [doAction](https://etherscan.io/address/0xb5e76f213a39b0a294e563edff69ca9db2de78bf#code), which unstakes a token, refuses a caller that has code. claim, which mints the farming reward, refuses it too.
- [A staker](https://etherscan.io/address/0x54cd47c2f0fb09c468e15344fd68c54272d57246) with 67 NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

The NFT and the game are one contract. doAction with the action UNSTAKED returns a token to its staker. It carries noCheaters, which reads the caller's code size and compares the caller with tx.origin; an address in auth passes both. The owner can add an address to auth with setAuth; nothing obliges it to.

At the block, 125 accounts have 920 tokens staked; 24 of them have code, all of it EIP-7702 delegations, with 176 tokens. A delegated account can clear its delegation with its key and then unstake; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 24 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xfa2517ef, which has no code, can unstake, and is refused once it has one byte of code. 0x54cd47c2 is refused as it is.
- Every token was listed, and its recorded staker and that staker's code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4656: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 125 accounts; at 26,699,774, 24 have EIP-7702 delegations: 0xe757970b801e5b99ab24c5cd9b5152234cff3001, 0x01a7e0d59a07288fabb63ffa91b597d524e235fc, 0x54cd47c2f0fb09c468e15344fd68c54272d57246, 0x26013b787aac632a92483f669e2de85103ad2536, 0xcd01d997e3bdb0e469be606e31da6ebf4c16af4c, 0xb1e079854268985431935ce53aa54c8e1722fa0d, 0x268e8ef615670b275418d2787521ad27a4c9c310, 0xe6870dc1e2e4ac9d2f85739c80ad2530caa1ae31, 0xcb16f78e18f328d8ef1fd342465afa60c7f4e0ee, 0xa34d6e43bee8f1b1f6ca0c91fb4de96e9c8a4f9e, 0x52de7ebd426a0bc6dbf2b51785ca19e71529e97c, 0x2ec7b0b01d7c72a31f3834fe4f208c4d04d1cdac, 0xa43a8b5ca81ccfede49c7435d2cd89cd12e12845, 0x3e8ae5c434ceeda08bc0c3fabf407e7deeef1dc6, 0x862e845e7ac5e021d58bb7986500b12e7c4e5bb7, 0x07a2cdeee240e05c3c048dc03ccdae309d657162, 0x5d3087d1aa04235610cad6198598977b9b8156d3, 0xfb794dd075a698a54334265813f97bb57658bb26, 0x5b282d9b906a340b9bb20ef076dd5cfa82188ee3, 0x5722387e2950a8e8b8674d8c5de18d60bbb59f63, 0xb53b495c5ffd34b96591e7d9b0cd98ab297a7d0f, 0x948ade8e848ad86291f81c0c6ea284bec78de15f, 0xeea18c07617cedac2762361231bb908e8b05b17f, 0x7c7582643e67b443b0c3f82d0513ba3d25c09f92.
