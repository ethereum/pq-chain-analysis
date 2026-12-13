---
id: lottesy10eth-7909f0b4-fixed-gas-recovery
format: 2
title: Lottesy10eth's lottery draw can never finish once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed and the code cannot change, so every draw fails for good once EIP-8151 is
  live.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  name: Lottesy10eth
  code: verified
  code_url: https://etherscan.io/address/0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Close the lottery with closeIt and withdraw any balance before EIP-8151; its proof check cannot be changed.
evidence_level: source
checks:
- id: gas
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  line: 961
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  line: 792
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: ledger
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  lines:
  - 1036
  - 1043
  has: oraclize_setProof(proofType_Ledger);
  says: every ticket purchase asks for a Ledger-proof random number
  for:
  - what
- id: fail
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  lines:
  - 1049
  - 1051
  has: proofVerifyFailed = true;
  says: a failed proof makes the callback revert
  for:
  - evidence-2
  - what
- id: payout
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  lines:
  - 1062
  - 1064
  has: drawingNo++; //next drawing begins
  says: only a verified callback pays out and ends the draw
  for:
  - evidence-2
  - what
  - whose
- id: withdraw
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  lines:
  - 1082
  - 1083
  has: LottesyAddress.transfer (this.balance);
  says: emergencyWithdrawal (owner only) sends the whole balance to the owner
  for:
  - action
  - what
  - whose
- id: close
  source: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  file: Lottesy10eth.sol
  lines:
  - 1090
  - 1091
  has: isClosed = true;
  says: closeIt (owner only) stops ticket sales
  for:
  - action
- id: withdrawowner
  call: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  from: '0x1ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  data: '0x5b0a3843'
  is: 0x
  says: the owner can call emergencyWithdrawal at the block
  for:
  - action
  - what
- id: closeowner
  call: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  from: '0x1ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  data: '0x773984dd'
  is: 0x
  says: the owner can call closeIt at the block
  for:
  - action
- id: ownercode
  code: '0x1ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x1ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  is: 102
  says: the owner has sent transactions
  for:
  - action
- id: noproxy
  storage: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: noupgrade
  selector: '0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not registered at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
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
- who: r-7909f0b4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Lottesy10eth (verified): checks Provable''s Ledger proof with an ecrecover call given a constant
    3,000 gas, so every proof fails under EIP-8151 and no draw finishes; not a proxy, no upgrade function. PQ-14
    CRITICAL, re-rated from MEDIUM; impact liveness (0 ETH; the hard-coded live owner can call closeIt and emergencyWithdrawal).
    whose left empty. Dormant: Provable''s known senders are not registered at the block but the connector admin
    can register one. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: call(3000,1,...) confirmed in source (Lottesy10eth.sol:961) and bytecode; __callback throws on failed proof and only a verified callback settles; no proxy, upgrade or setter can change it"
  claims: "874eda70987b1f315ec34f58f8dbafa23d3b619d63fce0a7885046bc95e109a0"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=mixed holds: only a verified callback pays out and ends the draw, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "162f5a24606c81120fae7bf4764e2d8dd381f484c0fe7502e1a149f386f77fe8"
related: []
---

## What happens

Lottesy10eth draws with a Provable random number whose Ledger proof it checks with a fixed 3,000-gas ecrecover. Under EIP-8151 every proof fails, so no draw ends; the owner can still withdraw the balance. Provable's known callback senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x7909f0b4a0c25f126f85e010aa573c64e5e2ebf9#code) reverts when the proof check fails, so the draw is never settled.

## Reviewer notes

### Mechanism

The payable fallback (ifNotClosed) asks Provable for a Ledger-proof random number (oraclize_setProof(proofType_Ledger), oraclize_newRandomDSQuery); emergencyDrawingReset (owner) asks again the same way. __callback runs oraclize_randomDS_proofVerify__returnCode; verifySig recovers the session and Ledger signatures through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas, and compares the result with the expected key. Under EIP-8151 a recovery costs more than 3,000 gas, the call fails, the comparison fails, and __callback sets proofVerifyFailed and reverts, so drawingNo never advances and nothing is paid out by the callback. The contract is no proxy and has no upgrade function; no function sets the proof type to anything but Ledger or changes the gas. The owner, LottesyAddress, is set at declaration and no function writes it; it is an account with no code that has sent 102 transactions. It can call closeIt and emergencyWithdrawal (simulated at the block), which sends the whole balance to it. At the block the lottery is open (isClosed false), drawingNo is 3, the last draw is closed and the address holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path (LOW): the EIP-1967 slot is empty, upgradeTo is absent, and no function changes the proof type or the 3,000 gas.
- Ruled out: locked funds: emergencyWithdrawal lets the live owner take the whole balance, and the address holds 0 ETH at the block.
- Ruled out: the callback path closed for good: Provable's connector admin, an account with no code, can still register a callback sender with addCbAddress.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to mixed and backed by the draw's payout line and the owner's emergency withdrawal (task #2225).
