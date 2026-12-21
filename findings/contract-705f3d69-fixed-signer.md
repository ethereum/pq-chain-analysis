---
id: contract-705f3d69-fixed-signer
format: 2
title: SmartCredit loan contract registers no new loans once its borrower has real code
status: candidate
severity: INFORMATIONAL
justification: Only a SmartCredit creator sends the borrower's signed loan, so the borrower cannot vouch in its own
  transaction.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  code: bytecode
  code_url: https://etherscan.io/address/0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec#code
  proxy_of: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  copies: 31
  family: ce22908a6397ae1c3ad364d532c4bad9
  upgradeable: 'no'
value:
  usd: 125536
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Tell the borrower to take any loans before its account takes real code; it withdraws unlocked ETH by its own
  call.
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
  call: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  data: '0x6e764a3c000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91ca6c3d94cd39e37285c529b7514a225f88820f'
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
  call: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  data: '0x2391b6a6000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer that writes the borrower (0x2391b6a6) cannot run again
  for:
  - justification
- id: borrower
  call: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  fn: getBorrower()(address)
  is: '0x91ca6c3d94cd39e37285c529b7514a225f88820f'
  says: the stored borrower is 0x91ca6c3d94cd39e37285c529b7514a225f88820f
  for:
  - whose
- id: borrower-code
  code: '0x91ca6c3d94cd39e37285c529b7514a225f88820f'
  is: empty
  says: the borrower has no code at the block
  for:
  - notes
- id: borrower-nonce
  nonce: '0x91ca6c3d94cd39e37285c529b7514a225f88820f'
  is: 392
  says: the borrower has nonce 392
  for:
  - notes
- id: withdraw-other
  call: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  data: '0x38e4f064000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Loan Contract: Authorized only for borrower'
  says: withdrawAsset is refused to anyone but the borrower
  for:
  - whose
- id: withdraw-borrower
  call: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  data: '0x38e4f064000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x91ca6c3d94cd39e37285c529b7514a225f88820f'
  is: 0x
  says: the borrower withdraws unlocked ETH by a direct call with no signature
  for:
  - action
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  is: '69565849000000000000'
  says: this address holds 69.565849 ETH
  for:
  - what
- id: locked-eth
  call: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  data: '0x1bc6dec8000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: '0x000000000000000000000000000000000000000000000003127726b631b87000'
  says: 56.670807 ETH is locked for loans; the rest (12.895042 ETH, 0x7e695d56) is unlocked
  for:
  - what
- id: tx-reg
  tx: '0x677c7be0e3f9c2167e49550559b4456013bb2d269ee49897997dfd447bbca29b'
  to: '0x31ba589072278d82207212702de9a1c2b9d42c28'
  ok: true
  says: a creator's batch (0xcd2e2ddb) to the SmartCredit contract succeeded
  for:
  - evidence-2
- id: log-reg
  logs: '0x705f3d69eb1d375198f9bdb6b0bd1761ba851cec'
  topic: '0xaf0a96c5e2199c01ff2f213e7cce383bcf7c9e108a9096717e55d53a4816317e'
  from: 24564070
  to: 24564070
  min: 1
  says: this loan contract emitted its loan-registration event in that block
  for:
  - evidence-2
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
  is: 'false'
  says: the SmartCredit contract is not paused
  for:
  - notes
- id: creators
  call: '0x31ba589072278d82207212702de9a1c2b9d42c28'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x828634d95e775031b9ff576b159a8509d3053581a8c9c4d7d86899e0afcd882f'
  is: '2'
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
  - whose
- id: eth-route
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 5b6001600160a01b03831673eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee1415610ecb57610ec6828261141256
  says: for ETH (0xeeee...eeee) the send routine jumps to the ETH sender at 0x1412
  for:
  - what
- id: eth-gas
  bytecode: '0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f'
  has: 826109609060405161144f90611d43565b600060405180830381858888f1
  says: the ETH sender's CALL takes 0x0960 (2,400) as its gas argument, so the receiver gets 2,400 gas plus the
    2,300 stipend
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-705f3d69-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified SmartCredit loan clone (impl 0xc465...c46f; 31 copies, this the richest). Moved signed-shortcut-lost
    (LOW) -> fixed-signer, INFORMATIONAL PQ-17, candidate: loan registration (only via SmartCredit 0x31ba...2c28)
    needs an EIP-712 signature recovering to the borrower written once in slot 0 (0x91ca...820f, no code); no ERC-1271;
    not upgradeable. Impact funds-locked: withdrawAsset pays the borrower with a 2,400-gas call (0x0960), its only
    ETH exit, so a borrower whose code needs more gas could not withdraw 69.57 ETH (56.67 locked for loans). First
    refuter objected to the liveness impact, what-3 and action; the author redid; the same refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Loan registration (0x6e764a3c) accepts only the SmartCredit contract (caller-gate), whose batch only the two CREATOR_ROLE accounts send (main-creator, creators), and refuses the borrower (reg-other); it recovers a signature that must equal the stored borrower (cmp, rec), whom nothing replaces (init-once). The borrower signs and cannot send, so it cannot vouch: unfixed third-party. The borrower withdraws unlocked ETH by its own call (withdraw-borrower), which under the #3455 ruling is not a lock: impact liveness. Every check re-ran ok."
  claims: "c5596224e9c924ab31c27f4fd48652b8c3b831c5157583d2ac3fbcc2831ef901"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Loan registration (0x6e764a3c) accepts only the SmartCredit contract (caller-gate), whose batch only the two CREATOR_ROLE accounts send (main-creator, creators), and refuses the borrower (reg-other); it recovers a signature that must equal the stored borrower (cmp, rec), whom nothing replaces (init-once). The borrower signs and cannot send, so it cannot vouch: unfixed third-party. The borrower withdraws unlocked ETH by its own call (withdraw-borrower), which under the #3455 ruling is not a lock: impact liveness. Every check re-ran ok."
  claims: "2486b76c9dbf8f38975b6e03489c556bf28c3f880f708d2094a64eb45a93d7de"
related: []
---

## What happens

It holds 69.565849 ETH, 56.670807 of it locked for loans. Only a SmartCredit creator registers loans, each needing a signature that recovers to the stored borrower, who cannot send it to vouch. With real code at the borrower, new loans fail; it still withdraws unlocked ETH itself.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc46507ce7b32e4243ae39644f4b2fe42e6d9c46f#code): loan registration accepts only the SmartCredit contract and requires the recovered signer to equal the borrower.
- [A loan registered here](https://etherscan.io/tx/0x677c7be0e3f9c2167e49550559b4456013bb2d269ee49897997dfd447bbca29b) through the SmartCredit contract at block 24,564,070.

## Reviewer notes

### Mechanism

Unverified EIP-1167 clone of 0xc46507ce...c46f (no Sourcify match for either). One recovery site: 0x6e764a3c (body 0x79f) requires caller == constant SmartCredit contract 0x31ba...2c28, hashes an EIP-712 LoanRequest (loanId, rate, term, amount, fee, initial collateral, lender, collateral, underlying, insurer), recovers it with OpenZeppelin ECDSA (STATICCALL to 1 with all gas, zero result reverts) and requires it to equal the borrower in slot 0 (bits 16-175), else 'Loan Contract: Invalid signature'. It then writes the loan in mapping 2, requires enough unlocked collateral, adds the initial collateral to the locked map 1 and logs 0xaf0a96c5. The borrower is written only by initializer 0x2391b6a6, which is spent; the clone is not upgradeable. In the SmartCredit implementation 0x90de6b95...f7e4 the only call to 0x6e764a3c is in batch 0xcd2e2ddb, gated by not paused and CREATOR_ROLE. withdrawAsset 0x38e4f064 (borrower as caller, unlocked only) pays msg.sender via 0xe97; ETH goes to 0x1412, CALL{gas: 0x0960, value}. No other function recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: The old signed-shortcut reading: withdrawAsset is another act; the borrower cannot register a loan itself (0x6e764a3c from it reverts) and the SmartCredit batch needs CREATOR_ROLE, so the signature gates the creator's act and the recovered address is compared with the stored borrower, which no function replaces: fixed-signer, not signed-shortcut-lost.
- Amended EIP-8151: registration is sent only by a SmartCredit creator (caller-gate, main-creator, creators); the
  borrower signs and cannot send it (reg-other), so the creator would need the borrower's wallet to vouch in the
  creator's transaction: unfixed: third-party (skylenet's reading on #4132, 2026-12-21).
- Impact liveness: the borrower's ETH leaves by withdrawAsset, its own call given 2,400 gas (withdraw-borrower, eth-gas);
  under the owner's #3455 ruling a holder's own withdrawal runs its code first and is not a lock. Liquidation
  0x4d3c7fb8 can be called only by the SmartCredit contract.
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the implementation.
- Ruled out: A fixed gas amount: the recovery STATICCALL is given all remaining gas.
- Ruled out: A closed path: the SmartCredit contract is not paused, two accounts hold CREATOR_ROLE, and a loan was registered here at block 24,564,070.
- Ruled out: Copies: 31 loan contracts run this code, each with its own borrower.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3437: kept with unfixed: third-party (a creator sends the borrower's signature); impact funds-locked → liveness under #3455.
