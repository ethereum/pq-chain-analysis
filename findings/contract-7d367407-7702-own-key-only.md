---
id: contract-7d367407-7702-own-key-only
format: 2
title: Account's own-key-only logic locks its funds if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x7d367407348a3fd0a8b2b6f10ff116c70768efc5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7d367407348a3fd0a8b2b6f10ff116c70768efc5#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4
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
  code: '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: delegation
  target: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  says: the account's code is an EIP-7702 delegation to unverified account logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: '204646944429053'
  says: the account holds 0.000205 ETH
  for:
  - evidence-3
- id: sel-1271
  selector: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  fn: isValidSignature(bytes32,bytes)
  says: the logic has the ERC-1271 entry
  for:
  - what
- id: sel-registry
  selector: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  fn: RELAYER_REGISTRY()
  says: the logic names a relayer registry
  for:
  - evidence-2
- id: own
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 5b6001600160a01b031630149050
  says: a recovered address, masked to 20 bytes, is compared (EQ) with ADDRESS and the result returned
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 5b9130330361066857
  says: the code jumps to 0x0668 when CALLER differs from ADDRESS
  for:
  - what
- id: unauth
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 5b6282b42960e81b5f5260045ffd
  says: the code at 0x0668 reverts with Unauthorized() (0x82b42900)
  for:
  - what
- id: relayer
  bytecode: '0x6321804fdada4b6bd0f6413b1d3ea43d979e532e'
  has: 63babcc53960e01b8152336004820152
  says: calls to isAllowed(address) (0xbabcc539) are built with CALLER as the argument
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
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: '588624'
  says: the account holds USDT at the block
  for:
  - what
  - whose
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: '2082507'
  says: the account holds USDC at the block
  for:
  - what
  - whose
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d367407348a3fd0a8b2b6f10ff116c70768efc5'
  is: '599938280068616'
  says: the account holds WETH at the block
  for:
  - what
  - whose
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own, self and unauth show the logic accepts only a recovery equal to ADDRESS or CALLER==ADDRESS; relayer shows the registry only gates who submits; bal-* back the holdings"
  claims: "ba25dba48735de4b25ac24b7eaaa67b6c3dff7b1b6d213a02256888217b7970c"
related: []
---

## What happens

This account delegates to account logic that accepts only signatures recovering the account itself, or the account's own call; relayers only submit. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0x6321804fdada4b6bd0f6413b1d3ea43d979e532e#code) (unverified) compares the recovered signer with the address the code runs at.
- Relayed calls also ask a [relayer registry](https://etherscan.io/address/0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f) whether the sender may relay; it decides who submits, not who signs.
- The [account](https://etherscan.io/address/0x7d367407348a3fd0a8b2b6f10ff116c70768efc5) delegates to this logic, has nonce 2 and holds 0.000205 ETH and three priced tokens.

## Reviewer notes

### Mechanism

The address delegates by EIP-7702 to 0x6321804f (unverified, 6,260 bytes), an ERC-7821-style account with an EIP-712 domain, nonces(uint256) and RELAYER_REGISTRY() (immutable 0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f). The signature routine runs OpenZeppelin-style tryRecover (ecrecover at pc 0x154e) and returns recovered == ADDRESS (EQ at pc 0x092a); isValidSignature uses it. execute(bytes32,bytes) (0xe9ae5c53) in its plain batch mode (pc 0x08af) and 0x4ab13716 (pc 0x05c7) require CALLER == ADDRESS, else Unauthorized (0x82b42900). The relayed paths are execute's modes 0x01000000000078210001 with byte 1 (pc 0x0a38) and byte 2 (pc 0x0ee2): each first calls isAllowed(CALLER) on the registry (pc 0x0a3c-0x0a81, 0x0ee6-0x0f2a), checks deadline and nonce, reverts 0x8baa579f (pc 0x0cf9) unless the signature recovers ADDRESS, then calls through the self-call 0x4ab13716 (pc 0x0c2f, 0x101f); the relayer's refund (pc 0x0bae) comes after that check. 0x1e6a0c1d only returns the immutable 0xc9a3e962ca42544ef18742182317c1ac1fdbd640, the required target of mode 2's first call (0x766c4f37(ADDRESS), pc 0x1482-0x14ed). Storage holds only a reentrancy slot and the nonces; no stored key, owner or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x6321804fdada4b6bd0f6413b1d3ea43d979e532e)
- the delegate 0x6321804fdada4b6bd0f6413b1d3ea43d979e532e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x7d367407348a3fd0a8b2b6f10ff116c70768efc5: not verified
- Sourcify/Blockscout/Routescan for 0x6321804fdada4b6bd0f6413b1d3ea43d979e532e: not verified
- value at block 26,650,000: 0.00 ETH + 3 priced tokens = $4
- Read: the delegate's disassembly; selectors: nonces(uint256), isValidSignature, execute(bytes32,bytes), 0x1e6a0c1d, 0x4ab13716, eip712Domain(), RELAYER_REGISTRY(), supportsExecutionMode(bytes32).
- Ruled out: the relayer registry as a signer: it is asked only whether CALLER may relay (isAllowed(address)).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the relayed entries are execute(bytes32,bytes) modes, not 0x4ab13716 and 0x1e6a0c1d; balance checks now name its three priced tokens.

