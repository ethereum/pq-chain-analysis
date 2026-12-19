---
id: contract-1948842e-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; approve and delegate stay open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae#code
  proxy_of: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  copies: 2
  family: 1c873291afc8cbfec6d0ae6dd453171e
  upgradeable: 'yes'
  admin: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate directly for any holder account that moves to real code; permit and delegateBySig
  will refuse it.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  says: the proxy runs the code at 0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf (EIP-1967 implementation slot)
  for:
  - evidence-1
- id: sel-permit
  selector: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: sel-dbs
  selector: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the recovery precompile at address 1 with all remaining gas (PUSH1 1 ... GAS STATICCALL),
    so no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: permit-str
  bytecode: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ERC20Permit: invalid signature'
  for:
  - evidence-1
- id: permit-ok
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0xd505accf0000000000000000000000007c9947a4fc4fc0eaa6d822ffc6c057525eebf8a8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c39d53fe941f3af528d16c0cf6ba370676714b05a289a3ffb523e9d124f2bd00b340b99c345b7101c0b1436c844ae6105e9646ac3467470cd1ed5a4937cb32688'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is live'
  for:
  - what
- id: dbs-ok
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c43b084f430bfa5824bc5a73a040bfbe75aee1c23bb79b7eb153e31b4420658911d893807ea11892adfa7e72d3b7b7c213e9dbf9b83f85feea30b554c59427f04'
  is: 0x
  says: 'a delegation signed by the same fresh key is accepted at the block: signed delegation is live'
  for:
  - what
- id: permit-wrong
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0xd505accf00000000000000000000000023c14e77e980e8d90851c72678ec5f4255af7874000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c39d53fe941f3af528d16c0cf6ba370676714b05a289a3ffb523e9d124f2bd00b340b99c345b7101c0b1436c844ae6105e9646ac3467470cd1ed5a4937cb32688'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature with the owner address named as holder is refused: the recovered signer must equal the
    named holder'
  for:
  - what
- id: no1271
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c39d53fe941f3af528d16c0cf6ba370676714b05a289a3ffb523e9d124f2bd00b340b99c345b7101c0b1436c844ae6105e9646ac3467470cd1ed5a4937cb32688'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  from: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: 0x
  says: a holder can delegate its votes by a direct call to delegate(address)
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
- id: name
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: name()(string)
  is: punks
  says: the token's name is punks
  for:
  - what
- id: symbol
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: symbol()(string)
  is: ptc
  says: the token's symbol is ptc
  for:
  - what
- id: owner
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: owner()(address)
  is: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  says: the owner is 0x23c14e77e980e8d90851c72678ec5f4255af7874
  for:
  - evidence-2
  - what
  - whose
- id: owner-eoa
  code: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: 1349
  says: the owner account has sent 1349 transactions
  for:
  - notes
- id: supply
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is 10,000 ptc
  for:
  - evidence-2
  - what
  - whose
- id: bal-owner
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: '10000000000000000000000'
  says: the owner holds 10,000 ptc, the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: upgrade-owner
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0x3659cfe60000000000000000000000008ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  from: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: 0x
  says: the owner can call upgradeTo
  for:
  - notes
- id: upgrade-other
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  data: '0x3659cfe60000000000000000000000008ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused by upgradeTo
  for:
  - notes
- id: no1271-sel
  bytecode: '0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so it never asks a signer's account
  for:
  - evidence-1
  - what
- id: gov-token
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: token()(address)
  is: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  says: the punkvote governor counts votes in this token
  for:
  - notes
- id: owner-votes
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: getVotes(address)(uint256)
  args:
  - '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: '10000000000000000000000'
  says: the holder has delegated its 10,000 votes, so the vote path is in use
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
- who: r-1948842e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running the punks (ptc) token, with an unverified implementation 0x8ea440a8 (bytecode,
    so a candidate): permit and delegateBySig recover signers with ECDSA only, with no ERC-1271, and a holder with
    code answering the magic value is still refused. approve and delegate stay open by direct call. Live: not paused.
    The owner (no code, 1,349 transactions) holds all 10,000 ptc and alone can upgrade; whose is operator. LOW ->
    INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block checks confirm live ECDSA-only permit and delegation, surviving direct calls, and governor use; PQ-19 fits and no duplicate is filed."
  claims: "7074eb0d4536c3ebb0a1850838c2cec0079e991f5e755f4443139690fa7c5493"
related: []
---

## What happens

The punks (ptc) token lets a holder approve by permit and delegate votes by signature, both checked with ECDSA only. A holder whose account takes real code loses both; approve and delegate still work by direct call. Its owner holds all 10,000 ptc.

## Evidence

- [Its code](https://etherscan.io/address/0x8ea440a8ca0a596d1a2184b362a75acf3a6e32bf#code) has permit and delegateBySig and recovers their signer with ECDSA, with no ERC-1271 call to the holder.
- [The token](https://etherscan.io/address/0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae#readProxyContract) is not paused, and its owner holds the whole supply of 10,000 ptc.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x8ea440a8; its selectors and revert texts are those of an upgradeable ERC-20 with permit, votes, snapshots, pause, flash mint and an owner-only upgrade. permit recovers the signer with ECDSA (a call to the precompile at address 1 with all remaining gas) and reverts with ERC20Permit: invalid signature unless it equals the holder named in the call; then it sets the allowance. delegateBySig recovers the signer and delegates that signer's votes. Neither asks the holder's account: a holder given code that answers ERC-1271 yes is still refused. A permit and a delegation signed by a fresh key are accepted at the block, and the token is not paused, so the signed path is live. approve and delegate do the same acts by direct call. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder loses both signed paths and keeps the direct calls; an EIP-7702 delegation still recovers. The owner, an account without code that has sent 1349 transactions, holds the whole supply and can upgrade the code (upgradeTo succeeds from it and refuses others), so it could add an ERC-1271 path. In use: the punkvote governor 0x5faea8ba (its own card) counts votes in this token, and the holder's 10,000 votes are delegated.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas.
- Ruled out: an ERC-1271 path: a holder whose code answers the ERC-1271 magic value is still refused by permit.
- Ruled out: a closed signed path: the token is not paused and a freshly signed permit and delegation are accepted at the block.
- Ruled out: an unused implementation: this address is the initialized proxy, with name, supply and owner set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
