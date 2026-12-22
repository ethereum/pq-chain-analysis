---
id: lottesy10eth-162d558a-fixed-gas-recovery
format: 2
title: Lottery can never pay a winner once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: The randomness proof check gets a fixed 3,000 gas, so every drawing fails, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  name: Lottesy10eth
  code: verified
  code_url: https://etherscan.io/address/0x162d558ac8f3b8aba5f549066ac81df4ddc912a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call closeIt to stop ticket sales before EIP-8151 activates; the code cannot be changed to pay a winner.
evidence_level: source
checks:
- id: fixed-gas
  source: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  file: Lottesy10eth.sol
  line: 961
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile exactly 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bytes
  bytecode: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  has: 6001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - evidence-1
  - justification
- id: verify
  source: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  file: Lottesy10eth.sol
  lines:
  - 791
  - 795
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: verifySig accepts a proof signature only when the recovered address matches the key
  for:
  - justification
  - what
- id: callback
  source: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  file: Lottesy10eth.sol
  line: 1053
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) throw;
  says: __callback throws unless the oracle's proof verifies
  for:
  - evidence-2
  - justification
  - what
- id: prize
  source: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  file: Lottesy10eth.sol
  line: 1058
  has: theWinner.transfer (10 ether);
  says: the callback pays 10 ETH to the drawn winner
  for:
  - evidence-2
  - what
  - whose
- id: sales
  source: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  file: Lottesy10eth.sol
  lines:
  - 1033
  - 1038
  has: chancesBought = (msg.value / 0.01 ether);
  says: buyers pay 0.01 ETH per chance and are recorded as chance owners
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: open
  storage: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  slot: '0x6'
  is: '0x0000000000000000000000011ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  says: 'isClosed is false (byte 22 of slot 6 is zero) and previousDrawingClosed is true: sales are open'
  for:
  - action
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  is: '0'
  says: the lottery holds no ETH at the block
  for:
  - what
- id: close
  source: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  file: Lottesy10eth.sol
  lines:
  - 1090
  - 1092
  has: isClosed = true;
  says: closeIt, callable by the owner, stops ticket sales
  for:
  - action
- id: owner
  storage: '0x162d558ac8f3b8aba5f549066ac81df4ddc912a2'
  slot: '0x5'
  is: '0x0000000000000000000000001afe87a58189ea9e957df44db7a3e0b74c3b83ad'
  says: the owner is 0x1afe…83ad
  for:
  - action
- id: owner-live
  nonce: '0x1afe87a58189ea9e957df44db7a3e0b74c3b83ad'
  is: 4
  says: the owner is an account that has sent transactions
  for:
  - action
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other Oraclize sender's count in August 2021
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-162d558a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Lottesy10eth copy (verified): its Oraclize proof check recovers with a constant 3,000 gas and
    the failure is not handled, so under EIP-8151 every __callback reverts before the payout; no upgrade path. PQ-14
    CRITICAL, re-rated from MEDIUM. Sales open, 0 ETH; the live owner''s emergencyWithdrawal can move any balance,
    so impact liveness; the connector has no callback sender now but its admin can add one (dormant). Refuter agreed;
    no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas claim settled: safer_ecrecover calls 0x01 with literal 3000 (line 961, bytecode 610bb8f1); verifySig ignores sigok so __callback throws before paying; no proxy/upgrade changes it"
  claims: "de3cb1b88657197ce871013da46f0a8b79ff850564966489a977e9afbcff0149"
related: []
---

## What happens

This lottery sells chances at 0.01 ETH and pays 10 ETH to a winner drawn by an oracle. It checks the oracle's proof with a fixed 3,000 gas, which fails under EIP-8151, so the payout reverts. Sales are open and it holds no ETH; the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x162d558ac8f3b8aba5f549066ac81df4ddc912a2#code) calls the signature check with exactly 3,000 gas.
- [__callback](https://etherscan.io/address/0x162d558ac8f3b8aba5f549066ac81df4ddc912a2#code) throws unless the proof verifies, before it pays the winner 10 ETH.

## Reviewer notes

### Mechanism

The fallback function (lines 1033-1048) sells chances at 0.01 ETH and, at 1,100 chances, asks Oraclize for a random number with a Ledger proof. __callback (lines 1051-1066) requires the sender to be the oracle's callback address and oraclize_randomDS_proofVerify__returnCode to return 0, then pays 10 ETH to the winner and the rest to the owner. The proof check verifies two DER signatures with verifySig (lines 771-797), which calls safer_ecrecover (lines 941-966): CALL to 0x01 with a literal 3,000 gas (bytecode PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails; verifySig ignores the success flag and compares the unwritten output buffer (the hash) with the key's address, which does not match, so the proof fails and __callback throws. The contract has no proxy slot, no DELEGATECALL and no upgrade function; owner is a constant (slot 5). Owner functions: emergencyWithdrawal sends the whole balance to the owner, addSomeGas raises the callback gas, closeIt stops sales, emergencyDrawingReset re-queries the oracle. None changes the 3,000 gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a handled failure: verifySig ignores the success flag and compares the output buffer, which keeps the input hash on failure, with the key's address (lines 791-795); no match, so the proof fails.
- Ruled out: an update path: the EIP-1967 slot is empty and upgradeTo is absent; the owner's functions (lines 1082-1100) cannot change the gas.
- Ruled out: a path closed for good: sales are open (isClosed false in slot 6) and the owner EOA is live (nonce 4). The Oraclize connector 0x3dbd…fcf6 reports cbAddress() zero at the block, but it has addCbAddress and changeAdmin, so its admin could set a sender again; not settled who that admin is.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
