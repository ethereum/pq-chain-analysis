---
id: bridge-5e4861a8-signature-rechecked
format: 2
title: Fraud challenges against a Bridge wallet fail once its account takes real code
status: confirmed
severity: LOW
justification: A wallet whose address takes real code escapes fraud proofs; a live timelock can upgrade the check.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e4861a80b55f035d899f66772117f00fa0e8e7b'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xff889b9c66c41ec7943acd362177c381995a95a7#code
  proxy_of: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x16a76d3cd3c1e3ce843c6680d6b37e9116b5c706'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before reopening fraud challenges, upgrade the check so a wallet's signature still verifies if its account
  has real code.
evidence_level: source
checks:
- id: submit
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/Fraud.sol
  lines:
  - 151
  - 160
  has: CheckBitcoinSigs.checkSig(
  says: a fraud challenge requires the wallet's signature to check against its public key
  for:
  - evidence-1
  - justification
  - what
- id: checksig
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: node_modules/@keep-network/bitcoin-spv-sol/contracts/CheckBitcoinSigs.sol
  lines:
  - 66
  - 69
  has: address _actual = ecrecover(_digest, _v, _r, _s);
  says: checkSig compares ecrecover's result with the address of the public key, nothing else
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/Bridge.sol
  lines:
  - 1152
  - 1158
  has: self.submitFraudChallenge(walletPublicKey, preimageSha256, signature);
  says: the Bridge's external submitFraudChallenge has no modifier and calls the Fraud library
  for:
  - what
- id: lib
  bytecode: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  has: 51bbef1c7cc3a1d3bc5e64ce6c3ba6e66fba3559
  says: the implementation links the Fraud library 0x51bbef1c
  for:
  - what
- id: timeout
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/Fraud.sol
  lines:
  - 382
  - 434
  has: self.notifyWalletFraudChallengeDefeatTimeout(
  says: an undefeated challenge leads to the wallet's punishment
  for:
  - what
- id: slash
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/Wallets.sol
  lines:
  - 551
  - 559
  has: terminateWallet(self, walletPubKeyHash);
  says: the timeout seizes the members' stake and terminates the wallet
  for:
  - what
- id: deposit
  call: '0x5e4861a80b55f035d899f66772117f00fa0e8e7b'
  fn: fraudParameters()(uint96,uint32,uint96,uint32)
  is:
  - 79228162514264337593543950335
  - 4294967295
  - 0
  - 0
  says: challenge deposit 2^96-1 wei, defeat timeout 2^32-1 s, slashing 0, reward multiplier 0
  for:
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/BridgeState.sol
  lines:
  - 809
  - 829
  has: self.fraudChallengeDepositAmount = _fraudChallengeDepositAmount;
  says: governance can set the fraud parameters again
  for:
  - action
  - what
- id: govowner
  call: '0x5e4861a80b55f035d899f66772117f00fa0e8e7b'
  fn: governance()(address)
  is: '0xcbcfa3eb5e067173b262ace62f9dd87f1d2cc0cf'
  says: the Bridge's governance is the BridgeGovernance contract
  for:
  - action
  - what
- id: govsafe
  call: '0xcbcfa3eb5e067173b262ace62f9dd87f1d2cc0cf'
  fn: owner()(address)
  is: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  says: BridgeGovernance is owned by the council Safe
  for:
  - what
- id: govsel
  selector: '0xcbcfa3eb5e067173b262ace62f9dd87f1d2cc0cf'
  fn: beginFraudChallengeDepositAmountUpdate(uint96)
  says: BridgeGovernance can start a change of the challenge deposit
  for:
  - what
- id: admin
  call: '0x16a76d3cd3c1e3ce843c6680d6b37e9116b5c706'
  fn: owner()(address)
  is: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  says: the proxy admin is owned by a timelock
  for:
  - action
  - justification
- id: timelock
  call: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the timelock delays upgrades by one day
  for:
  - action
  - justification
- id: proposer
  call: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  is: true
  says: the council Safe holds the timelock's proposer role
  for:
  - action
  - justification
- id: council
  call: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  fn: getThreshold()(uint256)
  is: 6
  says: the council Safe needs 6 signatures
  for:
  - justification
- id: councilnonce
  call: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  fn: nonce()(uint256)
  is: 508
  says: the council Safe has executed 508 transactions, so it is live
  for:
  - justification
- id: live
  call: '0x5e4861a80b55f035d899f66772117f00fa0e8e7b'
  fn: liveWalletsCount()(uint32)
  is: 9
  says: nine Bridge wallets are live at the block
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  pattern: PQ-15
reviews:
- who: r57-5e4861a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Live tBTC Bridge proxy (implementation 0xff889b9c, Fraud library 0x51bbef1c): a fraud challenge opens
    only when checkSig''s ecrecover equals the wallet key''s address, no ERC-1271; a wallet whose address takes
    real code could no longer be challenged, a fraud proof others rely on. Dormant, not closed: the challenge deposit
    is 2^96-1 wei and slashing 0 at the block, governance (same Safe, 2-day delay) can reopen. LOW, PQ-15: the proxy
    admin is a timelock driven by a live 6-of-9 council Safe (508 transactions), which can upgrade the check. impact
    liveness; whose empty (0 ETH, slashing 0). Assumes the wallet signers could give the key''s address real code.
    Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSig (Fraud.sol 66-69) requires ecrecover to equal the wallet key address, no 1271; state stated: deposit 2^96-1 wei, slashing 0, challenges shut; upgradeable by timelock"
  claims: "2029703a65b96582edbf16c6bd43c421b74b479866df33c1e6903a97e3458d44"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New clause holds: a challenger, not the wallet key, sends submitFraudChallenge; checkSig uses ecrecover with all gas (CheckBitcoinSigs.sol 66-69); 6-signature and begin selector now read"
  claims: "d1c9488958d4dafdb473bfce050c3b2e0340d4ddfb91f20ac86ed4fdbfa1d787"
related: []
---

## What happens

A fraud challenge recovers a wallet key's signature on a forbidden Bitcoin input. If the key's address takes real code, the wallet escapes slashing. Challenges are shut today. Neither amended rule helps: only the wallet key's own code can vouch, not a challenger's; warming it only lowers the price.

## Evidence

- [submitFraudChallenge](https://etherscan.io/address/0xff889b9c66c41ec7943acd362177c381995a95a7#code) requires the wallet key's address to come back from ecrecover, with no other way to verify.
- [fraudParameters](https://etherscan.io/address/0x5e4861a80b55f035d899f66772117f00fa0e8e7b#readProxyContract) returns a deposit of 2^96-1 wei and a slashing amount of 0.

## Reviewer notes

### Mechanism

Bridge.submitFraudChallenge (Bridge.sol 1152-1158, no modifier) delegates to the external Fraud library 0x51bbef1c (linked in the implementation). Fraud.submitFraudChallenge (Fraud.sol 134-198) requires msg.value >= fraudChallengeDepositAmount, then CheckBitcoinSigs.checkSig (lines 66-69): ecrecover(sighash, v, r, s) must equal address(keccak256(walletPublicKey)). It then requires the wallet in Live, MovingFunds or Closing and a fresh challenge key. If not defeated in time, notifyFraudChallengeDefeatTimeout returns the deposit and Wallets.notifyWalletFraudChallengeDefeatTimeout seizes fraudSlashingAmount from the members and terminates the wallet (Wallets.sol 551-559). Defeat paths never re-check the signature. Under EIP-8151 ecrecover returns nothing once the wallet key's Ethereum address has real code, so a wallet whose signers give that address real code can no longer be challenged. At the block fraudParameters() is (2^96-1 wei, 2^32-1 s, 0, 0): the path is dormant. BridgeGovernance 0xcbcfa3eb (governance()), owned by the 6-signature Safe 0x9f6e831c (nonce 508), can lower the deposit (begin selector present) through updateFraudParameters (BridgeState.sol 809-829). The proxy admin 0x16a76d3c is owned by a timelock 0x92f2d8b7 (1-day delay) whose proposer role the same Safe holds, so the check can be upgraded. Nine wallets are live (liveWalletsCount).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a wallet with code: checkSig only compares ecrecover with the key's address (CheckBitcoinSigs.sol 66-69), and submitFraudChallenge has no second path.
- Ruled out: closed for good: the deposit is maxed and slashing is 0, but BridgeGovernance, owned by a live 6-signature Safe, can change them, so the path is dormant, not closed.
- Ruled out: taken back without migrating: the wallet's signers cannot stop a challenge alone; it needs the wallet in Live, MovingFunds or Closing, and leaving those states runs through protocol steps, not a wallet signature.
- Ruled out: the Bank's permit (Bank.sol ecrecover) is another contract and not part of this card.
- Ruled out: rated LOW, not HIGH: the proxy's admin is live through a timelock whose proposer is a Safe that has sent 508 transactions, so an upgrade can replace the check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
