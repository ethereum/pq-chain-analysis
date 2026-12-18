---
id: contract-a38e4079-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31#code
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
  code: '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: delegation
  target: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: 880
  says: 'the account''s transaction nonce is 880: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31'
  is: '60998600992'
  says: the account holds 0.000000061 ETH
  for:
  - evidence-2
- id: sel-signed
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: 63b0a6952b14
  says: the dispatcher compares the call's selector with 0xb0a6952b, the signed batch
  for:
  - what
- id: digest
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: 5b5f46305f54878760405160200161008c
  says: the signed entry starts by pushing CHAINID, ADDRESS and storage slot 0 into the hashed message
  for:
  - what
- id: own
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: 306001600160a01b03166100b9828585610217565b6001600160a01b0316146100fe57
  says: ADDRESS is kept, the routine at 0x0217 runs, and its result is compared (EQ) with ADDRESS; the code goes on only when
    they match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
  has: '6662616420736967'
  says: otherwise the call reverts with the text 'bad sig'
  for:
  - evidence-1
- id: no-1271
  selector: '0x65a7d6d30e22d11374c85008a487bbed713413b6'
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
reviews: []
related: []
---

## What happens

This account delegates to a minimal batch executor that runs a batch only when the signature recovers the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds almost nothing.

## Evidence

- The [logic](https://etherscan.io/address/0x65a7d6d30e22d11374c85008a487bbed713413b6#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'bad sig' otherwise.
- The [account](https://etherscan.io/address/0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31) delegates to this logic, has nonce 880 and holds 0.000000061 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x65a7d6d3 (unverified, 1,538 bytes) with two entries: nonce() and the signed batch 0xb0a6952b. The batch hashes CHAINID, ADDRESS, the nonce in slot 0 and the calls (pc 0x0071-0x00a2), recovers the signer (routine 0x0217, ecrecover) and requires it to equal ADDRESS (EQ at pc 0x00c3), else 'bad sig'; it then bumps the nonce (its only SSTORE, pc 0x0106) and runs the calls. The code reads CALLER nowhere. No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x65a7d6d30e22d11374c85008a487bbed713413b6)
- the delegate 0x65a7d6d30e22d11374c85008a487bbed713413b6 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xa38e40797faa6ecbcfa4a64f14c7622d090e8a31: not verified
- Sourcify/Blockscout/Routescan for 0x65a7d6d30e22d11374c85008a487bbed713413b6: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Read: the full disassembly of the delegate's runtime code at block 26,650,000.
- Ruled out: an unsigned path for the account itself: CALLER appears only in the metadata bytes after the code.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
