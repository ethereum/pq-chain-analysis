---
id: stmwalletswap-42742cd5-rotate-signer-before-migrating
format: 2
title: Swap stops accepting quotes if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  name: StmWalletSwap
  code: verified
  code_url: https://etherscan.io/address/0x42742cd5a3462e77c79d28df5e186248813f1a6c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
value:
  usd: 10
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  file: StmWalletSwap.sol
  line: 72
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with plain ecrecover
  for:
  - evidence-1
  - what
- id: verify
  source: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  file: StmWalletSwap.sol
  lines:
  - 124
  - 126
  has: require(_hashSwap.recover(_sign) == owner);
  says: a swap goes through only if the recovered signer is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer-own
  source: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  file: StmWalletSwap.sol
  lines:
  - 18
  - 21
  has: owner = newOwner;
  says: the owner replaces itself by a direct call to transferOwnership
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  fn: owner()(address)
  is: '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  says: the owner whose signature the swaps need
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
  - justification
- id: bool-decl
  source: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  file: StmWalletSwap.sol
  line: 34
  has: function transfer(address _to, uint256 _value) public returns (bool success);
  says: the code expects a token's transfer to return a bool
  for:
  - what
- id: wd-usdt
  call: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  fn: withdraw(address,address,uint256)()
  args:
  - '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 10000000
  from: '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  reverts: true
  says: the owner's withdraw of the 10 USDT reverts at the block
  for:
  - what
- id: alt-usdt
  call: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  fn: transferAltChain(bytes32,address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 10000000
  from: '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  reverts: true
  says: the owner's transferAltChain of the 10 USDT reverts at the block
  for:
  - what
- id: usdt-nodata
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb0000000000000000000000002c7989cb7f13604e3fb539d254dea437feef0ba80000000000000000000000000000000000000000000000000000000000989680'
  from: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  is: 0x
  says: USDT's transfer called by this contract succeeds but returns no data
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  is: 10000000
  says: the contract holds 10 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: wd-eth
  call: '0x42742cd5a3462e77c79d28df5e186248813f1a6c'
  fn: withdraw(address,address,uint256)()
  args:
  - '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  - '0x0000000000000000000000000000000000000000'
  - 0
  from: '0x2c7989cb7f13604e3fb539d254dea437feef0ba8'
  is: ''
  says: 'the owner passes onlyOwner: a withdraw of 0 ETH succeeds'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42742cd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: false. The owner cannot withdraw the contract''s only holding, 10 USDT: withdraw and
    transferAltChain revert because USDT''s transfer returns no bool. The card should say the USDT is already stuck,
    whatever the owner does.; dormancy: the card does not say the swap has been dormant since January 2020 (the
    last recovery was at block 9,330,551) and that the owner could restart it. (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StmWalletSwap: swaps run only with the stored owner''s ECDSA signature (verifySign, line 125);
    the owner can transferOwnership to a new key first. INFORMATIONAL PQ-17 notice, not LOW. Refuter objected that
    the 10 USDT is already stuck (USDT''s transfer returns no bool, the owner''s withdraw and transferAltChain revert):
    reader corrected the text with call checks and left whose empty. The dormancy point was overruled: the card
    claims no activity.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign requires ECRecovery.recover (plain ecrecover, line 72) == owner (124-126); owner is a codeless EOA with transferOwnership (18-21); USDT withdraw and transferAltChain revert"
  claims: "37e172421310eb2bc5bab7ab8d782a138669de61624782ea59941b41f85b996d"
related: []
---

## What happens

It swaps tokens or ETH at prices its owner signs with ECDSA. If the owner's account takes real code, its signatures stop matching and swaps fail; an EIP-7702 delegation still works. Its only holding, 10 USDT, is already stuck: the owner's withdrawals revert, as USDT's transfer returns nothing.

## Evidence

- [verifySign](https://etherscan.io/address/0x42742cd5a3462e77c79d28df5e186248813f1a6c#code) requires the ECDSA signer of each swap to be the stored owner.
- The [owner](https://etherscan.io/address/0x2c7989cb7f13604e3fb539d254dea437feef0ba8) is a key without code that can hand over ownership with transferOwnership.

## Reviewer notes

### Mechanism

swap (lines 96-122) hashes the trade terms, returns early if the deadline passed, then verifySign (lines 124-127) recovers the signature with ECRecovery.recover (plain ecrecover, line 72) and requires the result to equal owner, and that the trade ID is unused. It then takes the caller's input and pays the output from the contract's balance. owner is set by Ownable and replaced by transferOwnership (lines 18-22, onlyOwner, a direct call). withdraw and transferAltChain (onlyOwner) call the token's transfer through an interface declared to return bool (line 34); USDT's transfer returns no data, so the 0.5.16 return-data decoding reverts and the 10 USDT cannot be moved out by them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: verifySign compares only the ecrecover result with owner (line 125).
- Ruled out: an unset or contract owner: owner() is 0x2c79...0ba8, an account with no code at the block.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: a revert of withdraw caused by onlyOwner: the owner's withdraw of 0 ETH succeeds at the block, while its withdraw and transferAltChain of the USDT revert and USDT's transfer called from this contract returns empty data.
- Ruled out: the stuck USDT does not depend on EIP-8151: it is stuck today, whatever the owner does; whose money it is was not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
