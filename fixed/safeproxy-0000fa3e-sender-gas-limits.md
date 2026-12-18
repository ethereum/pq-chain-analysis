---
id: safeproxy-0000fa3e-sender-gas-limits
format: 2
title: SafeL2 1.5.0 transactions with gas limits estimated before EIP-8151 can revert
status: candidate
severity: LOW
justification: Transactions sent with a tight limit estimated before activation revert; a new estimate carries the
  cost.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  name: SafeProxy
  code: verified
  code_url: https://etherscan.io/address/0x0000fa3e509d629516ae56dc6fdd31047300114d#code
  copies: 1
value:
  usd: 914
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate execTransaction gas limits after EIP-8151 activates; limits estimated before it can fall short.
evidence_level: source
checks:
- id: tx
  tx: '0xf44fd1902f6488f99b5e817b6b2e957e4f68479bae64f1b2c0bcbbd15e10049d'
  to: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  ok: true
  says: the owner's execTransaction is sent to this Safe and succeeded
  for:
  - evidence-1
- id: slot0
  storage: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  slot: '0x0'
  is: '0x000000000000000000000000edd160febbd92e350d4d398fb636302fccd67c7e'
  says: the proxy runs singleton 0xedd160fe...7c7e
  for:
  - notes
- id: version
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: VERSION()(string)
  args: []
  is: 1.5.0
  says: the code that runs is Safe 1.5.0
  for:
  - what
- id: threshold
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: getThreshold()(uint256)
  args: []
  is: 6
  says: six owner signatures are required
  for:
  - what
  - whose
- id: owners
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x098ec024cbea5784b842e35972218e0679534258'
  - '0x8254d14d8c8c82bf1f9be44881dd535488116605'
  - '0xc3e0636c20f1d03cb2dc7a968996619a43d7b976'
  - '0xd397557de23d587d70b90726cc88a862afd915d4'
  - '0x21a64ef57be4d6930d3eaf84b8362213f5133af7'
  - '0x0a9071538696a7f2e76a6555c1eb8b6a3c030d47'
  - '0x2c0e94b4951e084832b966ec5280924bcb4ace48'
  - '0xee8d2ebabf049c419870270b409cb415777b3a18'
  - '0x2e9bfda965de0ede0b41d0def2ae917708e7cf6d'
  - '0xd4ca157d6ee33a5d0eb811535577cc716b876304'
  - '0x7e40acf1dc4c3e844467299b1070ae2d1951852c'
  - '0x92d35563ea7a4da571cea4c15b59f8a9a0975491'
  - '0x007546db322b432f82fcf6067ceee5916a95005c'
  - '0x64b7e2076c47701df987e389eaeb7254f8a80299'
  - '0xf7ec29dcaf04c829946daff2f3febea603575e1c'
  says: the Safe has 15 owners
  for:
  - what
  - whose
- id: sender-owner
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: isOwner(address)(bool)
  args:
  - '0x92d35563ea7a4da571cea4c15b59f8a9a0975491'
  is: true
  says: the transaction's sender is an owner
  for:
  - evidence-1
- id: sender-code
  code: '0x92d35563ea7a4da571cea4c15b59f8a9a0975491'
  is: delegation
  says: the sender's account holds an EIP-7702 delegation
  for:
  - notes
- id: sender-nonce
  nonce: '0x92d35563ea7a4da571cea4c15b59f8a9a0975491'
  is: 188
  says: the sender has nonce 188 at the block
  for:
  - notes
- id: no-guard
  storage: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - notes
- id: delegate
  source: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  file: contracts/proxies/SafeProxy.sol
  line: 63
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call with all gas
  for:
  - action
  - justification
  - what
- id: checks
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owner signatures before executing
  for:
  - evidence-2
- id: approved
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0) revertWithError("GS025");
  says: an approved-hash signature counts for the sender without a recovery
  for:
  - notes
- id: ecr
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: a v 27/28 owner signature is recovered with ecrecover, given all gas
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-match
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: the recovered address must be an owner
  for:
  - what
- id: gs010
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 174
  has: if (gasleft() < ((safeTxGas << 6) / 63).max(safeTxGas + 2500) + 500) revertWithError("GS010");
  says: with safeTxGas 0 the gas check before execution asks for only 3,000
  for:
  - notes
- id: inner
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 180
  has: 'success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);'
  says: with gasPrice 0 the inner call gets the gas left minus 2,500
  for:
  - action
  - evidence-2
  - what
- id: revert
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  lines:
  - 184
  - 190
  has: if (!success && safeTxGas == 0 && gasPrice == 0) {
  says: with safeTxGas and gasPrice 0, a failed inner call reverts the whole transaction
  for:
  - evidence-2
  - justification
  - what
- id: signer1-eoa
  code: '0x098ec024cbea5784b842e35972218e0679534258'
  is: empty
  says: recovered signer 0x098ec024cbea5784b842e35972218e0679534258 has no code
  for:
  - evidence-1
- id: signer2-eoa
  code: '0x0a9071538696a7f2e76a6555c1eb8b6a3c030d47'
  is: empty
  says: recovered signer 0x0a9071538696a7f2e76a6555c1eb8b6a3c030d47 has no code
  for:
  - evidence-1
- id: signer3-eoa
  code: '0x64b7e2076c47701df987e389eaeb7254f8a80299'
  is: empty
  says: recovered signer 0x64b7e2076c47701df987e389eaeb7254f8a80299 has no code
  for:
  - evidence-1
- id: signer4-eoa
  code: '0x8254d14d8c8c82bf1f9be44881dd535488116605'
  is: empty
  says: recovered signer 0x8254d14d8c8c82bf1f9be44881dd535488116605 has no code
  for:
  - evidence-1
- id: signer5-eoa
  code: '0xee8d2ebabf049c419870270b409cb415777b3a18'
  is: empty
  says: recovered signer 0xee8d2ebabf049c419870270b409cb415777b3a18 has no code
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000fa3e-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-1 / action (not wrong, but weaker than the filed GnosisSafeL2 card 0x66264e76): the card
    cites 0xf44f...049d only as a success. It never tells the reader that this transaction would revert under EIP-8151.
    It should say: limit 154,551, 147,388 used; five cold recoveries add 15,500. The action could name the shortfall,
    as the filed card does.; If the notes say the transaction ''would need at least 162,888'', that is a true lower
    bound but not the real need. The 4,800 refund for clearing the'
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: SafeL2 1.5.0 (15 owners, threshold 6; no modules). Its execTransaction
    0xf44f...049d (MultiSend swapOwner + WETH deposit; safeTxGas/baseGas/gasPrice 0) recovered five owner signatures,
    all cold, plus the sender''s approved hash; limit 154,551, used 147,388, so +15,500 under EIP-8151 exceeds the
    limit and the whole tx reverts (a refuter''s state-override simulation reproduces success today and revert at
    139,051). The sending owner''s wallet sets the limit; no new signatures needed. LOW PQ-18, liveness, candidate
    (no replay). Action: re-estimate after activation; no figure (no more-gas run). Consistent with the filed GnosisSafeL2
    card 0x66264e76. Refuter agreed.'
related: []
---

## What happens

This Safe acts when six of its 15 owners sign, and recovers each ECDSA owner signature with ecrecover, given all gas. Under EIP-8151 each recovery costs more, so a transaction sent with a gas limit estimated before activation can run out of gas and revert as a whole.

## Evidence

- [This execTransaction](https://etherscan.io/tx/0xf44fd1902f6488f99b5e817b6b2e957e4f68479bae64f1b2c0bcbbd15e10049d) an owner sent, carrying five ECDSA owner signatures, succeeded.
- [execTransaction](https://etherscan.io/address/0xedd160febbd92e350d4d398fb636302fccd67c7e#code) recovers owner signatures with ecrecover; with safeTxGas and gasPrice 0 a failed inner call reverts it.

## Reviewer notes

### Mechanism

execTransaction (Safe.sol 1.5.0) bumps the nonce and calls checkSignatures (147): a v 1 signature counts for the sender (328), a v 27/28 one goes to ecrecover with all gas (336) and must recover an owner (338). With safeTxGas 0 the gas check asks for 3,000 (174); the inner call gets gasleft() - 2500 (180) and, with gasPrice 0, its failure reverts the transaction (184-190). Tx 0xf44f...049d (block 26,352,128), sent by owner 0x92d3...5491, delegatecalls MultiSend 0xa238...7761 (swapOwner on this Safe, then a 0.1 ETH WETH deposit) with safeTxGas, baseGas and gasPrice 0. It carries five v 27/28 signatures, recovering 0x098e...4258, 0x0a90...0d47, 0x64b7...0299, 0x8254...6605 and 0xee8d...3a18, and the sender's v 1. Gas limit 154,551, used 147,388: 7,163 spare. None of the five is the sender, the Safe or the block's fee recipient and the access list is empty, so each recovery is cold and costs 3,100 more under EIP-8151: 15,500. The transaction then needs at least 162,888 gas (refunds only lower the reported use), above its limit, so it reverts as a whole, nonce included.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the proxy delegates all gas (SafeProxy.sol 63), ecrecover gets all gas (336) and the safeTxGas check asks for 3,000 here (174); only the sender's limit is short.
- Ruled out: a lasting stop: the limit, 154,551, is not a round figure and sits 7,163 above use; a limit estimated after activation includes the new cost.
- Ruled out: a guard adding gas: the guard slot is zero at the block.
- Ruled out: the sender: 0x92d35563ea7a4da571cea4c15b59f8a9a0975491 is an owner, has nonce 188 and holds an EIP-7702 delegation; its approval is the approved-hash path, with no recovery.
- Ruled out: the 4337 path: this Safe has no module (its signed-4337-gas-limits row is not-affected); copy 0xa9b21f7ed4492bf35762d8419f1841fd017dfa3b's bundle fails at its paymaster's signed limit, carried by singletonpaymasterv7-77777777-signed-4337-gas-limits.
- Ruled out: copies: 928 addresses run this code; Safes get no per-copy rows, so this card stands for the family's sender limits.
- Ruled out: the owners' notice is the separate card safel2-0000fa3e-signed-shortcut-lost; not folded here.

### Questions

- No replay of 0xf44fd1902f6488f99b5e817b6b2e957e4f68479bae64f1b2c0bcbbd15e10049d exists; that it fails under EIP-8151 rests on arithmetic (limit 154,551, used 147,388, five cold recoveries at 3,100 more each = 15,500). A replay (today, eip8151, eip8151_more_gas) would confirm it and give the action's figure.
- Does the sender's wallet estimate execTransaction gas per transaction (so only limits estimated before activation and mined after it fail)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
