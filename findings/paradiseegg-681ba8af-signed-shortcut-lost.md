---
id: paradiseegg-681ba8af-signed-shortcut-lost
format: 2
title: Paradise Trippy Eggs holders lose relayed calls after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  name: ParadiseEgg
  code: verified
  code_url: https://etherscan.io/address/0x681ba8afd17f5eb9b623cc787229eb378c4e7233#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct setApprovalForAll and transfers
  keep working.
evidence_level: source
checks:
- id: name-src
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/ParadiseEgg.sol
  lines:
  - 20
  - 22
  has: '"Paradise Trippy Eggs",'
  says: the contract names its collection Paradise Trippy Eggs
  for:
  - what
- id: exec-src
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: require( verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires verify over the user, the user's nonce and the signed call
  for:
  - evidence-1
  - what
- id: verify-src
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
  says: verify compares the named user with the ecrecover of the EIP-712 digest of that nonce and call
  for:
  - evidence-1
  - justification
  - what
- id: relay-src
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) );
  says: the checked call is then run by the contract on itself, with the user's address appended
  for:
  - what
- id: ctx-self
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: when the caller is the contract itself, the sender is the 20 bytes appended to the call data
  for:
  - what
- id: ctx-direct
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: for any other caller the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: contracts/ERC1155Tradable.sol
  lines:
  - 254
  - 261
  has: return ContextMixin.msgSender();
  says: the ERC-1155 functions take their sender from that value
  for:
  - what
- id: setapproval-src
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: openzeppelin-solidity/contracts/token/ERC1155/ERC1155.sol
  lines:
  - 104
  - 108
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll writes the sender's own operator approval
  for:
  - action
  - evidence-2
  - what
- id: transfer-src
  source: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  file: openzeppelin-solidity/contracts/token/ERC1155/ERC1155.sol
  lines:
  - 133
  - 136
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: safeTransferFrom checks the sender as owner or approved, with no signature
  for:
  - action
  - evidence-2
  - what
- id: domain
  call: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  fn: getDomainSeperator()(bytes32)
  is: '0x958161233441d8ccc2cd25c00335b3bbe11eb97736cbb9eec21b2c849954fdee'
  says: the EIP-712 domain is set for this name, this address and chain 1, so signatures can verify
  for:
  - what
- id: direct-ok
  call: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: ''
  says: a user's direct setApprovalForAll call at the block does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: recover-gas
  bytecode: '0x681ba8afd17f5eb9b623cc787229eb378c4e7233'
  has: 6020604051602081039080840390855afa
  says: the one recovery call is given all remaining gas, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-681ba8af, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ParadiseEgg: relayed meta-transactions need the user''s ECDSA signature; direct calls act for
    the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed. Correction
    by the reader: one evidence line was reworded; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay runs only when the recovered address equals the user (exec-src, verify-src); direct calls take the caller (ctx-direct, direct-ok); no ERC-1271 (no-1271)"
  claims: "d0bcd98d11e766a84f322d9b1f5bdd7adc3b71e0f60839ad76feccd2f314c684"
related: []
---

## What happens

Paradise Trippy Eggs runs a holder's call when a relayer submits it with the holder's ECDSA signature. A holder whose account takes real code loses that relayed way; an EIP-7702 delegation keeps working. The same acts stay open by a direct call from the holder's address.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x681ba8afd17f5eb9b623cc787229eb378c4e7233#code) runs a call only when the recovered address equals the user named in it.
- [The sender](https://etherscan.io/address/0x681ba8afd17f5eb9b623cc787229eb378c4e7233#code) is the direct caller when a call is not relayed, so setApprovalForAll and transfers work directly.
- [The code](https://etherscan.io/address/0x681ba8afd17f5eb9b623cc787229eb378c4e7233#code) has no ERC-1271 entry, so a holder with real code cannot sign for the relay another way.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's current nonce, the user and the signed call, and requires verify (lines 89-105): the named user must be non-zero and equal ecrecover of the EIP-712 digest over this contract's domain (EIP712Base, name 'Paradise Trippy Eggs', version 1, this address, chain 1), set once in the constructor. It then bumps the nonce and calls the contract itself with the user's address appended (lines 60-63). ContextMixin.msgSender reads that appended address only when msg.sender is the contract, else returns msg.sender; ERC1155Tradable._msgSender (lines 254-261) uses it, and ERC-1155 setApprovalForAll, safeTransferFrom and safeBatchTransferFrom check _msgSender, as do onlyOwner and creatorOnly. Every relayed act is therefore also a direct call of the same account. The relay has no pause or switch, and the contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: verify compares only the ECDSA recovery (lines 89-105), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a gas amount fixed in code on the recovery: the one ecrecover call is given all remaining gas (GAS before STATICCALL), so the higher price cannot make it fail.
- Ruled out: a signature another party holds and acts on later: the relayed call runs in the same transaction that checks the signature.
- Ruled out: the path closed for good: executeMetaTransaction has no pause, the domain separator is set for this address at the block, and the contract is not a proxy.
- Ruled out: another signed entry: the source has one ecrecover call, inside verify, and the ERC-1155 code has no permit.
- Ruled out: a sender's gas limit: the study's record holds no replay of a transaction of this contract.
- Ruled out: funds locked: every relayed act is also a direct call of the same account, so nothing is locked by the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
