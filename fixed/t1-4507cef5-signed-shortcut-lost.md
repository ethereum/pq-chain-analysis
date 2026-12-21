---
id: t1-4507cef5-signed-shortcut-lost
format: 2
title: TokenFi holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  name: T1
  project: tokenfi
  code: verified
  code_url: https://etherscan.io/address/0x4507cef57c46789ef8d1a19ea45f4216bae2b528#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
value:
  usd: 132
  basis: held
activity: {}
impact: liveness
action: Tell TOKEN holders that delegateBySig stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: symbol
  call: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: symbol()(string)
  is: TOKEN
  says: the token's symbol is TOKEN
  for:
  - what
- id: name
  call: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: name()(string)
  is: TokenFi
  says: the token's name on chain is TokenFi
  for:
  - what
- id: supply
  source: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  file: contracts/T1.sol
  line: 116
  has: return 5e9 * 1e9;
  says: the total supply is fixed at 5,000,000,000 tokens of 9 decimals
  for:
  - what
- id: holder-bal
  call: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7e6b676bfc73ae40bcc4577f22aab1682c691c6'
  is: '272825889500490150'
  says: one holder other than the owner holds 272,825,889 TOKEN at the block
  for:
  - evidence-3
- id: transfers
  logs: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 50
  says: the token emitted 50 Transfer events in the last 2,000 blocks before the block
  for:
  - evidence-3
- id: bysig-sel
  selector: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-sel
  selector: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: delegate(address)
  says: the code has delegate
  for:
  - what
- id: no-permit
  selector: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no permit
  for:
  - notes
- id: bysig-recover
  source: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  file: contracts/T1.sol
  line: 254
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  file: contracts/T1.sol
  line: 256
  has: require(signatory != address(0)
  says: a zero recovery reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  file: contracts/T1.sol
  line: 260
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-direct
  source: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  file: contracts/T1.sol
  line: 229
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: own-balance
  call: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  is: '6233463562990487'
  says: the token address itself holds 6,233,463 TOKEN
  for:
  - notes
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  is: '131831892'
  says: the token address itself holds 131.83 USDT
  for:
  - notes
- id: usdt-stuck
  call: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  fn: withdraw(address,uint256)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '1'
  from: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  reverts: true
  says: the owner's withdraw of even 1 unit of that USDT reverts at the block
  for:
  - notes
- id: team
  source: '0x4507cef57c46789ef8d1a19ea45f4216bae2b528'
  file: T1.sol
  line: 13
  has: '@title Tokenfi token contract'
  says: 'the verified source names the team: @title Tokenfi token contract'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4507cef5, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set value.whose to users, backed by checks in its for: the 131.83 USDT ($132, the whole
    value) came in one plain USDT transfer() of 131,831,892 units (tx 0xc2ea5b5aeccef58db9605f984d3a6fce2b756a6a5c9dad7d9c92aa9549274afe,
    block 18,732,569) from EOA 0x50133bab4694f1ae4a751a95b53aeaa594bcdc14 (no code, 399 transactions), which is
    neither the token''s deployer 0xa99c602037f8e85a44bbe88f3c0ee3af60345b9b nor any of the owner Safe''s five owners;
    the balance is unchanged since and the owner''s wit'
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Copy row added in this review (TokenFi, family row 0x4fef8a92 removed): delegateBySig ECDSA only
    beside direct delegate; in use (50 transfers in the last 2,000 blocks). INFORMATIONAL PQ-19, liveness. Refuter
    agreed on everything but whose; whose stays unset under the reader''s ruling for money stuck at a token''s own
    address (the 131.83 USDT was mis-sent by a stranger in 2023 and the owner''s withdraw reverts).'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team tokenfi rests on `team`: contracts/T1.sol lines 13-13: * @title Tokenfi token contract"
  claims: "137a39bfe0a5e94e8b60d404818656ed4dc850ba6c6476970d0aa1f1e5d949e0"
related: []
---

## What happens

The TokenFi (TOKEN) token lets holders of its 5,000,000,000 tokens delegate their votes by ECDSA signature (delegateBySig) or by a direct delegate call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x4507cef57c46789ef8d1a19ea45f4216bae2b528#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x4507cef57c46789ef8d1a19ea45f4216bae2b528#code) delegates the caller's own votes and takes no signature.
- [The token](https://etherscan.io/token/0x4507cef57c46789ef8d1a19ea45f4216bae2b528) is in use: 50 transfers in the 2,000 blocks before the block; one holder alone has 272,825,889 TOKEN.

## Reviewer notes

### Mechanism

delegateBySig (T1.sol 241-261) builds the EIP-712 digest from the token's name, the chain id and its address, recovers the signer with ecrecover (line 254), requires a non-zero result (256), an unexpired deadline (257) and the signer's nonce (258), and delegates the signer's votes (260). delegate (228-230) delegates the caller's own votes with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so delegateBySig reverts for it; an EIP-7702 delegation still recovers. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. The token has no permit; approve, transfer and transferFrom take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and delegateBySig has no such branch.
- Ruled out: another signed function: the source calls ecrecover only in delegateBySig (line 254); the code has no permit selector.
- Ruled out: a fixed gas amount on the recovery: it is Solidity's plain ecrecover, which sets no fixed gas amount.
- Ruled out: something that breaks with nobody migrating: this row was added in review with no use leads, and no real delegateBySig transaction to this address is known, so no sender-gas-limits row can be shown.
- Ruled out: the held value as the exposure: the tool's $132 is the 131.83 USDT at the token's own address (with 6,233,463 TOKEN); the owner's withdraw of that USDT reverts at the block, so it is stuck and EIP-8151 does not change that; whose it was is not shown, so whose is left unset. Holders' own balances make up the fixed 5,000,000,000 supply, and nothing of theirs is locked since delegate stays open.
- Ruled out: the owner 0x2b9d5c7f...0ab0 as the key at stake: owner-only functions set the tax and treasury handlers and call withdraw; none touches delegateBySig.
- Ruled out: the family's old row 0x4fef8a92...496c: a test token whose owner holds its whole supply, removed in review; this address is the family's copy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
