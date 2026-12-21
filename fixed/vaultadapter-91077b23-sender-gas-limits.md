---
id: vaultadapter-91077b23-sender-gas-limits
format: 2
title: VaultAdapter deposits fail on the operator's tight gas limits under EIP-8151
status: candidate
severity: LOW
justification: The operator's deposits leave too little gas for the dearer recovery; its sender can raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91077b23df5edd82868b08b3c959e884370b4553'
  name: VaultAdapter
  code: verified
  code_url: https://etherscan.io/address/0x9d5196e52c24ede64e80668d91d831b62e86df04#code
  proxy_of: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  copies: 2
  family: 8b130cfad271df1625bdf9d473406364
  upgradeable: 'yes'
  admin: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
value:
  usd: 543
  whose: operator
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Have the operator account that sends deposits re-estimate each deposit's gas limit under EIP-8151 before
  it goes live.
evidence_level: executed
checks:
- id: deposit
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  lines:
  - 100
  - 114
  has: function depositTo(AdapterDeposit memory adapterDeposit, bytes calldata signature) external onlyOperator
    {
  says: depositTo is operator-only and forwards the deposit to the DexVault
  for:
  - evidence-1
  - what
- id: only-op
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  lines:
  - 32
  - 36
  has: if (msg.sender != operator) {
  says: only the stored operator may send deposits
  for:
  - action
  - what
- id: verify
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  line: 238
  has: Signature.verifyAdapterDeposit(adapterDeposit, block.chainid, signature, engine);
  says: each deposit checks one signature of the engine key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/lib/utils/Signature.sol
  line: 220
  has: if (signer != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(messageHash), signature)) {
  says: the signature is recovered with OpenZeppelin ECDSA and compared with the engine
  for:
  - evidence-1
  - justification
  - what
- id: engine
  call: '0x91077b23df5edd82868b08b3c959e884370b4553'
  fn: engine()(address)
  is: '0x8af1e9ecaadf3e37cf56e04fce39a49378ee3e2d'
  says: the engine key is 0x8af1...3e2d
  for:
  - what
- id: operator
  call: '0x91077b23df5edd82868b08b3c959e884370b4553'
  fn: operator()(address)
  is: '0x81698d4be3c2cde0fbd2cc457ba1aa0d5df11ddd'
  says: the operator, the sender of the deposits, is 0x8169...1ddd
  for:
  - action
- id: tx-ok
  tx: '0x79c936fe99993fd90487776d5fc622b1f693f29983dfac750f81006458e5e4e2'
  to: '0x91077b23df5edd82868b08b3c959e884370b4553'
  ok: true
  says: the operator's deposit succeeded at block 26,358,985
  for:
  - evidence-2
  - justification
  - what
- id: replay-ok
  replay: '0x79c936fe99993fd90487776d5fc622b1f693f29983dfac750f81006458e5e4e2'
  run: today
  ok: true
  says: the replay succeeds under today's rules
  for:
  - evidence-2
- id: replay-fail
  replay: '0x79c936fe99993fd90487776d5fc622b1f693f29983dfac750f81006458e5e4e2'
  run: eip8151
  ok: false
  says: the same deposit reverts under EIP-8151 with its sender's gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-fee
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  line: 114
  has: 'IDexVault(dexVault).depositTo{value: fee}(adapterDeposit.receiver, depositData);'
  says: the DexVault fee of each deposit is paid from the adapter's ETH
  for:
  - whose
- id: src-withdraw
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  lines:
  - 75
  - 77
  has: function withdrawNativeToken(address payable to, uint256 amount) external onlyOwner {
  says: only the owner can take the ETH out
  for:
  - whose
- id: dexvault
  call: '0x91077b23df5edd82868b08b3c959e884370b4553'
  fn: dexVault()(address)
  is: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  says: the DexVault the adapter pays
  for:
  - whose
- id: fee-on
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: depositFeeEnabled()(bool)
  is: true
  says: deposit fees are charged, so the adapter's ETH pays them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-91077b23, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card shows ''whose funds not established''; set value.whose to operator: the 0.30
    ETH pays DexVault deposit fees on the operator''s deposits (VaultAdapter.sol line 114; depositFeeEnabled() true
    on 0x816f...67e9) and leaves only by the owner''s withdrawNativeToken (lines 75-77); add those checks for whose
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: VaultAdapter (2 addresses): the operator''s depositTo recovers the engine key (cold, +3,100) with
    no fixed gas; deposits found had limits 1,507-1,604 above the least that passes (author''s and refuter''s bisects);
    the replay reverts under EIP-8151; the held ETH pays the operator''s DexVault deposit fees (operator). LOW PQ-18,
    liveness, candidate (no more-gas run). Refuter''s whose fix applied by the reader with its checks; resubmitted
    ACCEPTED.'
related: []
---

## What happens

VaultAdapter forwards deposits to a DexVault when its operator sends them with the engine key's signature. The operator's deposits leave too little gas for the dearer recovery, so the one replayed fails under EIP-8151.

## Evidence

- [depositTo](https://etherscan.io/address/0x9d5196e52c24ede64e80668d91d831b62e86df04#code) checks the engine's signature with ECDSA, fixing no gas amount to the recovery.
- The operator's [last deposit found](https://etherscan.io/tx/0x79c936fe99993fd90487776d5fc622b1f693f29983dfac750f81006458e5e4e2) (2026-11-06) succeeds today and reverts under EIP-8151 at its own limit.

## Reviewer notes

### Mechanism

depositTo((uint8,address,uint128,bytes32,bytes32,uint256,address),bytes) (lines 100-118) is onlyOperator; _processDeposit (lines 214-261) calls Signature.verifyAdapterDeposit (line 238), which hashes the deposit with the chain id and requires ECDSA.recover(toEthSignedMessageHash(hash), signature) == engine (Signature.sol line 220). OpenZeppelin's recover calls the precompile with all available gas; no gas amount is fixed in the code. Then it approves the token and calls the DexVault's depositTo. The engine 0x8af1...3e2d is read from storage and not otherwise touched, so under EIP-8151 its recovery is cold: 6,100 gas instead of 3,000. The operator 0x8169...1ddd (an EOA, nonce 379) sends every deposit with a limit just above what passes today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount (PQ-14): the recovery is OpenZeppelin ECDSA.recover, a staticcall with no fixed gas amount; the replay's revert comes from the transaction's own limit.
- Ruled out: how many are tight: DepositFromCeffu logs from this address (both event versions), blocks 25,790,999-26,438,999 in 2,000-block ranges, give 19 deposits, all depositTo from the operator 0x8169...1ddd, value 0, one recovery each. Bisecting each with eth_call at the block before, same sender, calldata and value: limits are 1,507-1,604 above the least that passes (e.g. 0x79c9...e4e2: limit 691,847, least 690,243), below the 3,100 a cold recovery adds. Only 0x79c9...e4e2 has a replay. The first of the 19 is at block 26,266,685 (2026-10-25); 18 of them fall in blocks 26,266,685-26,277,768.
- Ruled out: signer migration: the engine 0x8af1...3e2d holds no code at the block (nonce 0); a key-rotation notice for it (setEngine by the owner Safe) would be a separate row.
- Ruled out: copies: the study counts 2 addresses on this code; this proxy is the one with value and use.

### Questions

- No eip8151_more_gas replay exists for 0x79c936fe...e4e2: does it succeed under EIP-8151 with 300,000 more gas? The claim that more gas fixes it rests on the code fixing no gas amount to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
