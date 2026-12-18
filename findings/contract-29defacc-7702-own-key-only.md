---
id: contract-29defacc-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x29defacc7372fe250ced1a8b0976de1a021f0c1f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x29defacc7372fe250ced1a8b0976de1a021f0c1f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x29defacc7372fe250ced1a8b0976de1a021f0c1f'
  is: delegation
  target: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x29defacc7372fe250ced1a8b0976de1a021f0c1f'
  is: 326
  says: 'the account''s transaction nonce is 326: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29defacc7372fe250ced1a8b0976de1a021f0c1f'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-signed
  bytecode: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  has: 63b0b4964114
  says: the dispatcher compares the call's selector with 0xb0b49641, the signed batch
  for:
  - what
- id: sel-self
  bytecode: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  has: 63353e6aec14
  says: the dispatcher compares the call's selector with 0x353e6aec, the unsigned batch
  for:
  - evidence-2
- id: own
  bytecode: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  has: 5b90506001600160a01b03811630146103f45760405162461bcd
  says: a returned address, masked to 20 bytes, is compared (EQ) with ADDRESS; otherwise the code builds a revert with an
    error string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  has: 70496e76616c6964207369676e6174757265
  says: the code pushes the text 'Invalid signature'
  for:
  - evidence-1
- id: self
  bytecode: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  has: 5b33301461022a5760405162461bcd
  says: CALLER is compared (EQ) with ADDRESS; otherwise the code builds a revert with an error string
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x2b9b9bb92de60a604819711cfd13893d44909824'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "5848fb75522ebbebc8c159aca04be2e0fed49d9a662e063a69f7a4ae59ed770f"
related: []
---

## What happens

This account delegates to batch logic that runs a sponsored batch only when the signature recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds no ETH.

## Evidence

- The [logic](https://etherscan.io/address/0x2b9b9bb92de60a604819711cfd13893d44909824#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'Invalid signature' otherwise.
- Its unsigned batch runs only when the [account](https://etherscan.io/address/0x29defacc7372fe250ced1a8b0976de1a021f0c1f) calls itself.
- The [account](https://etherscan.io/address/0x29defacc7372fe250ced1a8b0976de1a021f0c1f) delegates to this logic, has nonce 326 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x2b9b9bb9 (unverified, 2,959 bytes), a BatchCallAndSponsor variant with selectors 0x353e6aec (unsigned batch), 0x66d003ac, nonce() and 0xb0b49641 (signed batch). The signed batch hashes the nonce (slot 0) and the calls with the eth-signed prefix, recovers the signer (ecrecover at pc 0x075c) and requires it to equal ADDRESS (EQ at pc 0x03b4), else 'Invalid signature'. The unsigned batch requires CALLER == ADDRESS (EQ at pc 0x01ea), else 'Invalid authority'. Its receive forwards incoming ETH to an immutable recipient 0x7fdb57227b3fe50a9989d15d3653cd13236ad1ef. No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2b9b9bb92de60a604819711cfd13893d44909824)
- the delegate 0x2b9b9bb92de60a604819711cfd13893d44909824 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x29defacc7372fe250ced1a8b0976de1a021f0c1f: not verified
- Sourcify/Blockscout/Routescan for 0x2b9b9bb92de60a604819711cfd13893d44909824: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly and text constants of the delegate's runtime code at block 26,650,000.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. The receive sends ETH to the fixed address 0x7fdb57227b3fe50a9989d15d3653cd13236ad1ef (pc 0x134) for any caller; it needs no key and grants none. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
