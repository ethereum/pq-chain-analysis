---
id: contract-f6cf2711-7702-own-key-only
format: 2
title: Wallet account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; its EIP-7702 delegation keeps working, and the holder
  can act first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6cf271147adce6c841aecfbfe7530264759126e'
  code: bytecode
  code_url: https://etherscan.io/address/0xf6cf271147adce6c841aecfbfe7530264759126e#code
  copies: 34746
  family: '0x4e4b377ffe55814f299805946d444f3d8755d2a925e8fcd160cd594fba75bd2c'
value:
  usd: 7339948
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Tell holders to keep the EIP-7702 delegation, or enable a validator that does not use their key, before
  taking real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf6cf271147adce6c841aecfbfe7530264759126e'
  is: delegation
  target: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  says: the account's code is an EIP-7702 delegation to the unverified delegate
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xf6cf271147adce6c841aecfbfe7530264759126e'
  is: 6
  says: 'the account has sent six transactions: an EOA in use'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf6cf271147adce6c841aecfbfe7530264759126e'
  is: '962298765818937801451'
  says: the account holds 962.3 ETH
  for:
  - evidence-3
  - whose
- id: own
  bytecode: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  has: 5b50506001600160a01b03163014
  says: the recovered address is compared with ADDRESS, the account the code runs in (pc 0x11a2)
  for:
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - evidence-1
- id: vb
  bytecode: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  has: 7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff6001600160a01b03861601610a7a57
  says: validator address(1) takes the own-key branch; any other validator is called instead (pc 0x0a39)
  for:
  - action
  - evidence-1
  - what
- id: vres
  bytecode: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  has: fa925050508015610aea575060015b610af557505f610af9565b506001
  says: a validator's validate call is accepted when it does not revert
  for:
  - notes
- id: gate
  bytecode: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  has: 5f610f4585838686610a37565b905080610f7e576040517f8baa579f
  says: a batch reverts 0x8baa579f unless the signature check passes
  for:
  - what
- id: sess
  bytecode: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  has: 5f6105da6105c76060850160408601611a22565b836105d560e0870187611a3b565b610a37565b905080610613576040517f8baa57
  says: a session signature goes through the same check
  for:
  - notes
- id: exsel
  selector: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  fn: executeWithValidator((address,uint256,bytes)[],address,bytes)
  says: the delegate exposes executeWithValidator
  for:
  - notes
- id: no1271
  selector: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate answers no ERC-1271 request
  for:
  - evidence-2
  - what
- id: no4337
  selector: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the delegate has no ERC-4337 v0.6 validateUserOp
  for:
  - evidence-2
  - what
- id: no4337b
  selector: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the delegate has no ERC-4337 v0.7 validateUserOp
  for:
  - notes
- id: ms
  call: '0xf6cf271147adce6c841aecfbfe7530264759126e'
  fn: getMainStorage()(address)
  is: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  says: the account's storage contract is 0x33da...7947
  for:
  - evidence-3
- id: msclone
  bytecode: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  has: 363d3d373d3d3d363d73dd87edb819055a79b1b9573ffa96c72b059eacb25af43d82803e903d91602b57fd5bf3
  says: the storage contract is an EIP-1167 clone of 0xdd87...eacb2
  for:
  - notes
- id: msowner
  call: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  fn: getOwner()(address)
  is: '0xf6cf271147adce6c841aecfbfe7530264759126e'
  says: the storage contract's owner is the account
  for:
  - whose
- id: msnonce
  call: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  fn: getNonce()(uint256)
  is: '4'
  says: four signed batches have run through it
  for:
  - evidence-3
- id: vv
  bytecode: '0xdd87edb819055a79b1b9573ffa96c72b059eacb2'
  has: 5b6001600160a01b0381166001148015906101d157506001600160a01b0381165f9081526001602052604090205460ff16155b1561021757
  says: a validator must be address(1) or carry the flag the account set
  for:
  - evidence-1
  - what
- id: vvrev
  call: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  fn: validateValidator(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  reverts_with: '0x11d5c560'
  says: a validator the account did not enable is refused
  for:
  - evidence-1
  - what
- id: setstat
  selector: '0xdd87edb819055a79b1b9573ffa96c72b059eacb2'
  fn: setValidatorStatus(address,bool)
  says: the storage contract has setValidatorStatus
  for:
  - action
- id: setowner
  bytecode: '0xdd87edb819055a79b1b9573ffa96c72b059eacb2'
  has: 5b6001600160a01b0316336001600160a01b0316146102ca57
  says: setValidatorStatus reverts unless the caller is the owner, the account
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: msborn
  code: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  is: empty
  at: 23462161
  says: the storage contract did not exist before block 23,462,162
  for:
  - what
- id: vnone
  logs: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  topic: '0xbb6b4490fc9cad217d8a40bdd2173384b86ce8730334d4755538867fea3c0afa'
  from: 23462162
  to: 26438999
  count: 0
  says: the account never set a validator's status in its storage contract, from its creation to the block
  for:
  - what
- id: vnonce
  logs: '0x33da5f3c8b6b16ad8045604512802bc5840f7947'
  topic: '0x43363c9c190568ae590a153b4a3ed2a627491aebe76dd1d77ab2bf0f9c17824f'
  from: 23462162
  to: 26438999
  count: 4
  says: the storage contract logged four nonce updates, the four signed batches
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f6cf2711, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 6, 962.3 ETH) delegated by EIP-7702 to unverified ''wallet-core'' 1.0.0 logic
    0xb15b...934b. From bytecode: executeWithValidator runs a batch only if the signature recovers to ADDRESS (validator
    address(1)) or passes a validator the account enabled in its own storage contract 0x33da...7947 (EIP-1167 clone
    owned by the account); no ERC-1271 or user-operation entry; the session entry moves nothing. Re-rated LOW ->
    INFORMATIONAL PQ-20 migration notice, impact funds-locked; stays a candidate (bytecode evidence). Reader''s
    correction before the refuter: answered the author''s open question from logs: the storage contract (no code
    at block 23,462,161) emitted no validator-status event (topic 0xbb6b...0afa) from its creation to the block,
    while its nonce event shows exactly the four signed batches; added the logs and code checks, removed the question
    and said in What happens that it enabled no other validator. Action: keep the delegation, or enable a validator
    that does not use the key, before taking real code (setValidatorStatus from the account succeeds at the block).
    Refuter agreed with no objection.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code requires the recovered signer to be the account; other validators need its flag. All 26 checks re-ran ok on the node at block 26,438,999."
  claims: "1b525e8fd42ee6694052ff288edd5c5f90ce2408a7c5c6713d4cb8742455c1c8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (34,742 to 34,746) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "6f39dd4cab46cb8c52957846141cd739c6a11fb049822a7f04482b00eecad303"
related: []
---

## What happens

This account runs unverified wallet logic through an EIP-7702 delegation, which keeps working. Signed batches run only if the signature recovers to the account itself or passes a validator it enabled. As real code its key stops counting and it cannot send; it enabled no other validator: funds lock.

## Evidence

- The [delegate code](https://etherscan.io/address/0xb15bed8fc30d3e82672bf7cd75417b414983934b#code) requires the recovered signer to be the account; other validators need its flag.
- The [delegate code](https://etherscan.io/address/0xb15bed8fc30d3e82672bf7cd75417b414983934b#code) answers no ERC-1271 request and has no user-operation entry.
- The [account](https://etherscan.io/address/0xf6cf271147adce6c841aecfbfe7530264759126e) delegates to it and holds 962.3 ETH; its storage contract records four signed batches.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 6) whose code is the EIP-7702 indicator to unverified code at 0xb15b...934b (7,713 bytes; eip712Domain names it wallet-core 1.0.0). executeWithValidator(calls, validator, signature) first calls readAndUpdateNonce(validator) on the account's storage contract 0x33da...7947, an EIP-1167 clone of 0xdd87...eacb2 owned by the account (getOwner). That contract accepts validator address(1) or a validator whose flag the account set with setValidatorStatus (caller must be the owner); others revert 0x11d5c560. The delegate then builds an EIP-712 hash and checks it (pc 0x0a37): for validator 1 it runs OpenZeppelin-style tryRecover through the precompile with all gas and requires the result to equal ADDRESS (pc 0x11ae); otherwise it staticcalls validator.validate(hash, signature) and accepts if the call does not revert. A failed check reverts 0x8baa579f before the calls run (pc 0x0f45-0x0f7d). validateSession (0x270b4e66) requires the caller to be the session's executor and checks the session signature through the same function. The code has no isValidSignature and no validateUserOp. Under EIP-8151 the delegated account still recovers. If the account held this logic as real code, its own signature would recover nothing and EIP-3607 would stop it sending; only a validator enabled before that would still authorise batches.

### Checks

- Header facts: this address alone, at block 26,438,999; 34,746 accounts delegate to this code.
- Ruled out: fixed-gas-recovery: the recovery call forwards all remaining gas (GAS right before STATICCALL to address 1) (ec).
- Ruled out: an ERC-1271 or user-operation route for another signer: neither selector is in the code (no1271, no4337); the validator route asks only validators the account enabled, and an arbitrary one reverts (vvrev).
- Ruled out: breaks-by-itself: the family has no replays and no fixed gas on the recovery; nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: unused-implementation: this address is a live account (nonce 6, 962.3 ETH, four signed batches through its storage contract), not the delegate code; the other 34,741 accounts running this code are their own rows.
- Ruled out: a passkey or stored owner key: the code compares the recovered address only with ADDRESS; the account keeps no owner list, only validator flags in its storage contract.
- Ruled out: a validator the account enabled: its storage contract has no setValidatorStatus event from its creation (block 23,462,162) to the block, so only the own-key branch (validator address(1)) is open; answered by the reader from the logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 34,742 -> 34,746, every account on the delegate at block 26,438,999 (#3670).
