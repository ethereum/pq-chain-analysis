---
id: contract-2eec7466-signed-shortcut-lost
format: 2
title: DaoSwap FEI-TRIBE LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2eec74663eea3f397a5272d80677686857eae323'
  project: daoswap
  code: bytecode
  code_url: https://etherscan.io/address/0x2eec74663eea3f397a5272d80677686857eae323#code
  copies: 6
  family: 8a63d4d7d346671f3c7779f31e19b854
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: name()(string)
  is: DaoSwap LP Token
  says: the token names itself DaoSwap LP Token
  for:
  - project
  - what
- id: token0
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: token0()(address)
  is: '0x956F47F50A910163D8BF957Cf5846D573E7f87CA'
  says: token0 is FEI
  for:
  - what
- id: token1
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: token1()(address)
  is: '0xc7283b66Eb1EB5FB86327f08e1B5816b0720212B'
  says: token1 is TRIBE
  for:
  - what
- id: permit-sel
  selector: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
- id: invalid-sig
  bytecode: '0x2eec74663eea3f397a5272d80677686857eae323'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries permit''s revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x2eec74663eea3f397a5272d80677686857eae323'
  has: 90910190855afa158015611661
  says: the recovery staticcall forwards all remaining gas (GAS STATICCALL)
  for:
  - notes
- id: permit-ok
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b4ef53203e7f33fdc9d83a76ed1730f9e4927e9e7072d8b177f288d50aed68e7555fea3fc018b3c4b67b5f95e8424648421d4c795f9b5955fdbd4c46e4744744b'
  is: ''
  says: a permit that a test key signed for its own address succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the named owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a signer with code through ERC-1271
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - justification
  - what
- id: supply
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: totalSupply()(uint256)
  is: 1000
  says: only 1,000 LP units exist
  for:
  - what
- id: locked-min
  call: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all of them are the locked minimum at the zero address
  for:
  - what
- id: mint
  selector: '0x2eec74663eea3f397a5272d80677686857eae323'
  fn: mint(address)
  says: the pair has mint, through which providers deposit reserves and receive LP tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2eec7466, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The DaoSwap FEI-TRIBE LP
    pair''s permit reverts UniswapV2: INVALID_SIGNATURE unless the recovered address is the owner, with no ERC-1271
    path; approve works directly. Its only LP supply is the 1,000-unit locked minimum and reserves are dust, so
    its value is $0 and whose stays empty. Project daoswap rests on name() ''DaoSwap LP Token''. The refuter agreed,
    with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and must equal owner (INVALID_SIGNATURE revert, no ERC-1271 selectors) while direct approve returns true; all checks pass on the node"
  claims: "a8a0826b52ac08476adc6b04bc1a6cc7a3a3e543a44a39db8016c448babda59b"
related: []
---

## What happens

This DaoSwap FEI-TRIBE LP token lets a holder approve a spender by signed permit, which must recover the owner. Only the locked minimum of 1,000 LP units exists, so nobody holds LP tokens today. A holder whose account takes real code loses permit; EIP-7702 delegations and approve still work.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2eec74663eea3f397a5272d80677686857eae323#code) has permit, which reverts "UniswapV2: INVALID_SIGNATURE" unless the recovered signer is the owner.

## Reviewer notes

### Mechanism

The code is unverified: a Uniswap V2 style pair (name DaoSwap LP Token, token0 FEI, token1 TRIBE, factory 0xacf60b3bd6f6728c0deb6b6202ec91fb1bff8f1a). permit (0xd505accf) builds the EIP-712 digest from DOMAIN_SEPARATOR, PERMIT_TYPEHASH and nonces(owner), calls the ecrecover precompile with all remaining gas (GAS then STATICCALL), and requires the recovered address to be non-zero and equal to owner, else reverts 'UniswapV2: INVALID_SIGNATURE'. A permit signed by a test key for its own address succeeds at the block (empty return); a wrong signature reverts INVALID_SIGNATURE. approve called directly returns true. At the block totalSupply is 1,000, all held by the zero address (the locked minimum), and the pair's reserves are 920 wei of FEI and 1,088 wei of TRIBE; mint is open, so a new provider can receive LP tokens and use permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile staticcall is preceded by GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no upgrade function.
- Ruled out: a closed path: permit still runs at the block, and mint is open to anyone, so LP tokens can be issued again.
- Ruled out: the row's 936 transactions in 90 days: the dossier's own read counts 0 calls to this address in the 90 days to the block; the only recorded recovery is a 2021 removeLiquidityWithPermit (tx 0xe730387105a273e8f945123f2b61bb2944def59e2a9bf2b8a5910fac81400ad7).
- Ruled out: the five other addresses running this code are separate pairs with their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
