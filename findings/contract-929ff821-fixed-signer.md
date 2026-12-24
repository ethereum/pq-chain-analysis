---
id: contract-929ff821-fixed-signer
format: 2
title: SmartCredit loan contract registers no new loans once its borrower has real code
status: confirmed
severity: INFORMATIONAL
justification: Only a SmartCredit creator sends the borrower's signed loan, so the borrower cannot vouch in its own transaction.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x929ff82144c65c17d2feb389efbff65d3a36f8ca"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x929ff82144c65c17d2feb389efbff65d3a36f8ca#code
  proxy_of: "0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 137
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Tell the borrower to take any loans before its account takes real code; it withdraws unlocked funds by its own call.
evidence_level: bytecode
checks:
- id: caller-gate
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 60007331ba589072278d82207212702de9a1c2b9d42c2833146107d4
  says: loan registration (0x6e764a3c) first requires the caller to be the SmartCredit contract 0x31ba...2c28
  for:
  - justification
  - evidence-1
  - what
- id: reg-other
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  data: '0x6e764a3c000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x09ca3520fe3f26edaacd95284ec4ba506b7a905f'
  reverts_with: 'Loan Contract: Caller must be SmartCredit Contract'
  says: the borrower itself cannot register a loan here
  for:
  - justification
  - what
- id: borrower-load
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 5b6000546201000090046001600160a01b031661083c610800
  says: registration then loads the borrower stored in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 5b6001600160a01b0316146108625760405162461bcd60e51b815260040161035f906121e056
  says: the recovered address must equal the stored borrower, else it reverts with the text at 0x21e0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-text
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 4c6f616e20436f6e74726163743a20496e76616c6964207369676e6174757265
  says: 'the text is ''Loan Contract: Invalid signature'''
  for:
  - notes
- id: rec
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 5b6000600186868686604051600081526020016040526040516115989493929190611fb1565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: init-once
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  data: '0x2391b6a6000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer that writes the borrower (0x2391b6a6) cannot run again
  for:
  - justification
- id: borrower
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  fn: getBorrower()(address)
  is: '0x09ca3520fe3f26edaacd95284ec4ba506b7a905f'
  says: the stored borrower is 0x09ca3520fe3f26edaacd95284ec4ba506b7a905f
  for:
  - evidence-2
  - notes
- id: borrower-code
  code: '0x09ca3520fe3f26edaacd95284ec4ba506b7a905f'
  is: empty
  says: the borrower has no code at the block
  for:
  - evidence-2
  - notes
- id: borrower-nonce
  nonce: '0x09ca3520fe3f26edaacd95284ec4ba506b7a905f'
  is: 226
  says: the borrower has sent 226 transactions
  for:
  - notes
- id: withdraw-other
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  data: '0x38e4f064000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Loan Contract: Authorized only for borrower'
  says: withdrawAsset is refused to anyone but the borrower
  for:
  - whose
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  is: 0
  says: this address holds 0 ETH
  for:
  - what
- id: locked-eth
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  data: '0x1bc6dec8000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 0 ETH is locked for loans
  for:
  - what
- id: main-creator
  call: '0x31ba589072278d82207212702de9a1c2b9d42c28'
  data: '0xcd2e2ddb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'SmartCredit: Caller is not a creator'
  says: the SmartCredit batch that registers loans is open only to creators
  for:
  - justification
  - notes
- id: main-paused
  call: '0x31ba589072278d82207212702de9a1c2b9d42c28'
  fn: paused()(bool)
  is: false
  says: the SmartCredit contract is not paused
  for:
  - notes
- id: creators
  call: '0x31ba589072278d82207212702de9a1c2b9d42c28'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x828634d95e775031b9ff576b159a8509d3053581a8c9c4d7d86899e0afcd882f'
  is: 2
  says: two accounts hold CREATOR_ROLE
  for:
  - justification
  - notes
- id: creator-code
  code: '0x77d1d1638d6770de23125f6298d2814a6ecebccc'
  is: empty
  says: the creator that sent the last registration seen has no code
  for:
  - notes
- id: wd-send
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 5b610432833384610e9756
  says: withdrawAsset pays the asset to the caller (the borrower) through the send routine at 0xe97
  for:
  - what
- id: eth-route
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 5b6001600160a01b03831673eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee1415610ecb57610ec6828261141256
  says: for ETH (0xeeee...eeee) the send routine jumps to the ETH sender at 0x1412
  for:
  - what
- id: eth-gas
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 826109609060405161144f90611d43565b600060405180830381858888f1
  says: the ETH sender's CALL takes 0x0960 (2,400) as its gas argument, so the receiver gets 2,400 gas plus the 2,300 stipend
  for:
  - action
  - what
- id: clone
  bytecode: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  has: 363d3d373d3d3d363d73c46507ce7b32e4243ae39644f4b2fe42e6d9c46f5af4
  says: the address is a minimal proxy fixed to 0xc46507ce, with no upgrade
  for:
  - evidence-2
  - upgradeable
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  is: 136666368
  says: this address holds 136.666368 USDC
  for:
  - what
  - whose
- id: locked-usdc
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  data: '0x1bc6dec8000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 0 USDC is locked for loans
  for:
  - what
- id: withdraw-usdc
  call: '0x929ff82144c65c17d2feb389efbff65d3a36f8ca'
  data: '0x38e4f064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000008255d00'
  from: '0x09ca3520fe3f26edaacd95284ec4ba506b7a905f'
  is: '0x'
  says: the borrower withdraws the whole USDC balance by a direct call with no signature
  for:
  - what
  - action
  - whose
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone with no upgrade; only SmartCredit's creators register a loan, on the borrower's signature, so the borrower can't vouch in that transaction; it withdraws unlocked funds itself: liveness"
  claims: "3335cd63c36702ac13b26e0b8a8546b8b1e82989c88c25461479951a2fbd4e0e"
related:
- contract-705f3d69-fixed-signer
---

## What happens

It holds 136.67 USDC, none of it locked for loans. Only a SmartCredit creator registers loans, each needing a signature that recovers to the stored borrower, who cannot send it to vouch. With real code at the borrower, new loans fail; it still withdraws unlocked funds itself.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f#code): loan registration accepts only the SmartCredit contract and requires the recovered signer to equal the borrower.
- [This loan contract](https://etherscan.io/address/0x929ff82144c65c17d2feb389efbff65d3a36f8ca) is a clone of that code; its borrower [0x09ca...905f](https://etherscan.io/address/0x09ca3520fe3f26edaacd95284ec4ba506b7a905f) has no code.

## Reviewer notes

### Mechanism

Unverified EIP-1167 clone of 0xc46507ce...c46f, the code of the card contract-705f3d69-fixed-signer. 0x6e764a3c requires caller == the constant SmartCredit contract 0x31ba...2c28, recovers an EIP-712 LoanRequest with OpenZeppelin ECDSA (all gas) and requires the borrower in slot 0, written only by the spent initializer 0x2391b6a6; the clone is not upgradeable. The SmartCredit batch that calls it needs CREATOR_ROLE. At the block the borrower is 0x09ca3520fe3f26edaacd95284ec4ba506b7a905f (no code, nonce 226), the balance 0 wei and 0 wei locked. A creator sends the borrower's signed loan, so the borrower cannot vouch in that transaction: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x929ff82144c65c17d2feb389efbff65d3a36f8ca: not verified
- Sourcify and Routescan for 0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f: not verified
- value at block 26,690,000: 0.00 ETH + 1 priced token = $137
- Not read: whether this borrower still takes loans.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-705f3d69-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): the borrower's address and account state corrected; the USDC it holds added.
