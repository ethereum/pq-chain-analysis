---
id: contract-c9b366cf-7702-own-key-only
format: 2
title: Account's funds lock if it takes its batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc9b366cf6fd7203adab811ec8d275df3ea53341a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc9b366cf6fd7203adab811ec8d275df3ea53341a#code
  proxy_of:
  copies: 3
  family: '0x8cb52bc09d17d186477de573962cec1bcbfa54c7bc258a7fe653679aafe67c29'
  upgradeable:
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc9b366cf6fd7203adab811ec8d275df3ea53341a'
  is: delegation
  target: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xc9b366cf6fd7203adab811ec8d275df3ea53341a'
  is: 6
  says: 'the account''s transaction nonce is 6: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9b366cf6fd7203adab811ec8d275df3ea53341a'
  is: '538415777773000'
  says: the account holds 0.00054 ETH
  for:
  - evidence-3
- id: sel
  selector: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: own
  bytecode: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  has: 836001600160a01b0316816001600160a01b0316146101a157
  says: two values masked to 160 bits, the recovered signer and one kept on the stack, are compared for equality;
    only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addr
  bytecode: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  has: 5b305f6100ca
  says: ADDRESS is pushed at the start of the signed path
  for:
  - evidence-1
- id: rec
  bytecode: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: msg
  bytecode: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  has: 454950373730323a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text "EIP7702: invalid signature"'
  for:
  - evidence-2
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
- id: path
  bytecode: '0x9176de7b26bb894b3d90e8980c7fc1322ca934d4'
  has: '5b305f6100ca86866102fe565b90505f5f54826040516020016100e19291906105a6565b6040516020818303038152906040528051906020012090505f6101398287878080601f0160208091040260200160405190810160405280939291908181526020018383808284375f920191909152506103d092505050565b9050836001600160a01b0316816001600160a01b0316146101a157'
  says: the signed path pushes ADDRESS at 0xbf, recovers with 0x3d0 and compares the recovered signer with ADDRESS at 0x13c-0x154
  for:
  - action
  - evidence-1
  - justification
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed path pushes ADDRESS at 0xbf and compares the recovered signer with it at 0x13c-0x154, reverting otherwise; the ETH balance matches the block"
  claims: "05fdfa974de46b899d302dcd9325bc95ec0813e24fcd4cad4a359f65aa600438"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer runs a batch only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions: its funds lock.

## Evidence

- The [logic's code](https://etherscan.io/address/0x9176de7b26bb894b3d90e8980c7fc1322ca934d4#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x9176de7b26bb894b3d90e8980c7fc1322ca934d4#code) reverts with "EIP7702: invalid signature" when another key signs.
- The [account](https://etherscan.io/address/0xc9b366cf6fd7203adab811ec8d275df3ea53341a) delegates to this logic, has nonce 6 and holds 0.00054 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x9176de7b26bb894b3d90e8980c7fc1322ca934d4 (no verified source). execute(calls, signature) (0x6171d1c9) keeps ADDRESS on the stack as the expected signer (0xbf), hashes the nonce and the calls, recovers the signer with the ecrecover precompile, passing all remaining gas (0x48b), and reverts "EIP7702: invalid signature" unless the two are equal (0x13c-0x154); then it increments the nonce in slot 0. The immutable hotWallet() address is only returned by its getter. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x9176de7b26bb894b3d90e8980c7fc1322ca934d4)
- the delegate 0x9176de7b26bb894b3d90e8980c7fc1322ca934d4 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc9b366cf6fd7203adab811ec8d275df3ea53341a: not verified
- Sourcify/Blockscout/Routescan for 0x9176de7b26bb894b3d90e8980c7fc1322ca934d4: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $1
- Etherscan getsourcecode for the delegate: no verified source.
- Read: the contiguous path 0xbe-0x154: ADDRESS is pushed at 0xbf, the ecrecover helper 0x3d0 returns the signer (STATICCALL at 0x48b), and the masked comparison at 0x13c-0x154 compares it with ADDRESS.
- Copies: 3 accounts delegate to 0x9176de7b26bb894b3d90e8980c7fc1322ca934d4 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the stack path read: ADDRESS pushed at 0xbf is the value compared with the recovery at 0x13c-0x154; `copies` (3) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).
