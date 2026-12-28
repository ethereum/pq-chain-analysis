---
id: contract-a3d4d7df-rotate-signer-before-migrating
format: 2
title: Option chains cannot expire if their stored signer takes real code
status: candidate
severity: INFORMATIONAL
justification: The option chain's stored signer must rotate before its account takes real code; no function replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26"
  name: Etheropt
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Replace the option chain before its stored signer's account takes real code; no function changes the stored address.
evidence_level: source
sources:
- who: "skylenet:T-01a29634-496c-75e5-a034-31ba47e729d3, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, glm"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: expire compares ecrecover with the stored chain signer; both stored signers are live EOAs; no upgrade path or setter."
  claims: "c203971e8f4788277b2ba194c7d7dbc5add27302eb3135c4b6199d66325114cf"
- who: "parithosh:01a25f3a-cd7a, glm"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: expire compares ecrecover with the stored chain signer; both stored signers are live EOAs; no upgrade path or setter."
  claims: "e8381037d26612f41e528b1b482dd15ba14c36d23718d4acc52d8cb347750f17"
related: []
checks:
- id: expire-sel
  selector: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: expire(uint256,uint256,uint8,bytes32,bytes32,bytes32)
  says: the code has expire
  for:
  - what
- id: order-match-sel
  selector: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: orderMatch(uint256,uint256,uint256,int256,uint256,uint256,address,uint8,bytes32,bytes32,int256)
  says: the code has orderMatch
  for:
  - evidence-2
  - notes
- id: expire-recover
  bytecode: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  has: '604080822081516005820154600492909201548152602081810189905283519182900384018220825260ff8c16828201528184018b9052606082018a90529251600160a060020a039290921692600192608083810193829003018187866161da5a03f11561000257505060405151600160a060020a031614'
  says: expire loads the option chain's stored address and requires ecrecover to equal it
  for:
  - what
  - evidence-1
  - justification
- id: order-match-recover
  bytecode: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  has: '600160a060020a038a169360019360808181019492939183900301908290866161da5a03f11561000257505060405151600160a060020a031614'
  says: orderMatch recovers the signer with ecrecover and compares it with the address named in the call
  for:
  - evidence-2
  - notes
- id: chain0-signer
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fba'
  is: '0x0000000000000000000000006fde387af081c37d9ffa762b49d340e6ae213395'
  says: option chain 0 stores 0x6fde387a as its signer
  for:
  - what
  - evidence-3
- id: chain0-id
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fbc'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: option chain 0 has id 10
  for:
  - notes
- id: chain0-expired
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fbd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: option chain 0 is not expired
  for:
  - what
  - notes
- id: chain1-signer
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e82'
  is: '0x000000000000000000000000a2b1875bbdf7d0e3599533b9fb1f74b642778bc2'
  says: option chain 1 stores the market maker 0xa2b1875b as its signer
  for:
  - notes
- id: signer-code
  code: '0x6fde387af081c37d9ffa762b49d340e6ae213395'
  is: empty
  says: option chain 0's stored signer has no code
  for:
  - what
  - evidence-3
- id: signer-nonce
  nonce: '0x6fde387af081c37d9ffa762b49d340e6ae213395'
  is: 0
  says: option chain 0's stored signer has never sent a transaction
  for:
  - notes
- id: marketmaker-code
  code: '0xa2b1875bbdf7d0e3599533b9fb1f74b642778bc2'
  is: empty
  says: option chain 1's stored signer has no code
  for:
  - notes
- id: num-market-makers
  call: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: numMarketMakers()(uint256)
  is: 1
  says: the market has one market maker
  for:
  - what
- id: num-accounts
  call: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: numAccounts()(uint256)
  is: 23
  says: the market has 23 accounts
  for:
  - what
- id: account23
  call: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: getAccountID(address)(uint256)
  args: ['0x35eaa759b7584f7f8ce049e4efe9f109da6db660']
  is: 23
  says: the order signer in the sample transaction is a registered account
  for:
  - evidence-2
  - notes
- id: order-tx
  tx: '0x4f7a1641fffa2b969d9c1f467d720544c82128bb0d1f4a40a6b2b2fa1af7d009'
  to: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  ok: true
  says: an orderMatch call succeeded and recovered the order signer
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - what
  - notes
  - action
- id: no-upgrade2
  selector: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrade-and-call function
  for:
  - what
  - notes
  - action
- id: expire-src
  source: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  file: Etheropt.sol
  line: 160
  has: if (ecrecover(sha3(optionChains[optionChainID].factHash, value), v, r, s) == optionChains[optionChainID].ethAddr) {
  says: expire settles a chain only on a signature that recovers to its stored address, whoever sends it
  for:
  - what
  - evidence-1
  - justification
- id: available-src
  source: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  file: Etheropt.sol
  line: 80
  has: return accounts[accountIDs[user]].capital + getMaxLossAfterTrade(user, 0, 0, 0, 0);
  says: a user can withdraw only the funds its open positions can't lose
  for:
  - notes
- id: impl-slot
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - what
  - notes
---

## What happens

An options market. expire checks a signature against the address stored in the option chain; if that signer's account takes real code, the signature stops recovering and the chain cannot be expired. The contract is not upgradeable and no function changes an existing chain's stored address.

## Evidence

- [Contract](https://etherscan.io/address/0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26#code) recovers the signer with ecrecover in expire and requires it to equal the option chain's stored address.
- [Transaction](https://etherscan.io/tx/0x4f7a1641fffa2b969d9c1f467d720544c82128bb0d1f4a40a6b2b2fa1af7d009) called orderMatch directly and recovered the order signer named in the call.
- [Option chain](https://etherscan.io/address/0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26#code) stores its ETH/USD signer and is not yet expired.

## Reviewer notes

### Mechanism

This contract is an options market (2018, 9,015 bytes; first read from bytecode, now verified as Etheropt). expire(uint256,uint256,uint8,bytes32,bytes32,bytes32) (selector 0x03cf4fd6) reads optionChains[arg1] (mapping at slot 0, key keccak256(arg1, 0)): it requires field8 & 0xff == 0 (not expired) and field7 == arg0, then builds a digest over field4 and arg5, recovers the signer with ecrecover and requires it to equal field5 (the stored address), then marks the chain expired. The ETH/USD chain (id 0) stores 0x6fde387a in field 5, field7 = 10 and field8 = 0; chain 1 stores the market maker 0xa2b1875b in field 5 and field8 = 0. addOptionChain (0x7d380265) is the only function that writes field 5, when it adds a new chain; no function changes field 5 of an existing chain, and the contract has no DELEGATECALL or upgrade selector. Under EIP-8151 the recovery returns no address for an account with real code, so the stored signer's expire signature stops recovering and the chain cannot be expired; the stored signer can vouch in the transaction that calls expire (the amended text), and the holder can avoid migrating first. The contract also checks an order signature in orderMatch (selector 0x6b1cb549) against the address named in the call (arg6): the sample transaction is such a call, and changing arg6 makes the call a no-op (no state change). That is a separate signed path (PQ-16);

### Checks

- Header facts: this address alone, at block 26,438,999; 9,015 bytes; not a proxy; no DELEGATECALL and no upgrade selector; verified since the first reading.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty, and no upgradeTo or upgradeToAndCall selector is present.
- Ruled out: a setter for an existing chain's stored signer: addOptionChain writes field 5 only when it adds a new chain; no other function writes it.
- Live path: the ETH/USD chain is not expired (field8 = 0), its field7 is 10, and its stored signer 0x6fde387a is an EOA with no code and nonce 0; chain 1's stored signer 0xa2b1875b is also an EOA.
- The sample orderMatch transaction changed storage at the pre-transaction state; changing the signer address named in the call to another address makes the call change nothing (the signature check fails and the function returns without reverting).

### Questions

- Should this be rated for money deposited later? A user's margin behind an open position is freed only when expire settles the chain (withdrawFunds pays out only what open positions can't lose), and anyone can send expire. The contract holds no ETH at the block.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: action named in no-upgrade and no-upgrade2: with no upgrade path, replacing the chain is the only way to change the stored address.
- 2026-12-28: re-read for #6132: no function changes the signer of a listed option chain, and nothing upgrades the code. Moved from `fixed/` to `triage/`.
