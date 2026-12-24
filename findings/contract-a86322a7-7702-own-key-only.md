---
id: contract-a86322a7-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xadcb814812ca5d40d44d70917fb4cf945bf45b9f#code
  proxy_of: null
  copies: 4
  family: '0x74359810858bf1bed6df9ea582e81d2eb117511cc3e8ee36d9db420986341d76'
  upgradeable: null
  admin: null
value:
  usd: 27
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: delegation
  target: '0xadcb814812ca5d40d44d70917fb4cf945bf45b9f'
  says: the account's code is an EIP-7702 delegation to 0xadcb8148
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: 962
  says: the account's nonce is 962
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '6658083501866621'
  says: the account holds 0.0067 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '2004889'
  says: the account holds 2 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '5135795'
  says: the account holds 5.14 USDC
  for:
  - evidence-3
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '1764702506383970'
  says: the account holds 0.0018 stETH
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '3220461601279951576'
  says: the account holds 3.22 DAI
  for:
  - evidence-3
- id: sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '962293055319129333'
  says: the account holds 0.9623 sDAI
  for:
  - evidence-3
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '381780076155372235'
  says: the account holds 0.3818 UNI
  for:
  - evidence-3
- id: frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '1751814037582745268'
  says: the account holds 1.75 FRAX
  for:
  - evidence-3
- id: own1271
  call: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  data: '0x1626ba7eff99484a298915c0ea18ab3992bb8c76e53bb085edc91aa2d8e7d4721027aad100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f925be6359a07d7b30805ee82d5fb51c1bfaa116761c043fd99988158cbaf3a90e4fcb3b9639e321c88b6ae7f907f2b11fa3cb464eab4537a9f6776e8bb0b5701c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  data: '0x1626ba7eff99484a298915c0ea18ab3992bb8c76e53bb085edc91aa2d8e7d4721027aad10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004193de83e8ddbbad1c558aaff5bf547b40d7708251cd81434c7648e7fa6bc720de4d290c282ca2d1d77cc294c4213f9e3fa0ea03aefe258979451b570fe7cfb7081b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd93c0665'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x03dde9bc0bb5a2713205e389a1f776f4f4bfa1ee376f55304ad37d0f1ad4312e'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0xadcb814812ca5d40d44d70917fb4cf945bf45b9f'
  has: 40830152606082015282805260015afa1561023f
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: sim-only
  call: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  data: '0xf0513f6e00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000506fecc9b962452e000000000000000000000000000000000000000000000000000000006b0e7d6400000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000080cba214db5252108c49aac9b9d726635a0e54400000000000000000000000000000000000000000000000000000000000002382000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aa77ec79f5dd3f471b6229824291db27fb35e8a3378ba03ba07ee54b9182102e1a74402d00207c212b65f6dcdac1551dc61c1f189b6192da356df403c3a163231b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d562860ec1f15404332aa24c9b9b1bc063bfc3ceac7c36416c5880911a8fb5bf5a712e35908cb72d02a3d645ffb36c9f6118ba9bfaf4662e9b68e64224bc88251c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x10b54cd5d235c654fdea114004c70e08039fe4d2'
  reverts_with: '0xddb5de5e'
  says: '0xf0513f6e called by any nonzero address is refused (InvalidSender)'
  for:
  - notes
- id: sim-gate
  bytecode: '0xadcb814812ca5d40d44d70917fb4cf945bf45b9f'
  has: '3361012e57'
  says: '0xf0513f6e, 0x3b135650 and 0x19d1a4d5 jump to the InvalidSender revert unless the caller is the zero address'
  for:
  - notes
- id: helper-own
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: '5b336001600160a01b0390911603610fc857602060405160018152f35b638baa579f60e01b5f5260045ffd'
  says: 'the helper that 0x9265bb9d and 0x6b47a02c call requires the second signature to recover to its caller, the account'
  for:
  - notes
- id: reg-type
  call: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  data: '0x84bf5d75000000000000000000000000a86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the verifier registry assigns no signature type to the account'
  for:
  - notes
- id: reg-key2
  call: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  data: '0x4a28340a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'the account has no key registered for verifier type 2'
  for:
  - notes
- id: reg-key3
  call: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  data: '0x4a28340a0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'the account has no key registered for verifier type 3'
  for:
  - notes
- id: helper-operator
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: '5b6001600160a01b03165f90815260076020526040902054151590565b15610fd75761'
  says: 'the helper also requires the first signature to recover to a registered operator'
  for:
  - notes
- id: helper-signer
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: '6001600160a01b03163314801594906110f457'
  says: 'for 0x4b5ac46d the helper requires the request''s signer to be its caller, the account'
  for:
  - notes
- id: helper-types
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: '9081156117fe57600182146117e357'
  says: 'signature type 0 is refused, type 1 is checked against the signer''s own key, higher types go to the registry'
  for:
  - notes
- id: acct-type0
  bytecode: '0xadcb814812ca5d40d44d70917fb4cf945bf45b9f'
  has: '5f60408201526060810191909152'
  says: 'isValidSignature and validateUserOp pass type 0 to the registry for signatures that are not plain ECDSA'
  for:
  - notes
- id: reg-default-type
  bytecode: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  has: '61228f57506001600160a01b03165f90815260056020526040902054'
  says: 'for type 0 the registry uses the type it assigned to the signer'
  for:
  - notes
- id: reg-type0
  bytecode: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  has: '801561228657'
  says: 'a signer with no type assigned is refused'
  for:
  - notes
- id: reg-nodata
  bytecode: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  has: '80511561225557'
  says: 'a signer with no key registered for the type is refused before any verifier is called'
  for:
  - notes
- id: reg-own-key
  bytecode: '0xe63064e79a34f435530ed9cf643529c03d2163ab'
  has: '60a01b0333165f52826020526118d1'
  says: 'the registry stores a registered key under its caller''s address, so only the account registers its own'
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: operator paths also need the account's signature (helper-own, helper-signer); registry has no type or key for it; node confirmed"
  claims: "16dc7de04da0c19e2fceb9ce1e9ef25b960378ccdf768fa31aa9b84f282d4440"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0xa86322a72bd98c269e0d72dc79594a25e3461b0b)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x03dde9bc0bb5a2713205e389a1f776f4f4bfa1ee376f55304ad37d0f1ad4312e) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xadcb814812ca5d40d44d70917fb4cf945bf45b9f#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xa86322a72bd98c269e0d72dc79594a25e3461b0b) delegates to this code, has nonce 962 and holds 0.0067 ETH, 2 USDT, 5.14 USDC, 0.0018 stETH, 3.22 DAI, 0.9623 sDAI, 0.3818 UNI and 1.75 FRAX.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xadcb814812ca5d40d44d70917fb4cf945bf45b9f (unverified). Its entry points: 0xf0513f6e, 0x3b135650 and 0x19d1a4d5 run only for the zero-address caller (simulation); 0x9265bb9d and 0x6b47a02c call a helper (0x740f76ce57b3984391400d6c798814fb1b26c64e) that needs a registered operator's signature and a second signature recovering to the account; 0x4b5ac46d calls the helper, which needs an operator and a request signed for the account, checked by its own key (type 1) or by the verifier registry 0xe63064e79a34f435530ed9cf643529c03d2163ab (higher types); validateUserOp answers only EntryPoint 0.8 and, like isValidSignature, accepts a plain ECDSA signature of the account or asks the registry. The registry refuses a signer it assigned no type, or one with no key registered, and only the account can register its own key there. At the block it has neither, so only the account's own key acts; operators cannot act alone. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 4 new accounts delegating to 0xadcb814812ca5d40d44d70917fb4cf945bf45b9f; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x03dde9bc0bb5a2713205e389a1f776f4f4bfa1ee376f55304ad37d0f1ad4312e: the hash keccak256(0x05 || rlp([1, delegate, 960])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): 0xf0513f6e, 0x3b135650 and 0x19d1a4d5 run only for the zero-address caller (simulation). 0x9265bb9d and 0x6b47a02c call a helper that needs an operator's signature and a second one recovering to the account; replayed with code overrides, a forged signature of either kind reverts. The verifier registry holds no type and no key for the account at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 48 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every path needs the account's own key (with an operator for relayed calls), and the verifier registry holds no type or key for the account.
- 2026-12-24: copies stay 4, every account on the delegate at block 26,590,000 (#3670).
