---
id: contract-b01fa542-fixed-gas-recovery
format: 2
title: Owner-signed functions of this contract stop working for good under EIP-8151
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, too little under EIP-8151, and nothing can change the
  code.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  code: bytecode
  code_url: https://etherscan.io/address/0xb01fa542a9f60381df625454480b60f03442b2f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdb92f3247a9098d017b281fefeaae0866755129a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement that gives the signature check all available gas before EIP-8151 activates; this code
  cannot change.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  has: 6001610bb8f15060c051
  says: the code calls the recovery precompile with a constant 3,000 gas, drops the success flag and reads memory
    0xc0 as the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-049afdbf
  bytecode: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  has: 610920516001541461101f57600080fd
  says: the first signed function reverts unless the recovered address equals storage slot 1
  for:
  - evidence-2
  - what
- id: cmp-3c82ee00
  bytecode: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  has: 6107a051600154146114f257600080fd
  says: the second signed function reverts unless the recovered address equals storage slot 1
  for:
  - evidence-2
  - what
- id: cmp-80f32b4a
  bytecode: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  has: 610520516001541461186857600080fd
  says: the third signed function reverts unless the recovered address equals storage slot 1
  for:
  - evidence-2
  - what
- id: cmp-3f13ac62
  bytecode: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  has: 6001546103a05114611c2f57600080fd
  says: addToken reverts unless the recovered address equals storage slot 1
  for:
  - evidence-2
  - what
- id: owner-slot
  storage: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  slot: '0x1'
  is: '0x000000000000000000000000db92f3247a9098d017b281fefeaae0866755129a'
  says: storage slot 1 holds the owner address
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  fn: owner()(address)
  args: []
  is: '0xdb92f3247a9098d017b281fefeaae0866755129a'
  says: owner() returns the same address
  for:
  - evidence-2
- id: owner-code
  code: '0xdb92f3247a9098d017b281fefeaae0866755129a'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: no-proxy
  storage: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: no-transfer-owner
  selector: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
- id: no-set-owner
  selector: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  fn: setOwner(address)
  absent: true
  says: the code has no setOwner function
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb01fa542a9f60381df625454480b60f03442b2f4'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb01fa542a9f60381df625454480b60f03442b2f4'
  is: 0
  says: it holds no USDC, its coins(0)
  for:
  - what
- id: bal-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb01fa542a9f60381df625454480b60f03442b2f4'
  is: 0
  says: it holds no DAI, its coins(1)
  for:
  - what
- id: bal-cusdc
  call: '0x39aa39c021dfbae8fac545936693ac917d5e7563'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb01fa542a9f60381df625454480b60f03442b2f4'
  is: 0
  says: it holds no cUSDC, its coins(2)
  for:
  - what
- id: bal-cdai
  call: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb01fa542a9f60381df625454480b60f03442b2f4'
  is: 0
  says: it holds no cDAI, its coins(3)
  for:
  - what
- id: coins-3
  call: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  fn: coins(uint256)(address)
  args:
  - 3
  is: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  says: coins(3) is cDAI; coins(4) is zero, so it lists four tokens
  for:
  - what
- id: coins-4
  call: '0xb01fa542a9f60381df625454480b60f03442b2f4'
  fn: coins(uint256)(address)
  args:
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: coins(4) is unset
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-b01fa542, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified contract: its four owner-signed functions recover the signer through a call to 0x01
    with a constant 3,000 gas whose success is ignored, so under EIP-8151 the recovered value never matches the
    owner and every call reverts. No CALLER path, no ERC-1271, no proxy, no upgrade and no owner setter: PQ-14 CRITICAL,
    re-rated from MEDIUM. Holds no ETH or listed tokens; the owner is a live account with an EIP-7702 delegation.
    Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas confirms a 3,000-gas CALL to 0x01 with the success flag dropped; the four cmp checks gate every signed function on SLOAD(1)=owner; no proxy, upgrade or owner setter leaves no update path."
  claims: "156719a8df67748c424f86243b9096b3d459e72a612eb67689a53fa13485531e"
related: []
---

## What happens

Four functions of this contract act only on its owner's signature, which is recovered with a fixed 3,000 gas. Under EIP-8151 that recovery fails, no signer comes back, and the functions revert; the code cannot change. It holds no ETH and none of the four tokens it lists.

## Evidence

- The [deployed code](https://etherscan.io/address/0xb01fa542a9f60381df625454480b60f03442b2f4#code) calls the signature check with a constant 3,000 gas and ignores whether it succeeded.
- Each signed function compares the recovered address with the [owner](https://etherscan.io/address/0xdb92f3247a9098d017b281fefeaae0866755129a) in storage and reverts when they differ.

## Reviewer notes

### Mechanism

Unverified Vyper code. The internal routine at 0x00a9 (exposed as getSignerAddress(bytes32,bytes)) returns 0 unless v is 27 or 28, then calls 0x01 at 0x2cc with PUSH2 0x0bb8 (3,000 gas), POPs the success flag and reads memory 0xc0 as the signer. Selectors 0x049afdbf, 0x3c82ee00, 0x80f32b4a and addToken(address,uint256,bytes) jump to it and then require the result to equal SLOAD(1), the owner (0x1007, 0x14da, 0x1850, 0x1c17), else REVERT. Under EIP-8151 a successful recovery costs 3,200 (warm) or 6,100 (cold), so the 3,000-gas call fails, 0xc0 keeps a value written before (zero or a mapping-key scratch value, never the owner), and every signed call reverts. The code has no CALLER opcode, so the owner has no direct path, and its only SSTORE writes a keccak-derived mapping slot in addToken; slot 1 is set only at deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty, there is no DELEGATECALL, and upgradeTo, transferOwnership and setOwner selectors are absent.
- Ruled out: a direct owner path without a signature: the code never reads CALLER.
- Ruled out: the owner's own EIP-7702 delegation (0xef0100…): a delegation still recovers under EIP-8151 and does not matter here, since the fixed gas fails for any signer.
- Ruled out: the 3,000-gas call reaching a different target: the PUSH1 0x01 before the gas operand names the recovery precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
