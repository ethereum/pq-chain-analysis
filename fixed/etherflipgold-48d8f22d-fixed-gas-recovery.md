---
id: etherflipgold-48d8f22d-fixed-gas-recovery
format: 2
title: EtherFlipGold's fixed 3,000-gas recovery stops every payout after EIP-8151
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
  address: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  name: EtherFlipGold
  code: verified
  code_url: https://etherscan.io/address/0x48d8f22d45e40f34cb7c10799f31246f134e9b7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 29148
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Close betting with updateMaxMinComparables (a maximum below the minimum) before EIP-8151 activates, since
  after it no flip can pay out.
evidence_level: source
checks:
- id: gas
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 985
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the key's address
  line: 815
  for:
  - what
- id: netres
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: OAR = OraclizeAddrResolverI(0x1d3B2638a7cC9f2CB3D298A3DA7a90B67E5506ed);
  says: on mainnet the contract asks Provable's resolver 0x1d3b...06ed for the connector
  line: 84
  for:
  - what
- id: cb
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only the oracle's callback address runs the callback
  line: 1052
  for:
  - what
- id: fail
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0 || _proof.length == 0) {
  says: a failed proof takes the first branch
  line: 1109
  for:
  - evidence-2
  - what
- id: refund
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: playerAddress[_queryId].transfer(amount);
  says: the failed-proof branch refunds the bet
  line: 1112
  for:
  - evidence-2
  - what
- id: pay
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: playerAddress[_queryId].transfer(amount * multiplier);
  says: a win is paid only in the passed-proof branch
  line: 1120
  for:
  - evidence-2
  - what
- id: betcheck
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: if (msg.value > maxBet || msg.value < minBet) throw;
  says: a bet outside the limits is refused
  line: 1096
  for:
  - action
- id: setmax
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: maxBet = updatedMaxBet * 1 wei;
  says: the owner sets the bet limits
  lines:
  - 1140
  - 1142
  for:
  - action
- id: refundtx
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: outboundAddress.transfer(amount);
  says: refundTransfer sends any amount of ETH, owner only
  lines:
  - 1155
  - 1156
  for:
  - evidence-3
  - what
- id: walletsend
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: chosenToken.transfer(outboundAddress, amount);
  says: walletSend sends any token, owner only
  lines:
  - 1159
  - 1161
  for:
  - evidence-3
  - what
- id: ownermod
  source: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  file: EtherFlipGold.sol
  has: if (msg.sender != owner) throw;
  says: owner-only functions check the caller against owner, no signature
  line: 1047
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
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
  - '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  is: '16152283870880860399'
  says: the contract holds 16.15 ETH
  for:
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  is: '25846348691838239605263'
  says: the contract holds 25,846 MANA, its reward token
  for:
  - what
- id: omg
  call: '0xd26114cd6ee289accf82350c8d8487fedb8a0c07'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  is: '1838130650000000000'
  says: the contract holds 1.84 OMG, its bonus token
  for:
  - what
- id: no-proxy
  storage: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: gasbytes
  bytecode: '0x48d8f22d45e40f34cb7c10799f31246f134e9b7f'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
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
  rating: HIGH
reviews:
- who: r-48d8f22d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlipGold: every flip''s Oraclize proof recovers with a fixed 3,000 gas; no update path;
    bets are refunded and the owner still moves the ETH and tokens. Provable''s two known senders are silent since
    early 2022 and unregistered (dormant; its admin can register one). Re-rated MEDIUM to CRITICAL by the PQ-14
    rule. Refuter agreed.'
related: []
---

## What happens

EtherFlipGold pays a flip only if Provable's proof recovers with 3,000 gas. Under EIP-8151 every proof fails and each bet is refunded; the owner can still move its 16.15 ETH and tokens. Provable's two known callback senders, silent since early 2022, are not registered; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x48d8f22d45e40f34cb7c10799f31246f134e9b7f#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x48d8f22d45e40f34cb7c10799f31246f134e9b7f#code) refunds the bet when the proof fails; only a passed proof pays a win.
- [refundTransfer and walletSend](https://etherscan.io/address/0x48d8f22d45e40f34cb7c10799f31246f134e9b7f#code) let the owner, an account with no code, move any ETH or token without a signature.

## Reviewer notes

### Mechanism

A bet is plain ETH sent to the fallback (line 1094), which asks Provable for a random number with a Ledger proof. __callback (line 1107) accepts only the oracle's callback address (line 1052) and runs oraclize_randomDS_proofVerify__returnCode (line 1109). That proof check verifies the session, app and Ledger signatures through verifySig (line 815 compares the recovered address with the key's address), which calls safer_ecrecover: call(3000, 1, ...) at line 985, a constant 3,000 gas (one CALL site in the runtime). Under EIP-8151 a recovery costs up to 6,100 gas, so every proof fails, the callback takes the refund branch (line 1112) and the win branch (line 1120 and the MANA, bonus and sponsored token rewards) is never reached. Nothing is locked: refundTransfer (lines 1155-1156) and walletSend (lines 1159-1161), owner only by caller check (line 1047), move any ETH or token. The owner 0x165c...82fa has no code and has sent 228 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo, and the 3,000 is a literal in safer_ecrecover; updateGameSpecifics sets only callbackGas and the multiplier.
- Ruled out: funds locked: the refund branch returns each bet, and the owner's refundTransfer and walletSend move the ETH and tokens without a signature.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so this card covers it.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.

### Questions

- Whose is the 16.15 ETH: bets emit no event. Which non-owner ETH transfers to 0x48d8f22d45e40f34cb7c10799f31246f134e9b7f after the last __callback (last recovery near block 7,050,571) got no callback, and what do they total? Those are players' pending bets; the rest is the house bankroll.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
