---
id: executorv3-a106a0e6-sender-gas-limits
format: 2
title: Relayed calls with tight gas limits run out of gas once recovery costs more
status: candidate
severity: LOW
justification: A real call left 532 gas of its sender's limit, below the 3,100 a cold recovery costs more; a higher
  limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  name: ExecutorV3
  code: verified
  code_url: https://etherscan.io/address/0x3ffd8b918917727c6f226f4eb88e33e452802294#code
  proxy_of: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcdefa74324e542769541420a7e9212c497bf87be'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of calls to this executor under EIP-8151 and raise it before the fork.
evidence_level: source
checks:
- id: tx1
  tx: '0x5ba228115d2ab376135dbe86be28e3350391612b73f31d35badd74a08f2cd453'
  to: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  ok: true
  says: a real call to this proxy succeeded; its sender allowed 161,506 gas and the receipt used 133,983
  for:
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0xf48e8de427464893060f2b58737d678885daff611319297861c5780fd6cc92af'
  to: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  ok: true
  says: a second call to this proxy succeeded; its sender allowed 169,313 gas and the receipt used 141,668
  for:
  - evidence-3
- id: proxy-impl
  storage: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  says: the proxy names 0x3ffd8b91 as the code it runs
  for:
  - what
- id: hashes1
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: hashes(bytes32)(uint256)
  args:
  - '0xb5ac51d4773275a3dbd7e4a591a76fc0d76ab7609106c7a8e84326deb3b120e7'
  is: '26373704'
  says: the proxy's own duplicate guard holds the first call's block, so that call ran in this address's storage
  for:
  - notes
- id: hashes2
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: hashes(bytes32)(uint256)
  args:
  - '0x4434b9174fba1ab828b1dfa382254bbdd2346983f59915b69a4bb1720184e8f6'
  is: '26434077'
  says: and the second call's block
  for:
  - notes
- id: recover
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/ECDSA.sol
  line: 30
  has: address signer = ecrecover(hash_, v, r, s);
  says: the signature is recovered with Solidity's built-in ecrecover
  for:
  - evidence-2
  - what
- id: sigcheck
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/Executorv3.sol
  lines:
  - 68
  - 76
  has: == protocolSigner
  says: execute requires the recovered address to equal the stored protocolSigner
  for:
  - evidence-2
  - what
- id: forward
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/Executorv3.sol
  line: 79
  has: (bool success_, bytes memory data_) = contract_.call(callData_);
  says: execute passes all gas to the call it is given
  for:
  - notes
- id: ecgas
  bytecode: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  has: 90526080810184905260019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 that forwards the gas left, with no fixed amount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: protocolSigner()(address)
  is: '0xd5ba9d817b496c0f861d464d96a1ec3b8aadb858'
  says: the signer this proxy's instance checks is 0xd5ba9d81
  for:
  - notes
- id: signer-code
  code: '0xd5ba9d817b496c0f861d464d96a1ec3b8aadb858'
  is: empty
  says: the signer's account has no code at the block, so the change does not stop its signature
  for:
  - notes
- id: signer-code-tx
  code: '0xd5ba9d817b496c0f861d464d96a1ec3b8aadb858'
  is: empty
  at: 26373704
  says: and no code at the first call's block either
  for:
  - notes
- id: open
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: execute(uint16,uint16,uint256,string,address,bytes,bytes)()
  args:
  - 1
  - 2
  - 12345
  - '0xabcdef'
  - '0x0000000000000000000000000000000000000001'
  - 0x
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: only protocol signer
  says: every guard passes and the call reaches the signer comparison, so the signed path is open
  for:
  - notes
- id: init
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: init(address,uint16,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: already initialized
  says: the proxy's instance is initialized
  for:
  - notes
- id: paused
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: isPaused()(bool)
  is: false
  says: the executor is not paused at the block
  for:
  - notes
- id: chainid
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: chainId()(uint16)
  is: 2
  says: its chain id is 2, the value execute requires of a call
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 more when the recovered account is cold, and a transaction near its gas
    limit can run out of gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: snd1
  code: '0xa0443132eb62818ece5708d79ea962de5a3f3217'
  is: empty
  says: the first sender is a plain account that sets its own gas limit
  for:
  - action
- id: snd2
  code: '0x57799bafd0b8b497d89031b4d4d26854fff855cd'
  is: empty
  says: the second sender is a plain account too
  for:
  - action
- id: today1
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  data: '0x7f18311b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000289900000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000882260324ad5a87bf5007904b4a8ef87023c856a00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002c433639664543396d414350516d39456466574b5569484c4b354c3965785a69466970614b646e5a744b42766800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000084a7392f8e00000000000001574bde38eb9a53e9f3f7857bc037f812dc60fc9c6e81bd460c0000000000000000000000002f6bc800b71d8f63ace3f5540dc3755ad308f7d000000000000000000000000000000000000000000000000000000000000204280000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d7951812401a129bbadffd107ba3270d514f60cd55dc5cafed881918412f2d567bd29d1b22b6be25c278af864e7702c8e718496a1adaa9a8171eeb4705dcb1051b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa0443132eb62818ece5708d79ea962de5a3f3217'
  at: 26373703
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the same call passes at the block before, so the state the sender met is the state read here
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a106a0e6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: author a-a106a0e6 + refuter r-a106a0e6 agree: 532 and 311 gas of limit headroom against the 3,100
    cold recovery, bisect re-run at both blocks'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: both transactions call this ExecutorV3 proxy, the bisect gives 160,974 of 161,506 as the least limit (532 spare) and 169,002 of 169,313 for the second, and the only precompile call forwards all gas, so EIP-8151s 3,100 cold price runs it out."
  claims: "86a6d080cc3c3ec3d6d76591d73387b2bb71644c523c7652aaa2781b13fd607b"
related: []
---

## What happens

This proxy runs an executor that performs a call once a signature recovers to its stored signer. A real call to it needed 160,974 of the 161,506 gas its sender allowed. The change adds 3,100 gas to a cold recovery, so such a call runs out of gas until its sender raises the limit.

## Evidence

- [This call](https://etherscan.io/tx/0x5ba228115d2ab376135dbe86be28e3350391612b73f31d35badd74a08f2cd453) to the proxy succeeded with a 161,506 gas limit; the least that passes at the block before is 160,974.
- [The verified code](https://etherscan.io/address/0x3ffd8b918917727c6f226f4eb88e33e452802294#code) recovers the signer with ecrecover and compares it with the stored one; the recovery forwards all gas.
- [The second call](https://etherscan.io/tx/0xf48e8de427464893060f2b58737d678885daff611319297861c5780fd6cc92af) left 311 gas of its 169,313 limit.

## Reviewer notes

### Mechanism

execute (Executorv3.sol lines 42-94) hashes its parameters, refuses a recorded hash (line 67), recovers the signature with ECDSA.recover (lines 68-76) and requires it to equal the stored protocolSigner. ECDSA.recover calls Solidity's ecrecover (ECDSA.sol line 30), a STATICCALL to address 1 with GAS, so the recovery gets the gas left; the call to the target forwards all gas too (line 79). The proxy runs this code by delegatecall (Proxy.sol line 27) with its own signer 0xd5ba9d81, an account with no code. Both transactions are legacy with no access list, so the recovered account is cold and the change charges 3,100 more. 0x5ba228 has a 161,506 gas limit; at block 26,373,703 the same call fails with 160,973 gas and succeeds with 160,974 (eth_call with a gas cap, bisected; not re-runnable by a check), leaving 532. The receipt's 133,983 is after refunds (the mutex slot is set and cleared), and a refund never lowers the gas a call needs before it ends. 0xf48e8de4 needs 169,002 of 169,313, leaving 311. 3,100 is more than either margin, so both run out of gas; a higher sender limit covers it because the code forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the recovery is Solidity's ecrecover, a STATICCALL to address 1 with GAS (bytecode check), and execute passes all gas to its target (line 79).
- Ruled out: The code rule of the change: the recovered signer 0xd5ba9d81 has no code at the block or at the first call's block, so only the price of the recovery changes, not the address it returns.
- Ruled out: A path closed at the block: the proxy's instance is initialized (init reverts already initialized), unpaused, chainId 2, and a call with a dummy signature reaches the only protocol signer check.
- Ruled out: The wrong address: both transactions call 0xa106a0e6, and the proxy's own hashes mapping records their blocks (26,373,704 and 26,434,077), so the code ran in this address's storage; the implementation 0x3ffd8b91 has its own row.
- Ruled out: The study's replay: the family record holds an EIP-8151 run of 0x5ba228 that reverts; the transaction is not in the published replay record and this row's dossier holds no replay, so no replay check is cited and the question below asks for a higher-gas run.

### Questions

- No run with a higher gas limit (eip8151_more_gas) is in the study's record for either transaction, and neither transaction is in the published replay record; that raising the limit makes them pass rests on the code forwarding all gas to the recovery.
- Whether other senders call this executor with as little room: the study's tables hold no call to this address in 90 days, and only these two transactions are known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
