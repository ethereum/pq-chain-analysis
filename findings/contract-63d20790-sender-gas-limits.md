---
id: contract-63d20790-sender-gas-limits
format: 2
title: LBSGasless swaps sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A swap sent with little spare gas runs out once recovery costs more; the relayer fixes it by re-estimating.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  code: bytecode
  code_url: https://etherscan.io/address/0x63d20790087845ffa370a1df10e2ca832f93059c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the relayers re-estimate each swap's gas limit under EIP-8151 before sending it.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 4c42534761736c657373
  says: the code holds the EIP-712 domain name LBSGasless
  for:
  - what
- id: sel
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 6384e156f5
  says: the permit-based relayer swap function 0x84e156f5 is in the dispatcher
  for:
  - what
- id: recover
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cmp
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 6001600160a01b03166001600160a01b0390911603610d2a57
  says: the recovered address is compared with the user and a mismatch jumps to the InvalidSwapSignature revert
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: relayers
  call: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: 2
  says: two accounts hold the relayer role
  for:
  - what
- id: relayer
  call: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0xe528637bcc501a587a1bec2beebc8f92942fc028'
  is: true
  says: the sender of the cited swap holds the relayer role
  for:
  - action
  - evidence-1
  - justification
- id: tx
  tx: '0x0063023cb12c666b177e85214e4d42fb00f8075cf3c99f9a62fde44663a8b8c4'
  to: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  ok: true
  says: the relayed swap of block 26,429,180 is sent directly to this contract and succeeded
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63d20790087845ffa370a1df10e2ca832f93059c'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-63d20790, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0x63d20790 is an LBSGasless copy (unverified, judged from bytecode): relayed swap 0x0063023c has
    too little gas to spare for the dearer cold recoveries under EIP-8151; the recovery gets all remaining gas and
    the relayer sets the limit, so re-estimating fixes it. PQ-18, LOW kept, candidate: no fork replay of that swap
    exists. Its permit notice is a row of its own. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: tight-gas-limit claim settled: tx 0x0063023c limit 192,560 vs eth_call minimum 192,110 (450 spare) and bytecode 60015afa forwards all gas, so a cold recovery's +3,100 fails it"
  claims: "f5c0ba602e25c381bbc64a56ce4eb9ea63343a4ebd3e5da19ba4753db8255ba7"
related: []
---

## What happens

LBSGasless lets two relayers swap a user's tokens when the user signs the swap; it recovers the signer with ECDSA, giving it all remaining gas. Under EIP-8151 recovery costs more, so a swap sent with little spare gas runs out. It is not paused and holds no ETH.

## Evidence

- A [real relayed swap](https://etherscan.io/tx/0x0063023cb12c666b177e85214e4d42fb00f8075cf3c99f9a62fde44663a8b8c4) to this contract, sent by a relayer with a gas limit close to what it needs, succeeds today.
- The [code](https://etherscan.io/address/0x63d20790087845ffa370a1df10e2ca832f93059c#code) recovers the swap's signer with all remaining gas and rejects it unless it is the user named.

## Reviewer notes

### Mechanism

Unverified code (8,701 bytes, same code as 0x1b99964e apart from its own address and domain separator). Function 0x84e156f5 (relayer-only) builds an EIP-712 digest (domain LBSGasless), calls ecrecover by STATICCALL to 0x01 with GAS (all remaining gas) and compares the result with the user in the swap struct, reverting InvalidSwapSignature on mismatch; it then calls the token's permit (DAI recovers the user's permit signature too), transferFrom and the router. Transaction 0x0063023c (block 26,429,180) from relayer 0xe528...c028 (holds the relayer role, no code): gas limit 192,560, used 151,935 after refunds (receipt). eth_call of the same calldata from the same sender at block 26,429,179: succeeds with 192,110 gas or more, reverts below, so 450 gas spare. The user 0x5c34...e14f has no code and no access list warms it, so the first recovery is cold: 3,100 more under EIP-8151, above the 450 spare. Not replayed on the fork engine.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery call is PUSH1 1, GAS, STATICCALL, so it forwards all remaining gas.
- Ruled out: code at the signer causing the failure: the user 0x5c34...e14f has no code at the block; the shortfall is the recovery's price alone, also for DAI's permit recovery in the same transaction.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code; the migration notice for users whose accounts take real code is separate (the copy 0x1b99964e has that card) and not folded here.
- Ruled out: the copy 0x1b99964e61ae48fe6a386ba8e20d9565ab445530: settled not affected for this issue, because the failing transaction was sent to this address.

### Questions

- No replay of 0x0063023c exists. That it runs out of gas under EIP-8151 as sent rests on an eth_call at block 26,429,179 (minimum 192,110 against its limit of 192,560) and the price of a cold recovery; that a higher limit makes it pass rests on the code forwarding all gas. A replay (today, eip8151, eip8151_more_gas) would settle both and measure how much more gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
