---
id: contract-0640bd4c-7702-own-key-only
format: 2
title: This account's signed swap batches stop if it takes its logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes its logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0640bd4cbb1fa63522b67288a9ea381e8ce2a33d'
  code: bytecode
  code_url: https://etherscan.io/address/0x0640bd4cbb1fa63522b67288a9ea381e8ce2a33d#code
  copies: 15
  family: '0x74bad5c8cfdf41ac197291a26e5e2edbafe4e72c1d18c9bf8b069a1dac1487ad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or switch to logic that checks another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0640bd4cbb1fa63522b67288a9ea381e8ce2a33d'
  is: delegation
  target: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  says: the account's code is an EIP-7702 delegation to the swap logic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x0640bd4cbb1fa63522b67288a9ea381e8ce2a33d'
  is: 5
  says: the account's key has used nonce 5
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0640bd4cbb1fa63522b67288a9ea381e8ce2a33d'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: cmp
  bytecode: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461112157
  says: the recovered signer is compared with ADDRESS, the account the code runs in
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  has: 5b5f6001888888886040515f8152602001604052604051612d63949392919061489c565b6020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ECDSA precompile at address 1 with all gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  has: 496e76616c69645369676e6572
  says: the logic carries the revert reason InvalidSigner
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - evidence-1
- id: exec
  bytecode: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  has: 63f58b8f78
  says: the logic dispatches the signed batch function with selector 0xf58b8f78
  for:
  - what
- id: v2swap
  selector: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  fn: swap(uint256,uint256,address,bytes)
  says: the logic calls Uniswap V2-style pair swaps
  for:
  - what
- id: v3swap
  selector: '0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e'
  fn: swap(address,bool,int256,uint160,bytes)
  says: the logic calls Uniswap V3-style pool swaps
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0640bd4c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA (nonce 5) delegated by EIP-7702 to unverified swap-batch code at 0x4be6e297 whose batch
    function runs only when the signature recovers to the account itself; its swap callbacks answer only the pool
    stored during a signed batch, and there is no ERC-1271 path. Re-rated LOW to INFORMATIONAL (PQ-20, liveness:
    no ETH or priced token held): the delegation keeps working under EIP-8151, and only an account that took this
    logic as real code would lose its signed batches. Bytecode evidence, so the card stays a candidate. Author and
    refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xf58b8f78 reaches the one recovery check (0x0eec), which compares the result with ADDRESS; the logic has no 1271 selector or DELEGATECALL, and the account is a 7702 delegation"
  claims: "e9b861565964916536d6ae2e7e0d8a522c08c49b49fc07ac85c21bb7e2d12809"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 15, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "eb4d55a7071bb10e2acb6249c367e7bdec8ad19a97a5d80fa1e37df4c314d15b"
related: []
---

## What happens

This account delegates through EIP-7702 to unverified logic that runs signed batches of token swaps. A batch runs only when its signature recovers to the account's own address. If the account takes this logic as real code, that signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The logic](https://etherscan.io/address/0x4be6e297d42d52f3e3c7cc0c1be6316bfea9808e#code) compares the recovered signer with its own address, reverts with InvalidSigner otherwise, and has no ERC-1271 path.
- [The account](https://etherscan.io/address/0x0640bd4cbb1fa63522b67288a9ea381e8ce2a33d) delegates to that logic, has a nonce of 5 and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x4be6e297…808e (unverified, 18,709 bytes). Function 0xf58b8f78 calls an internal check (0x0eec) that requires a hash of the call list (InvalidCallsHash), a deadline (DeadlineExpired), builds an EIP-191 personal-message hash, recovers it through the ECDSA precompile with all gas forwarded (0x2d40-0x2d74), and requires the result to equal ADDRESS (0x10b4, revert InvalidSigner). It then records the batch in storage and runs up to three kinds of actions: Uniswap V2-style swaps, V3-style swaps with pool callbacks gated on the caller, and a third kind with a fee in basis points. No CALLER gate stands in front of 0xf58b8f78, so anyone can submit a batch the account signed; the recovered signer is the only authorisation. Under EIP-8151 the recovery still returns the address while it holds a delegation; once the address holds real code, recovery fails and every batch reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 accounts delegate to this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the logic's runtime code.
- Ruled out: a second signer: the logic has one recovery call site (0x2d04, reached only from 0x2ab2 and 0x262e, called once at 0x10ad), compared with ADDRESS only.
- Ruled out: a gas fixed in code: the recovery forwards GAS, so no fixed-gas issue.
- Ruled out: the logic's own address 0x4be6…: there the signer would have to be the logic contract itself, which has no key; it is used through delegations like this account.
- Ruled out: about 15 other accounts reportedly delegate to the same logic; not listed or checked here, each is its own account.

### Questions

- Does this account hold unpriced tokens (ERC-20, ERC-721 or ERC-1155) at block 26,438,999? ETH and priced tokens are zero; if it holds others, impact may be funds-locked.
- Who holds this account's key and runs the swap logic (a trader, or a service that relays its batches)? The code is unverified and names no team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 16 -> 15, every account on the delegate at block 26,438,999 (#3670).
