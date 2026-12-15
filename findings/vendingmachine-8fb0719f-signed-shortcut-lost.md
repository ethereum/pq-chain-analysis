---
id: vendingmachine-8fb0719f-signed-shortcut-lost
format: 2
title: VendingMachine users whose accounts take real code lose relayed calls
status: candidate
severity: INFORMATIONAL
justification: Only the relayed path stops when a user's account takes real code; calling the machine directly needs
  no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  name: VendingMachine
  code: verified
  code_url: https://etherscan.io/address/0x8fb0719f8a730094eb5829ba37382932961237a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts will take real code to call the machine directly; their relayed calls stop working.
evidence_level: source
checks:
- id: code-here
  code: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  is: contract
  bytes: 11269
  says: the address runs its own code, not a proxy or delegation, so the code read here is what acts
  for:
  - notes
- id: domain
  storage: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  slot: 1
  is: '0xcd01f1d3a14754b8fe3edd624de69ba79df5f98f0de849bfd094d15ae1098e2f'
  says: the domain separator storage slot is set, so the constructor ran at this address
  for:
  - notes
- id: relay-fn
  selector: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: verify
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/libraries/EIP712MetaTransaction.sol
  line: 70
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to match the user named in the call
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: recover
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/libraries/EIP712MetaTransaction.sol
  line: 115
  has: address signer = ecrecover(
  says: verify recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: named-user
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/libraries/EIP712MetaTransaction.sol
  line: 122
  has: return signer == user;
  says: the recovered address must equal the user named in the meta-transaction
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-address
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/libraries/EIP712MetaTransaction.sol
  line: 121
  has: require(signer != address(0), "Invalid signature");
  says: a recovery that returns no address reverts the relay with Invalid signature
  for:
  - what
- id: selfcall
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/libraries/EIP712MetaTransaction.sol
  lines:
  - 75
  - 77
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the signed call and the user address appended
  for:
  - evidence-2
- id: sender
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/libraries/EIP712MetaTransaction.sol
  lines:
  - 125
  - 140
  has: sender = msg.sender;
  says: msgSender returns the caller on a direct call and the appended user address on a relayed call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/VendingMachine.sol
  lines:
  - 76
  - 89
  has: seedContract.transferFrom(msgSender(), address(this), _value)
  says: seedPurchase charges the address msgSender returns, so a direct call acts for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: items
  call: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: totalItems()(uint256)
  is: '0'
  says: the machine has no items on sale at the block
  for:
  - evidence-3
  - what
- id: seed-slot
  storage: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  slot: 11
  is: '0x80d55041e3954405664694899ff9f202c13c0e1c'
  says: the stored SEED token address is 0x80d55041e3954405664694899ff9f202c13c0e1c
  for:
  - evidence-3
  - what
- id: seed-code
  code: '0x80d55041e3954405664694899ff9f202c13c0e1c'
  is: empty
  says: the SEED token address has no code at the block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8fb0719f8a730094eb5829ba37382932961237a4'
  is: '0'
  says: the machine holds no ETH at the block
  for:
  - evidence-3
- id: seed-reverts
  call: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: seedPurchase(uint256,uint256,bytes)()
  args:
  - '1'
  - '0'
  - 0x
  reverts: true
  says: seedPurchase reverts at the block
  for:
  - notes
- id: ether-reverts
  call: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: etherPurchase(uint256,bytes)()
  args:
  - '1'
  - 0x
  reverts: true
  says: etherPurchase reverts at the block
  for:
  - notes
- id: breed-reverts
  call: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: breedSeed(address,bytes)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0x
  reverts: true
  says: breedSeed reverts at the block
  for:
  - notes
- id: no1271
  selector: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - notes
- id: no1271b
  selector: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account through the legacy ERC-1271 interface
  for:
  - notes
- id: roles
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/VendingMachine.sol
  lines:
  - 69
  - 74
  has: _setupRole(PRIV_MANAGE, msgSender());
  says: the constructor grants PRIV_MANAGE to the deployer
  for:
  - notes
- id: restock
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/VendingMachine.sol
  lines:
  - 110
  - 128
  has: function upsertInventoryItem(
  says: upsertInventoryItem adds an inventory item with prices and quantity
  for:
  - notes
- id: set-token
  source: '0x8fb0719f8a730094eb5829ba37382932961237a4'
  file: contracts/VendingMachine.sol
  lines:
  - 258
  - 260
  has: seedContract = ERC20(_seed);
  says: setSeedToken replaces the SEED token address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VendingMachine runs executeMetaTransaction, which recovers the signer with ecrecover and requires
    it to equal the user named in the call, then calls the signed function on itself; seedPurchase and breedSeed
    act for msgSender(), which is msg.sender on a direct call. A user whose account takes real code loses the relayed
    call and keeps the direct one: migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The card
    states the dormancy it read at the block (totalItems 0, the stored SEED token has no code, 0 ETH, sale functions
    revert) and keeps one open question: which accounts hold PRIV_MANAGE and DEFAULT_ADMIN_ROLE and can the machine
    be restocked. The refuter agreed every part holds and was unsure only on that restock question, which is the
    card''s own open question and keeps the card a candidate. The fix is a notice: call the machine directly once
    the account takes real code.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (EIP712MetaTransaction.sol 108-123) recovers with ecrecover and requires signer == user, no ERC-1271 selector is in the code, and seedPurchase/breedSeed act for msgSender() which is msg.sender on a direct call; the dormancy read is stated."
  claims: "5bed45e76325b1f69e4916ed637656a543759553ad44cc9b3d825fbcd8c4b207"
related: []
---

## What happens

The VendingMachine sells items and runs a user's signed EIP-712 call from a relayer; ecrecover must return the named user. A user whose account takes real code loses the relayed call, not the direct one; an EIP-7702 delegation works. No items are on sale; its SEED token has no code.

## Evidence

- [verify](https://etherscan.io/address/0x8fb0719f8a730094eb5829ba37382932961237a4#code) recovers the meta-transaction signer with ecrecover and requires it to equal the user named in the call.
- [executeMetaTransaction](https://etherscan.io/address/0x8fb0719f8a730094eb5829ba37382932961237a4#code) verifies the signature, then calls the signed function on itself with the user address appended; msgSender returns the caller on a direct call.
- The [machine](https://etherscan.io/address/0x8fb0719f8a730094eb5829ba37382932961237a4#readContract) has no items on sale, its SEED token address has no code, and it holds no ETH.

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol lines 52-86) builds the EIP-712 meta-transaction from the user nonce and call data and requires verify(userAddress, ...) (lines 69-72). verify (lines 108-123) recovers the signer with ecrecover (line 115), reverts Invalid signature on a zero result (line 121), and returns signer == user (line 122). It then advances the nonce (line 73) and calls itself with functionSignature followed by userAddress (lines 75-77); msgSender (lines 125-140) returns msg.sender unless the caller is the contract itself, then reads the appended userAddress. seedPurchase (VendingMachine.sol lines 76-89) and breedSeed (lines 196-232) act for msgSender(), so a direct call needs no signature. At block 26,438,999 totalItems() is 0, the seedContract at slot 11 (0x80d55041e3954405664694899ff9f202c13c0e1c) has no code, so seedPurchase, etherPurchase and breedSeed revert; the machine holds 0 ETH. The constructor granted PRIV_MANAGE and DEFAULT_ADMIN_ROLE to the deployer (lines 69-74); upsertInventoryItem (lines 110-128) and setSeedToken (lines 258-260) are PRIV_MANAGE only, and role holders are only in logs. AccessControl checks msg.sender, so a relayed call cannot reach those setters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: verify calls ecrecover directly against the user argument (EIP712MetaTransaction.sol lines 108-123); neither isValidSignature selector is in the code (no1271, no1271b).
- Ruled out: A fixed gas amount: ecrecover is the Solidity builtin, forwarding all remaining gas; no replay is recorded for this address.
- Ruled out: A signature another party holds: the relay recovers and spends it in the same call and advances the nonce (lines 69-73).
- Ruled out: A stored signer key: the recovered address is compared with the userAddress argument (line 122).
- Ruled out: A missing direct path: seedPurchase and breedSeed act for msgSender() (VendingMachine.sol lines 76-89, 196-232), which returns msg.sender when not self-called (EIP712MetaTransaction.sol lines 125-140).
- Ruled out: Closed for good: no inventory (totalItems 0), the stored SEED token has no code, and the sale functions revert; but the code has no pause, the constructor granted PRIV_MANAGE and DEFAULT_ADMIN_ROLE to the deployer (lines 69-74), and upsertInventoryItem and setSeedToken are PRIV_MANAGE only; role holders are only in logs.
- Ruled out: Not an implementation used only behind proxies: it runs its own code, not a proxy or delegation (code-here), its domain separator slot is set (domain), and the dossier lists no copies.

### Questions

- Which accounts hold PRIV_MANAGE and DEFAULT_ADMIN_ROLE at the block (role holders are only in event logs), and can the machine be restocked with upsertInventoryItem and setSeedToken?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
