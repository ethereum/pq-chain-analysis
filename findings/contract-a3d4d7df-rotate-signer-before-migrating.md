---
id: contract-a3d4d7df-rotate-signer-before-migrating
format: 2
title: "Option traders' margin locks for good if the settling key takes real code"
status: confirmed
severity: CRITICAL
justification: "Only one stored key's signature settles an option and frees traders' margin, and nothing can replace it."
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
impact: funds-locked
unfixed: third-party
action: "Tell traders to close their positions, and move new options to a contract whose settling key can be replaced."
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
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: expire (Etheropt.sol:160) settles only on ecrecover equal to the stored ethAddr, addOptionChain reuses only settled or empty slots, and withdrawFunds keeps open margin."
  claims: "896b8d9575f8faa13ded0609784987a7e6579688d96836ad4d96a468aa3614cd"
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
  - notes
- id: chain0-signer
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fba'
  is: '0x0000000000000000000000006fde387af081c37d9ffa762b49d340e6ae213395'
  says: option chain 0 stores 0x6fde387a as its signer
  for:
  - what
- id: chain0-options
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fbc'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: option chain 0 has ten options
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
  - notes
- id: order-tx
  tx: '0x4f7a1641fffa2b969d9c1f467d720544c82128bb0d1f4a40a6b2b2fa1af7d009'
  to: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  ok: true
  says: an orderMatch call succeeded and recovered the order signer
  for:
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
- id: withdraw-src
  source: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  file: Etheropt.sol
  line: 68
  has: "if (int(amount)<=getFunds(msg.sender, true) && int(amount)>0) {"
  says: a withdrawal pays only the funds that open positions can't lose
  for: [what, evidence-2, justification]
- id: no-overwrite
  source: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  file: Etheropt.sol
  line: 216
  has: "if (optionChains[i].expired==true || optionChains[i].numPositions==0 || optionChains[i].numOptions==0) {"
  says: a new chain takes a slot only from a chain that is settled or has no positions or options
  for: [what, evidence-3, justification, action]
- id: margin-eth
  source: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  file: Etheropt.sol
  line: 57
  has: "accounts[accountIDs[msg.sender]].capital += int(msg.value);"
  says: margin is ETH sent to addFunds
  for: [what]
- id: margin-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/f78538d296d0acbc2a90ee9254adb9b41c46430a/etheropt-margin/README.md'
  says: "a run at the block: only the stored key's signature or a trade another user signs frees the margin"
  for: [what, justification, notes]
- id: impl-slot
  storage: '0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - what
  - notes
- id: no-owner
  selector: "0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26"]
  is: "34"
  says: "the contract holds 34 wei at the block"
  for: [notes]
---

## What happens

Traders deposit ETH here as margin for options. Only a signature from the key stored with an option chain settles their positions and frees that margin. If the key's account takes real code, it locks for good, unless the other side agrees to a closing trade. Nothing can replace the key.

## Evidence

- [expire](https://etherscan.io/address/0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26#code) (line 160) settles positions only when ECDSA recovers the chain's stored address; anyone can send it.
- [withdrawFunds](https://etherscan.io/address/0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26#code) (line 68) pays out only what open positions can't lose, so their margin stays until they are settled.
- [addOptionChain](https://etherscan.io/address/0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26#code) (line 216) can't overwrite a chain with open positions; no other function writes the stored address.

## Reviewer notes

### Mechanism

An options market, verified as Etheropt; not upgradeable. addFunds (55-64) credits ETH, the only margin it takes; there is no token path. orderMatch (247-264) opens positions between the caller and the signer of an order. getFunds (75-85) lowers a user's available funds by the most its unsettled positions can lose, and withdrawFunds (66-73) pays only what is available. expire (158-184) credits each account's result and marks its position settled, but only when ecrecover returns ethAddr, the address stored with the chain. addOptionChain (210-238) is the only function that writes ethAddr, and it reuses a slot only when that chain is settled, empty or without positions. No owner, admin, deadline or refund exists.

Under EIP-8151 a key whose account has real code recovers nothing, so expire does nothing. Anyone sends expire with the key's signature; traders can't make that key vouch: unfixed third-party (patterns.md PQ-17). The one other way out is an opposite trade, which needs another user's consent, so it can't be counted on.

Run at the block with two test users who deposit 10 ETH each and trade one option of chain 0: 6 ETH stay available. An expire signed by another key changes nothing, and a withdrawal of 10 pays nothing. Signed by the stored key (a test key in its slot), it frees the margin less the loss. An opposite trade frees it too.

CRITICAL: users' margin locks with no update path (AGENTS.md, the protocol-change table). What the contract holds doesn't change the rating: 34 wei at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9,015 bytes; not a proxy; no DELEGATECALL and no upgrade selector; verified since the first reading.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty, and no upgradeTo or upgradeToAndCall selector is present.
- Ruled out: a setter for an existing chain's stored signer: addOptionChain writes field 5 only when it adds a new chain; no other function writes it.
- Live path: chain 0 is not settled (its flag is 0), and its stored signer 0x6fde387a and chain 1's 0xa2b1875b are accounts without code.
- Ruled out: another exit for the trader alone: withdrawFunds is the only function that sends ETH, and no function settles a position without the signature.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: action named in no-upgrade and no-upgrade2: with no upgrade path, replacing the chain is the only way to change the stored address.
- 2026-12-28: re-read for #6132: no function changes the signer of a listed option chain, and nothing upgrades the code. Moved from `fixed/` to `triage/`, INFORMATIONAL to CRITICAL: traders' margin locks with no update path (the protocol-change table).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
