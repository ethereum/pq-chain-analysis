---
id: contract-96824ffc-7702-own-key-only
format: 2
title: Signed-fee account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x96824ffc3bde053f4e18562613ec4ef5484cef4a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x96824ffc3bde053f4e18562613ec4ef5484cef4a#code
  proxy_of:
  copies: 2
  family: '0x39eed8165d80df5132c6129a554d8e59d20cd71ca4c19cb9aa52586df60d407a'
  upgradeable:
  admin:
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: delegation
  target: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  says: the account's code is an EIP-7702 delegation to the logic at 0x501823a0
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: 37
  says: 'the account''s transaction nonce is 37: an EOA key holder has signed for it'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: '7413505420505961'
  says: the account holds 0.00741 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 806332683b16146100c657
  says: the bytes DUP1 PUSH4 0x32683b16 EQ PUSH2 0x00c6 JUMPI, the dispatch of the logic's entry 0x32683b16
  for:
  - evidence-1
  - what
- id: from
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 5b306001600160a01b0390911603610a6757
  says: ADDRESS, an address mask, SUB and JUMPI, which branch when a value differs from the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 60015afa156106a6575f516001600160a01b031680156106b157
  says: PUSH1 0x01 GAS STATICCALL, a call to the ecrecover precompile with all gas, then a branch on a zero result
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 6103f6610be6565b160361071057
  says: AND SUB PUSH2 0x0710 JUMPI after the routine at 0x0be6, which branch when two addresses differ
  for:
  - action
  - evidence-1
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
- id: policy
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: '7f0000000000000000000000004678234d0628e549d6babc13e03bf2a2731bc0cd'
  says: the logic pushes the policy address 0x4678234d0628e549d6babc13e03bf2a2731bc0cd
  for:
  - notes
- id: powner
  call: '0x4678234d0628e549d6babc13e03bf2a2731bc0cd'
  fn: owner()(address)
  is: '0x18ae59243f1ba0154600ff43884ac9a24934ce04'
  says: the policy's owner at the block is 0x18ae59243f1ba0154600ff43884ac9a24934ce04
  for:
  - notes
- id: paused
  call: '0x4678234d0628e549d6babc13e03bf2a2731bc0cd'
  fn: paused()(bool)
  is: false
  says: the policy is not paused at the block
  for:
  - notes
- id: qsigner
  call: '0x4678234d0628e549d6babc13e03bf2a2731bc0cd'
  fn: quoteSigner()(address)
  is: '0x2babecdc2535c6f3862b0228a61b17e8c14215ff'
  says: the policy's quote signer at the block is 0x2babecdc2535c6f3862b0228a61b17e8c14215ff
  for:
  - notes
- id: psetter
  bytecode: '0x4678234d0628e549d6babc13e03bf2a2731bc0cd'
  has: '60018060a01b035f5416331461075d56'
  says: setQuoteSigner, setPaused and setTokenAllowed each check CALLER against owner slot 0 before writing, else jump to the revert at 0x075d
  for:
  - notes
- id: view
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: '5b60405160208101907f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f82527fea72e269131c1eb081da765e2d0eb638a5114580ee7bb8b317b38170d5aef03660408201527fc89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc660608201524660808201523060a082015260a08152610df360c082610b98565b51902090'
  says: the helper behind 0xe3d33cb6 builds and hashes an EIP-712 struct with CHAINID and ADDRESS (pc 0xd61-0xdf7) without SLOAD, SSTORE or CALL
  for:
  - notes
- id: viewcall
  call: '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  data: '0xe3d33cb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x67f021fe60f8f96e107bd6eb48f5ca50c661a494d231c3e46d23def4ac801a0a'
  says: 0xe3d33cb6 returns a typed-data digest for zero arguments
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: '13641376'
  says: the account holds 13.641376 USDT
  for:
  - evidence-2
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: '227629'
  says: the account holds 0.227629 USDC
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: the bytecode requires the user recovery to equal the order's account field (pc 0x3f6-0x3fc); the policy is owner-settable, not a signer; ETH, USDT and USDC balances match"
  claims: "15ff6f5be9dda3d57609b816e7ddb8550163a9a8a7be75cf07ba8798cbf9bc02"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. A relayer takes a token fee from it only with a signature recovering the account itself, plus a quote signer's. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x501823a0e3b3af7d643adf0f4d68b6b8fd184384#code) runs a signed order only when it names the account itself and its signature recovers it.
- The [account](https://etherscan.io/address/0x96824ffc3bde053f4e18562613ec4ef5484cef4a) delegates to this logic, has nonce 37 and holds 0.00741 ETH, 13.641376 USDT and 0.227629 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384. Entry 0x32683b16 checks the immutable policy 0x4678234d0628e549d6babc13e03bf2a2731bc0cd (paused off at the block, token allow-list), requires the order's first address field (calldata 0x04) to equal ADDRESS (pc 0x1ce-0x1df, revert GAS_FROM_NOT_ACCOUNT), the chain id, a deadline and an unused nonce, recovers the user signature (pc 0x3d0) and requires it to equal that field (pc 0x3f6-0x3fc, revert GAS_BAD_USER_SIG), and a second ecrecover (pc 0x4bb) must equal policy.quoteSigner() (revert GAS_BAD_QUOTE_SIG), a co-signature that cannot authorise alone. It marks the nonce used and transfers a token fee with the code's only CALL (pc 0xe5f). Other entries are views (0x0505c8c9, 0x5d00bb12 isNonceUsed, 0xe3d33cb6 returns a digest without reading storage or calling out). The policy's owner can change the quote signer, pause or the allow-list, not the account's own signature. No stored signer, owner or module authorises. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover returns nothing for it and EIP-3607 stops it sending: what it holds locks. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384)
- the delegate 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384 is not a proxy running the EIP-1967 slot: the code that runs is the delegate's
- Sourcify/Blockscout/Routescan for 0x96824ffc3bde053f4e18562613ec4ef5484cef4a: not verified
- Sourcify/Blockscout/Routescan for 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384: not verified
- value at block 26,650,000: 0.01 ETH + 2 tokens = $24
- Bytecode read: four dispatched selectors; two ecrecover STATICCALLs (pc 0x3d0, 0x4bb); the order field compared with ADDRESS and with the first recovered address.
- Ruled out: another key, owner or module: the only SSTOREs are the nonce and a reentrancy slot; the quote signer comes from the policy and only co-signs.
- Ruled out: a fixed gas amount: both ecrecover calls forward GAS.
- Ruled out: the policy's owner as another signer: its setters require CALLER to equal the owner in slot 0; none can sign for the account.
- Ruled out: 0xe3d33cb6 as a writing path: it returns a digest and makes no call.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the policy read at the block: owner-only setters can change the quote signer, pause or the allow-list, not the account's own signature; entry 0xe3d33cb6 is a view; balance checks now name the priced tokens it holds.
