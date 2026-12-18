---
id: etherflip-e5a04d98-fixed-gas-recovery
format: 2
title: EtherFlip's fixed 3,000-gas recovery means no flip can pay out after EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, and the contract has no proxy
  or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  name: EtherFlip
  code: verified
  code_url: https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 1359029
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Close betting with updateMaxMinComparables (a maximum below the minimum) before EIP-8151 activates, since
  after it no flip can pay out.
evidence_level: source
checks:
- id: gas
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 985
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 815
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the key's address
  for:
  - what
- id: cb
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1052
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only the oracle's callback address runs the callback
  for:
  - what
- id: fail
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1141
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0 || _proof.length == 0) {
  says: a failed proof takes the first branch
  for:
  - evidence-2
  - what
- id: refund
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1144
  has: playerAddress[_queryId].transfer(amount);
  says: the failed-proof branch refunds the bet
  for:
  - evidence-2
  - what
- id: pay
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1154
  has: playerAddress[_queryId].transfer((amount - oraclizeFee - eFee) * 2);
  says: a win is paid only in the passed-proof branch
  for:
  - evidence-2
  - what
- id: betcheck
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1128
  has: if (msg.value > maxBet || msg.value < minBet) throw;
  says: a bet outside the limits is refused
  for:
  - action
- id: setmax
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  lines:
  - 1187
  - 1189
  has: maxBet = updatedMaxBet * 1 wei;
  says: the owner sets the bet limits
  for:
  - action
- id: refundtx
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  lines:
  - 1206
  - 1207
  has: outboundAddress.transfer(amount);
  says: refundTransfer sends any amount of ETH, owner only
  for:
  - evidence-3
  - what
- id: ownermod
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1047
  has: if (msg.sender != owner) throw;
  says: owner-only functions check the caller against owner, no signature
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: 228
  says: the owner has sent 228 transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  is: '753107637452335750807'
  says: the contract holds 753.1 ETH
  for:
  - what
- id: bal-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  is: '752677806969719758607'
  at: 15258748
  says: 752.68 ETH just after the last recovery
  for:
  - notes
- id: no-proxy
  storage: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: second sender in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: second sender in January 2022
  for:
  - what
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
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
  says: Provable's historical callback sender is not a registered callback address at the block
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
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-e5a04d98, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlip: a flip pays only if Provable''s proof recovers with a fixed 3,000 gas; no proxy or
    upgrade, so every proof fails under EIP-8151 and bets are refunded; the owner can still move its 753 ETH. Provable''s
    two known senders are silent since early 2022 and unregistered (dormant; its admin can register one). Re-rated
    MEDIUM to CRITICAL by the PQ-14 rule (no update path, whatever it holds). Refuter agreed with no objection.'
related: []
---

## What happens

EtherFlip pays a flip only if Provable's proof recovers with a fixed 3,000 gas. Under EIP-8151 every proof fails and each bet is refunded; the owner can still move its 753 ETH. Provable's two known callback senders, silent since early 2022, are unregistered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) refunds the bet when the proof fails; only a passed proof pays a win.
- [refundTransfer](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) lets the owner, an account with no code, send any amount of ETH without a signature.

## Reviewer notes

### Mechanism

A bet is plain ETH sent to the fallback (line 1126), which asks Provable for a random number with a Ledger proof. __callback (line 1139) accepts only the oracle's callback address (line 1052) and runs oraclize_randomDS_proofVerify__returnCode (line 1141). That proof check verifies the session, app and Ledger signatures through verifySig (line 815 compares the recovered address with the key's address), which calls safer_ecrecover: call(3000, 1, ...) at line 985, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so every proof fails, the callback takes the refund branch (line 1144) and the win branch (line 1154 and the token rewards) is never reached. Nothing is locked: refundTransfer (lines 1206-1207, owner only) sends any amount of ETH, and walletSend any token, without a signature; the owner is an account with no code (nonce 228). The contract is no proxy and the gas is a literal; updateGameSpecifics sets only the oracle's callback gas and fees.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo, and the 3,000 is a literal in safer_ecrecover; updateGameSpecifics sets only callbackGas and fees.
- Ruled out: funds locked: the refund branch returns each bet, and the owner's refundTransfer and walletSend move the ETH and tokens without a signature.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so this card covers it.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.

### Questions

- Whose is the 753 ETH: the balance grew from 752.68 ETH at block 15,258,748 (the day after the last recovery) to 753.11 ETH at the block, and bets emit no event. Which non-owner ETH transfers to 0xe5a04d98538231b0fab9aba60cd73ce4ff3039df after the last __callback (block 15,258,747) got no callback, and what do they total? Those are players' pending bets; the rest is the house bankroll.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
