---
id: staticatokenlm-2972e60e-signed-shortcut-lost
format: 2
title: Permit and relayed deposits stop when a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed approve, deposit and withdraw; the direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  name: StaticATokenLM
  project: dtrinity
  code: verified
  code_url: https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code
  copies: 7
  family: d7ed0d9340261405dce1cc7d7639e1af
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn holders that permit and relayed deposits stop once their account takes real code; direct approve, deposit
  and withdraw still work.
evidence_level: source
checks:
- id: code
  code: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  is: contract
  bytes: 16193
  says: 16,193 bytes of code at the address
  for:
  - notes
- id: name-src
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/vaults/atoken_wrapper/StaticATokenLM.sol
  line: 34
  has: contract StaticATokenLM is ERC20, IStaticATokenLM, IERC4626 {
  says: the verified source names the contract StaticATokenLM
  for:
  - name
  - what
- id: asset
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: asset()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: it wraps WETH
  for:
  - what
  - whose
- id: atoken
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: aToken()(address)
  is: '0xab035f35f3e9891f5756f54bc26dd4a51cd02989'
  says: the aToken it wraps
  for:
  - what
  - whose
- id: atoken-name
  call: '0xab035f35f3e9891f5756f54bc26dd4a51cd02989'
  fn: name()(string)
  is: dLEND Wrapped Ether
  says: the aToken it wraps is the dLEND WETH aToken
  for:
  - what
- id: atoken-underlying
  call: '0xab035f35f3e9891f5756f54bc26dd4a51cd02989'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: that aToken is backed by WETH
  for:
  - what
- id: supply
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: totalSupply()(uint256)
  is: 0
  says: no wrapper tokens are outstanding
  for:
  - evidence-3
  - what
  - whose
- id: assets
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: totalAssets()(uint256)
  is: 0
  says: the wrapper holds no aTokens
  for:
  - evidence-3
  - what
- id: max-deposit
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 872733739832346562
  says: 'the deposit path is open: the wrapper still accepts WETH'
  for:
  - action
  - justification
  - what
- id: permit-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the dispatcher
  for:
  - evidence-1
  - what
- id: md-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))
  says: metaDeposit is in the dispatcher
  for:
  - evidence-1
  - what
- id: mw-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))
  says: metaWithdraw is in the dispatcher
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: approve(address,uint256)
  says: approve is in the dispatcher
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: deposit(uint256,address)
  says: deposit is in the dispatcher
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: withdraw-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: withdraw(uint256,address,address)
  says: withdraw is in the dispatcher
  for:
  - action
  - evidence-1
  - justification
  - what
- id: redeem-sel
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: redeem(uint256,address,address)
  says: redeem is in the dispatcher
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-recover
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/vaults/atoken_wrapper/ERC20.sol
  line: 113
  has: address signer = ECDSA.recover(
  says: permit recovers the signer with the ECDSA library
  for:
  - notes
- id: permit-src
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/vaults/atoken_wrapper/ERC20.sol
  line: 126
  has: require(signer == owner, "INVALID_SIGNER");
  says: permit requires the recovered signer to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: md-src
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/vaults/atoken_wrapper/StaticATokenLM.sol
  line: 117
  has: require(depositor == ECDSA.recover(digest, sigParams.v, sigParams.r, sigParams.s), StaticATokenErrors.INVALID_SIGNATURE);
  says: metaDeposit requires the recovered address to be the depositor
  for:
  - action
  - justification
  - what
- id: mw-src
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/vaults/atoken_wrapper/StaticATokenLM.sol
  line: 162
  has: require(owner == ECDSA.recover(digest, sigParams.v, sigParams.r, sigParams.s), StaticATokenErrors.INVALID_SIGNATURE);
  says: metaWithdraw requires the recovered address to be the owner
  for:
  - action
  - justification
  - what
- id: zero-src
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/vaults/atoken_wrapper/ECDSA.sol
  lines:
  - 137
  - 139
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: the library calls ecrecover and treats an empty answer as an invalid signature
  for:
  - action
  - justification
  - what
- id: permit-ok
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 2000000000
  - 28
  - '0x0aa36c923421c9910cc5f74ad24804230089b043c3a929c2d4a51b6c74b2f5a6'
  - '0x1338f7b0a372db9b2bbba51c57d717be48730e19a69242286e4d24ae4d6460c9'
  is: 0x
  says: a permit signed by the holder is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-bad
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xff05072644b15e4e5f2d63601dff2c275555ddac'
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 2000000000
  - 28
  - '0x0aa36c923421c9910cc5f74ad24804230089b043c3a929c2d4a51b6c74b2f5a6'
  - '0x1338f7b0a372db9b2bbba51c57d717be48730e19a69242286e4d24ae4d6460c9'
  reverts_with: INVALID_SIGNER
  says: the same signature naming another owner reverts INVALID_SIGNER
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mw-ok
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))()
  args:
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - 0
  - 0
  - false
  - 2000000000
  - - 28
    - '0x97448e27c9431901b0f04b5371c20795eb382004afab5b22276a5846b0661b42'
    - '0x461fa7789d65360ba692e4681e91e04b1e25f1a34262e196af01ec2e75e9206a'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013800000000000000000000000000000000000000000000000000000000000000'
  says: the owner's own signature passes the check and fails later on the zero amount
  for:
  - what
- id: mw-bad
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))()
  args:
  - '0xff05072644b15e4e5f2d63601dff2c275555ddac'
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - 0
  - 0
  - false
  - 2000000000
  - - 28
    - '0x97448e27c9431901b0f04b5371c20795eb382004afab5b22276a5846b0661b42'
    - '0x461fa7789d65360ba692e4681e91e04b1e25f1a34262e196af01ec2e75e9206a'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000'
  says: another account named as owner reverts INVALID_SIGNATURE (3)
  for:
  - action
  - justification
  - what
- id: md-ok
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))()
  args:
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - 0
  - 0
  - false
  - 2000000000
  - - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - 0
    - 0
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - 27
    - '0xb4bff7b12e747dd271a17ef0288272e1ecefe9a64c1d4cf34a7840b958850e21'
    - '0x0a762fb9565c58e862cdb1f97373d687c83d136144a35d5f26ee25831ca96da6'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013800000000000000000000000000000000000000000000000000000000000000'
  says: the depositor's own signature passes the check and fails later on the zero amount
  for:
  - what
- id: md-bad
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))()
  args:
  - '0xff05072644b15e4e5f2d63601dff2c275555ddac'
  - '0x6629d4d3bec68c071a671c1e4bd4d3226391da62'
  - 0
  - 0
  - false
  - 2000000000
  - - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - 0
    - 0
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - 27
    - '0x650e9e74c494cc51db5ae8fe376c518492b3e06329e91b8cef225183e3ea0982'
    - '0x07650dd6f6e619c51d35926dba225eb0b2aa60cfde3b892bb056c43a863af8f7'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000'
  says: another account named as depositor reverts INVALID_SIGNATURE (3)
  for:
  - action
  - justification
  - what
- id: approve-ok
  call: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a plain approve call from any account returns true, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry point
  for:
  - what
- id: no-1271-legacy
  selector: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 entry point is absent too
  for:
  - what
- id: ecdsa
  bytecode: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the secp256k1 half-order constant of the ECDSA library
  for:
  - what
- id: ecdsa-err
  bytecode: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  has: f645eedf
  says: the ECDSAInvalidSignature error of that library
  for:
  - what
- id: no-proxy
  storage: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: creation
  tx: '0xd27357dd1e4c6d48e8695fc6a6b7a5a6dfc70eb68cfd86a83333b05915a9b819'
  to: '0xcb8f92b9e8b368bfe690a5c6f39a0d6920e1d877'
  ok: true
  says: created by dTRINITY's StaticATokenFactory
  for:
  - project
- id: team-src
  source: '0x2972e60e3a9036c8068d48d052a5a81dcad2af2b'
  file: contracts/dlend/core/interfaces/IPool.sol
  line: 15
  has: 'dTRINITY Protocol: https://github.com/dtrinity'
  says: a source file of this compilation names the dTRINITY protocol
  for:
  - name
  - project
- id: team
  ref: https://github.com/dtrinity/ethereum-solidity-contracts/blob/1a81befd612c001eddfb6b602c11603d2e009eba/contracts/vaults/atoken_wrapper/StaticATokenLM.sol
  says: the team's own repository holds this wrapper's source
  for:
  - project
- id: factory-ref
  ref: https://github.com/dtrinity/ethereum-solidity-contracts/blob/1a81befd612c001eddfb6b602c11603d2e009eba/deployments/ethereum_mainnet/dLend_StaticATokenFactory.json
  says: the team's deployment names the factory that created it
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2972e60e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StaticATokenLM (dTRINITY''s static aToken wrapper), verified through Blockscout''s bytecode DB (Sourcify
    has no match), created by the StaticATokenFactory in tx 0xd27357dd…, not a proxy (EIP-1967 slot empty). permit,
    metaDeposit and metaWithdraw recover the holder''s ECDSA signature and never ask the account (neither ERC-1271
    selector is present), while direct approve, deposit, withdraw and redeem stay open. PQ-19, INFORMATIONAL, liveness:
    the signed ways are lost, the direct ones stay. The wrapper has no outstanding supply, but it is not retired:
    the pool''s WETH reserve is active, maxDeposit is non-zero and a permit passes at the block, so the row is kept
    rather than removed. The family''s deposits sit in the later dUSD wrapper 0x576Dd487…, which needs its own row.
    The refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit, metaDeposit and metaWithdraw recover with ecrecover and compare to the holder (a permit passes, another owner reverts), no ERC-1271 selector is present, and direct approve, deposit, withdraw and redeem work at the block."
  claims: "cb152929b091e9deca4157f4c4bee16fc29d9c9e84aa2a4ce9bfd4601c901e3d"
related: []
---

## What happens

It wraps a dLEND WETH aToken: a holder can approve, deposit, withdraw and redeem directly or by ECDSA signature. A holder whose account takes real code loses those signed paths under EIP-8151; direct calls work, and an EIP-7702 delegation still recovers. No wrapper tokens are outstanding.

## Evidence

- The [contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code) has permit, metaDeposit and metaWithdraw beside direct approve, deposit, withdraw and redeem.
- A permit signed by the holder passes at the block; naming another account reverts INVALID_SIGNER. [Contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)
- Total supply and total assets are zero at the block: no wrapper tokens exist. [Contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)

## Reviewer notes

### Mechanism

The verified source is dTRINITY's StaticATokenLM over the dLEND WETH aToken: POOL and REWARDS_CONTROLLER are immutable, the aToken is set only in the constructor, and the address is not a proxy, so no key can change what it checks. Three entry points take an ECDSA signature. permit (ERC20.sol lines 107-126) hashes an EIP-712 permit digest and calls ECDSA.recover, then requires signer == owner, else INVALID_SIGNER. metaDeposit (line 117) and metaWithdraw (line 162) hash the METADEPOSIT_TYPEHASH and METAWITHDRAWAL_TYPEHASH digests, call ECDSA.recover and require the recovered address to be the depositor or owner, else StaticATokenErrors.INVALID_SIGNATURE ("3"). ECDSA.sol lines 137-139 call the ecrecover precompile with all gas and turn an empty answer into RecoverError.InvalidSignature, which recover reverts as ECDSAInvalidSignature: that is what EIP-8151 makes ecrecover return for an account with real code. No ERC-1271 entry point exists. approve, deposit, mint, withdraw and redeem take no signature and the pool's WETH reserve is active, so those calls work. At block 26,438,999 totalSupply and totalAssets are both zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: ERC-1271: isValidSignature is absent from the dispatcher, both the final and the legacy selector, so a holder whose account has code is never asked for one; the recovery is the only check.
- Ruled out: Not a proxy or an implementation: the EIP-1967 implementation slot is empty and the address was created by dTRINITY's factory for WETH in tx 0xd27357dd, so it runs on its own.
- Ruled out: A direct path exists for each act: approve returns true from a plain call, maxDeposit is non-zero and deposit, withdraw and redeem take no signature, so nothing is locked and the signed paths are only a gasless shortcut.
- Ruled out: Six other addresses run this code (the study's family of 7); their state belongs to their own rows and this card reads only this address's state at the block.
- Ruled out: No replay of this family is in the study's record (scan.families has no replays), so the EIP-8151 effect is read from the code, not executed.
- Ruled out: The code is verified on Blockscout through its bytecode database (Sourcify has no match); the source checks read that verified source and the call checks read the same code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
