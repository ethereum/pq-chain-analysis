---
id: qredowalletimplementation-1c6c390a-wallets-fixed-signers
format: 2
title: "A client's Qredo wallet locks for good if Qredo's network key takes real code"
status: candidate
severity: CRITICAL
justification: "Qredo's network alone holds the wallet's one key; if it takes real code, the client's money is locked for good."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c6c390a6625f66a512f22ccad0d6ffcfdd01247'
  name: QredoWalletImplementation
  code: verified
  code_url: https://etherscan.io/address/0x5825c125a20d233cf83d464b2047f8e81b5ac711#code
  proxy_of: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  copies: 5562
  family: f00feccde7fca4f0563b43df89ac8d2d
  upgradeable: 'no'
value:
  usd: 1805
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Before the network's key takes real code, sign a transfer that sends the wallet's money to an account the client controls."
evidence_level: source
checks:
- id: open-sender
  call: '0x1c6c390a6625f66a512f22ccad0d6ffcfdd01247'
  data: '0x59a4c24e0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004126ab8a1fba97ad75e36efeb86248acc74e34e1428aea4c9bbbec6442d0b9e8b4630edd0b4d8c619ed32e81c3732d2582330c54413ad38d27730aa4d268a8e79b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000081976e953175a9b4479adb4b445cf0595767fd1f0000000000000000000000000000000000000000000000000000000002625a0000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 22231268
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: "the wallet's latest payment passes one block earlier from another account: the sender is not checked"
  for: [justification, notes]
- id: invoke
  source: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  file: home/venimir/VenimirPetkov/ethereum-relay/contracts/QredoWalletImplementation.sol
  line: 56
  has: function invoke(bytes memory signature, address _to, uint256 _value, bytes calldata _data) noReentrancy()
    onlySigner(_to, _value, _data, signature)
  says: invoke is gated only by the onlySigner signature check
  for:
  - action
  - what
- id: sig
  source: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  file: home/venimir/VenimirPetkov/ethereum-relay/contracts/QredoWalletImplementation.sol
  line: 51
  has: address signatureAddress = keccak256(payload).toEthSignedMessageHash().recover(signature);
  says: one signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  file: home/venimir/VenimirPetkov/ethereum-relay/contracts/QredoWalletImplementation.sol
  line: 52
  has: require(_walletOwner == signatureAddress, "WI::onlySigner:Failed to verify signature");
  says: the recovered address must be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  file: home/venimir/VenimirPetkov/ethereum-relay/contracts/QredoWalletImplementation.sol
  lines:
  - 36
  - 38
  has: _walletOwner = walletOwner;
  says: init stores the owner
  for:
  - justification
  - what
- id: initonce
  source: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  file: home/venimir/VenimirPetkov/ethereum-relay/contracts/QredoWalletImplementation.sol
  line: 25
  has: require(!_initialized, "WI::isInitialized:already initialized");
  says: init runs only once
  for:
  - justification
  - what
- id: zero
  source: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  file: home/venimir/VenimirPetkov/ethereum-relay/libraries/ECDSA.sol
  line: 64
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts
  for:
  - evidence-1
  - what
- id: owner
  call: '0x1c6c390a6625f66a512f22ccad0d6ffcfdd01247'
  fn: getWalletOwnerAddress()(address)
  is: '0xcad3f0f22a52aaa3419605dfb601fc0f69db55c3'
  says: the wallet's owner at the block
  for:
  - action
  - what
  - whose
- id: ocode
  code: '0xcad3f0f22a52aaa3419605dfb601fc0f69db55c3'
  is: empty
  says: the owner holds no code
  for:
  - evidence-2
- id: ononce
  nonce: '0xcad3f0f22a52aaa3419605dfb601fc0f69db55c3'
  is: 0
  says: the owner has never sent a transaction, so its invoke was relayed by another account
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c6c390a6625f66a512f22ccad0d6ffcfdd01247'
  is: '1000000000000000000'
  says: the wallet holds 1 ETH
  for:
  - evidence-3
  - what
  - whose
- id: tx1
  tx: '0xbe35bc6a00e9f5e2505b19842ccb58f49401a7ea0ba41e1f290533ce021c3baf'
  to: '0x1c6c390a6625f66a512f22ccad0d6ffcfdd01247'
  ok: true
  says: a real invoke on this wallet succeeded
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x5825c125a20d233cf83d464b2047f8e81b5ac711'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet code never asks a signer through ERC-1271
  for:
  - notes
- id: network-key
  ref: https://github.com/ethereum/pq-chain-analysis/blob/9f5c8c4c88d4911a9d3d1bef83825e594ed87901/qredo-wallets/README.md
  says: Qredo's network generates, stores and uses each wallet's key; a client approves with a BLS key, which is another kind of key
  for:
  - evidence-3
  - what
  - justification
  - whose
  - action
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code unless that account's own code vouches
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
related: []
reviews:
- who: r-1c6c390a, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Qredo minimal-clone wallet: invoke checks one ECDSA signature against the fixed owner, relayed
    by anyone, no setter, no ERC-1271; its 1 ETH locks once that owner takes real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. This card is this clone''s own; the other clones are not covered. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the wallet's owner loses; anyone, the owner included, sends invoke (QredoWalletImplementation.sol:56, no caller check) after calling the owner's wallet, which vouches for the one signature onlySigner recovers (lines 48-52); the payout is a full-gas call to the signed destination (line 58)."
---

## What happens

This wallet holds 1 ETH for a client of Qredo, a custody service. It pays out only on a signature of one fixed key, and Qredo's network holds that key. If the key's account takes real code, no payment passes again. The client can't sign, can't make it vouch, and nothing replaces the key.

## Evidence

- [invoke](https://etherscan.io/address/0x5825c125a20d233cf83d464b2047f8e81b5ac711#code) recovers one ECDSA signature, requires the stored owner and reverts on an empty recovery.
- [A relayed invoke](https://etherscan.io/tx/0xbe35bc6a00e9f5e2505b19842ccb58f49401a7ea0ba41e1f290533ce021c3baf) succeeded; the owner has never sent a transaction and holds no code.
- [Qredo's documentation](https://web.archive.org/web/20241105035122/https://developers.qredo.com/concepts/protocol-key-concepts) says its network generates, stores and uses the wallet's key; the client approves with a key of another kind.

## Reviewer notes

### Mechanism

This address is a minimal clone of QredoWalletImplementation. init (lines 36-39) stores _walletOwner once; the isInitialized modifier (lines 24-28) refuses a second call. invoke (line 56) runs the onlySigner modifier (lines 48-54): it hashes (to, value, data, nonce), recovers one signature with the ECDSA library (line 51; the library calls ecrecover at line 63 and reverts on a zero result at line 64) and requires it to equal _walletOwner (line 52), then makes the call with the wallet's ETH. Nothing checks msg.sender, so anyone relays the signed call. No function writes _walletOwner after init, and the wallet has no other way to send ETH or tokens.

Who loses (#6123): the client, not the signer. The key is made and used by Qredo's MPC nodes; a client is known to the network by a BLS key and can only ask it to sign. A vouch needs the key's own account to act in the same transaction, which the client can't bring about. So the amended text doesn't cover it: unfixed third-party. The caller gate (the census on #6156, 2026-12-28): invoke takes a call from any sender. One account, 0xf62323e4, has sent the one payment so far. Who sent past payments is use, which does not decide. Rated CRITICAL: immutable, no owner to change it, and the client's funds lock for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,562 addresses run this code.
- Ruled out: an ERC-1271 or caller path for an owner with code: onlySigner only compares the recovered address (lines 48-54) and the implementation has no isValidSignature selector.
- Ruled out: a function that replaces the owner: only init writes _walletOwner, and it refuses once initialised (lines 24-28, 36-39).
- Ruled out: an upgrade: the address is a minimal clone with a fixed implementation (tool: proxy_kind clone, upgradeable no).
- Ruled out: breaks under the change alone: the recovery uses Solidity's ecrecover, which forwards all remaining gas; no fixed gas amount.
- Ruled out: that this card speaks for every copy: the 5,561 other clones have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: moved to fixed/ on the reading that the wallet's owner loses.
- 2026-12-28: #6123: the owner is Qredo's network, not the client; re-rated from INFORMATIONAL to CRITICAL and moved to triage/ as a candidate, without its old reviews.
- 2026-12-28: the caller gate is read: any account can send a payment (the census on #6156).
