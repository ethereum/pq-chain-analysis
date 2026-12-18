---
id: contract-5e16c0ae-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5#code
  proxy_of:
  copies: 208
  family: '0x645477914c21fccfe995e11ff8a5078e7ddb776875397c54326f874146a115ff'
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
  code: '0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5'
  is: delegation
  target: '0x3cca057a2104eb0251d4272eaae169152033b67e'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5'
  is: 170
  says: 'the account''s transaction nonce is 170: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5'
  is: '22535208213000'
  says: the account holds 0.000023 ETH
  for:
  - evidence-3
- id: sel
  selector: '0x3cca057a2104eb0251d4272eaae169152033b67e'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: own
  bytecode: '0x3cca057a2104eb0251d4272eaae169152033b67e'
  has: 826001600160a01b0316816001600160a01b03161461016757
  says: two values masked to 160 bits, the recovered signer and one kept on the stack, are compared for equality;
    only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addr
  bytecode: '0x3cca057a2104eb0251d4272eaae169152033b67e'
  has: 3092916100db9146
  says: ADDRESS is pushed at the start of the signed path
  for:
  - evidence-1
- id: rec
  bytecode: '0x3cca057a2104eb0251d4272eaae169152033b67e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: msg
  bytecode: '0x3cca057a2104eb0251d4272eaae169152033b67e'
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer runs a batch only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x3cca057a2104eb0251d4272eaae169152033b67e#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x3cca057a2104eb0251d4272eaae169152033b67e#code) reverts with "EIP7702: invalid signature" when another key signs.
- The [account](https://etherscan.io/address/0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5) delegates to this logic, has nonce 170 and holds 0.000023 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x3cca057a2104eb0251d4272eaae169152033b67e (no verified source). execute(calls, signature) (0x6171d1c9) pushes ADDRESS (0xc5), hashes it with CHAINID and the batch, recovers the signer with the ecrecover precompile, passing all remaining gas (helper 0x2d3), and reverts "EIP7702: invalid signature" unless the signer equals the address kept on the stack (0x102-0x119). The immutable hotWallet() address 0x8a75db261ffeee40ac53195e43a9db4cec9617e6 is only returned by its getter. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 208 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3cca057a2104eb0251d4272eaae169152033b67e)
- the delegate 0x3cca057a2104eb0251d4272eaae169152033b67e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x5e16c0aed27bbf336f85460cbe4f4f9293442cf5: not verified
- Sourcify/Blockscout/Routescan for 0x3cca057a2104eb0251d4272eaae169152033b67e: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: ADDRESS pushed at 0xc5, the recovery helper (0x2d3) and the equality check (0x102-0x119).
- Copies: 208 accounts delegate to 0x3cca057a2104eb0251d4272eaae169152033b67e at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The equality check compares the recovered signer with a value kept on the stack; that it is the ADDRESS pushed at 0xc5 was read from the disassembly, and no check here shows the stack path.
