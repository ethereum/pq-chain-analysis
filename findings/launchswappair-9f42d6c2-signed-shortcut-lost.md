---
id: launchswappair-9f42d6c2-signed-shortcut-lost
format: 2
title: LaunchSwap LP token holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  name: LaunchSwapPair
  code: verified
  code_url: https://etherscan.io/address/0x9f42d6c256815035e9d12db8d6b36e117f73e5a9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP token holders to set allowances with approve before moving their account to real code.
evidence_level: source
checks:
- id: inherits
  source: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  file: La.Exchange.sol
  line: 373
  has: contract LaunchSwapPair is IUniswapV2Pair, UniswapV2ERC20, Initializable {
  says: LaunchSwapPair inherits UniswapV2ERC20, which holds the permit code
  for:
  - what
- id: permit-fn
  selector: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - evidence-2
  - what
- id: getsigner-absent
  selector: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: getSigner(uint256,address,address,bytes,bytes)
  absent: true
  says: the runtime code has no getSigner selector
  for:
  - notes
- id: recover
  source: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  file: La.Exchange.sol
  line: 367
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  file: La.Exchange.sol
  line: 368
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNATURE");
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-allow
  source: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  file: La.Exchange.sol
  line: 369
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the owner named in the call
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  file: La.Exchange.sol
  lines:
  - 340
  - 342
  has: function approve(address spender, uint value) external returns (bool) { _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token0
  call: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: token0()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token0 is unset at the block
  for:
  - evidence-3
  - what
- id: token1
  call: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: token1()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token1 is unset at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - evidence-3
  - what
- id: reserves
  call: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 0
  - 0
  - 0
  says: the pair's reserves are zero at the block
  for:
  - notes
- id: init-open
  call: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  data: '0xfa163b590000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000003'
  is: 0x
  says: an arbitrary account can call the initializer at the block
  for:
  - evidence-3
  - what
- id: init-guard
  source: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  file: La.Exchange.sol
  lines:
  - 445
  - 446
  has: function __LaunchSwapPair_init(address _token0, address _token1, uint _vReserve0, uint _vReserve1) external
    initializer { //require(msg.sender == factory, "FORBIDDEN"); // sufficient check
  says: the initializer's factory-only caller check is commented out
  for:
  - evidence-3
  - what
- id: factory-addr
  call: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  fn: factory()(address)
  is: '0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962'
  says: factory() returns 0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962 at the block
  for:
  - notes
- id: factory-code
  code: '0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962'
  is: empty
  says: the factory address has no code at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  is: '0'
  says: the pair holds no ETH at the block
  for:
  - notes
- id: impl-slot
  storage: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: code
  code: '0x9f42d6c256815035e9d12db8d6b36e117f73e5a9'
  is: contract
  bytes: 19718
  says: the address holds 19,718 bytes of contract code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9f42d6c2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LaunchSwapPair at this address is dormant and uninitialized at the block: token0 and token1 are
    zero, totalSupply is zero, reserves are zero, and its initializer succeeds from an arbitrary caller (the caller
    check is commented out). Permit recovers the signer with ECDSA and requires it to equal the owner (source lines
    358-370), with no ERC-1271 selector in the runtime code; approve sets the caller''s own allowance by a direct
    call (lines 340-342). LP token owners whose accounts take real code lose permit; an EIP-7702 delegation keeps
    working. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced); the card states the dormancy.
    The fix is a notice: use approve directly once the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: permit recovers with ECDSA and requires the owner with no ERC-1271 path, approve acts directly, and the pair is uninitialized with token0/token1 zero and an open initializer."
  claims: "383ba7082a9e9e09ae53751b3254cd9887d4a9eadf9ffb8f326d9d678ff49f04"
related: []
---

## What happens

A dormant, uninitialized LaunchSwap pair has token0 and token1 zero, no LP tokens, and an initializer anyone can call. Permit sets an allowance by ECDSA signature; approve does the same by a direct call. LP token owners whose accounts take real code lose permit; EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x9f42d6c256815035e9d12db8d6b36e117f73e5a9#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9f42d6c256815035e9d12db8d6b36e117f73e5a9#code) sets the caller's own allowance without a signature.
- The [pair](https://etherscan.io/address/0x9f42d6c256815035e9d12db8d6b36e117f73e5a9#readContract) is uninitialized: token0 and token1 are zero, totalSupply is zero, and anyone can call its initializer.

## Reviewer notes

### Mechanism

LaunchSwapPair inherits UniswapV2ERC20, whose permit (La.Exchange.sol lines 358-370) builds the EIP-712 digest from the owner, spender, value, nonce and deadline, calls ecrecover (line 367), requires the recovered address to be non-zero and equal to the owner named in the call (line 368), and calls _approve(owner, spender, value) (line 369). There is no ERC-1271 branch: the runtime code has neither isValidSignature selector. approve (lines 340-343) calls _approve(msg.sender, spender, value) directly. Under EIP-8151 ecrecover returns nothing once the owner's account holds real code, so permit reverts INVALID_SIGNATURE while an EIP-7702 delegation still recovers. State at block 26,438,999: not a proxy (EIP-1967 implementation and admin slots empty); token0 and token1 are zero, totalSupply and reserves are zero, the pair holds no ETH, and factory() is 0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962, an account with no code. __LaunchSwapPair_init (lines 445-457) is external with the factory-only require commented out at line 446 and its initializer state unused; a call from an arbitrary address succeeds, so the pair is dormant and anyone can initialize it. The runtime code has no getSigner selector (it belongs to Proxy0517.sol in the same verified file).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: neither isValidSignature selector is in the runtime code, and permit calls ecrecover directly without asking the owner's account.
- Ruled out: another signed function in the running code: the only ecrecover in the verified source for this contract is permit; the getSigner function in Proxy0517.sol is not in the runtime selectors.
- Ruled out: an idle implementation used only through proxies: this address is not a proxy (the EIP-1967 implementation and admin slots are empty), its storage has no tokens or reserves, its factory is an account with no code, and the dossier lists no copies or dependents.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): the source calls the ecrecover builtin, which is given all the gas the call forwards, and the dossier holds no replay of a transaction at this address to show a failing one.
- Ruled out: a signature another party holds and the contract checks later: permit is checked in the same call that uses it, so the signer is the only party involved.
- Ruled out: the path closed for good: __LaunchSwapPair_init is external with its caller check commented out and a call from an arbitrary account succeeds, so anyone can initialize it; permit exists in the runtime code.
- Ruled out: value at stake: the pair holds no ETH and no LP tokens exist at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
