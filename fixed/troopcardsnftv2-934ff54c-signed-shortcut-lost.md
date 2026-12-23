---
id: troopcardsnftv2-934ff54c-signed-shortcut-lost
format: 2
title: Troop Cards NFT holders lose the relayed path when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An account that takes real code can no longer sign for the relay; the same holder can still call
  the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  name: TroopCardsNFTv2
  code: verified
  code_url: https://etherscan.io/address/0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d82a8688659d0dbffef34e1484340ea81571946'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call the contract directly before moving, since their relayed
  meta-transactions then fail.
evidence_level: source
checks:
- id: name-fn
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: name()(string)
  is: Troop Cards NFT
  says: the collection answers name() as Troop Cards NFT
  for:
  - what
- id: supply
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: totalSupply()(uint256)
  is: '1221'
  says: 1,221 cards exist at the block
  for:
  - what
- id: relay-selector
  selector: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the meta-transaction relay
  for:
  - notes
- id: nonce-user
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: getNonce(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the user's nonce is 0, the value the accepted meta-transaction was signed over
  for:
  - evidence-2
- id: meta-ok
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  data: '0x0c53c51c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000a02836ba1dfc960c58e2babd94e45583424f23dcf3b70c7160a46b330cd5da8e244981b6721452455ffbd5521f7c3468d799db8a2d720bd123030cae1ae0352087000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a meta-transaction signed by the named user is accepted at the block
  for:
  - evidence-2
  - what
- id: meta-wrong-signer
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  data: '0x0c53c51c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000a09cf1c78d2bb5b1c258848e2ddfb7ca8d9b84985e5df3d717c80875aa85bda9552a78537d0a8600983a3b96ba3faad7f72e5877af40a1b5a8b7b708fdfc7ea56d000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: a meta-transaction for this user signed by another key is refused
  for:
  - evidence-2
- id: meta-self
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  data: '0x0c53c51c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000a02fea564224f3411ca427f0e0a9bb5984fc647787c9df30306c7e0e88c1d0b41e3b36c73e9d1372c81e519ef1269addca2e4a70c01a30341da4a8f02e74e4d4da000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Function call not successful
  says: a relayed call naming the signer itself as operator fails inside the call
  for:
  - notes
- id: direct-ok
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 'true'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: ''
  says: the same act made directly by the signer succeeds at the block
  for:
  - action
  - justification
  - what
- id: direct-self
  call: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - 'true'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'ERC721: approve to caller'
  says: the same call naming the signer itself reverts when the signer makes it directly
  for:
  - notes
- id: no-1271-final
  selector: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - justification
  - what
- id: code
  code: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  is: contract
  bytes: 11893
  says: the address runs 11,893 bytes of its own code, not a proxy
  for:
  - notes
- id: ec-all-gas
  bytecode: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  has: 6020604051602081039080840390855afa
  says: the compiled ecrecover call passes GAS to the precompile
  for:
  - notes
- id: verify-require
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match"
  says: the relay requires the named user's signature and says so when it does not match
  for:
  - evidence-2
  - justification
  - what
- id: verify-ecrecover
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS
  says: the named signer must equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: append
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) )
  says: the relay calls this contract with the user's address appended to the calldata
  for:
  - action
  - evidence-1
  - what
- id: msgsender
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself reads the sender from the end of the calldata
  for:
  - evidence-1
  - what
- id: msgsender-reads-tail
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 16
  - 19
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff
  says: the sender is the last 20 bytes of the calldata, which is the appended user address
  for:
  - notes
- id: msgsender-override
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: contracts/ERC721Tradable.sol
  lines:
  - 113
  - 115
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is the relay-aware one
  for:
  - evidence-1
  - what
- id: setapproval-msgsender
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 136
  - 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll records the approval for the relay-aware sender
  for:
  - notes
- id: approve-to-caller
  source: '0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 373
  has: 'require(owner != operator, "ERC721: approve to caller");'
  says: the approval refuses an operator that is the owner itself, the revert the relayed call hits
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TroopCardsNFTv2 is an ERC-721 whose OpenSea meta-transaction relay acts for the recovered signer:
    executeMetaTransaction requires the signature to recover to the user named in the call and then calls the contract
    with that address appended, and the sender helper the token reads returns the appended address. A holder whose
    account takes real code loses the relayed path and an EIP-7702 delegation keeps it, while approve, setApprovalForAll,
    transferFrom and burn stay open by a direct call: a migration notice, INFORMATIONAL under PQ-19. The relay has
    never been used on chain but is open at the block. The refuter agreed and proved the appended-sender mechanism
    with its own probes, including a relayed call naming the signer itself failing inside the call exactly as the
    direct call does; the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover to return the named user and re-enters with that user appended, which ContentMixin.msgSender reads, so the relay acts for the signer and PQ-19 holds."
  claims: "25dde4793262f15f810dd005ffde9fb6df8de738d6d3c33ede5d66ad00fab428"
related: []
---

## What happens

Troop Cards NFT is an ERC-721 collection with 1,221 tokens. A user can act through a meta-transaction signed by that user, which the contract executes as that user. An account that takes real code loses the signed path; a direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [code](https://etherscan.io/address/0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc#code) checks the user's ecrecover signature, then calls itself with that user's address appended.
- [code](https://etherscan.io/address/0x934ff54c2f0f5f7da7cd1d3aa26c7c5754787acc#code) accepts a relayed call signed by the named user at the block; another key gets 'Signer and signature do not match'.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds MetaTransaction(nonces[userAddress], userAddress, functionSignature) and requires verify(userAddress, ...) (lines 46-49), which compares userAddress with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS) (lines 97-104). It bumps nonces[userAddress], emits MetaTransactionExecuted and calls address(this) with abi.encodePacked(functionSignature, userAddress) (lines 61-63). ContextMixin.msgSender() returns the last 20 bytes of calldata when msg.sender is the contract itself (ContentMixin.sol, lines 11-20), and ERC721Tradable._msgSender() returns that (lines 113-115), so the inner call acts for the user: approve, setApprovalForAll, transferFrom and burn all read _msgSender(). Under EIP-8151 the precompile returns nothing for a signer whose account has real code, so verify fails and the relayed path stops for that user, while the same functions stay open to a direct call, which uses msg.sender. The code has no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code (0x1626ba7e and 0x20c13b0b absent), so a signer whose account has real code is never asked another way.
- Ruled out: A relay that acts for the contract rather than the signer: the inner call appends userAddress and msgSender() reads it, and a relayed setApprovalForAll that names the signer itself fails inside the call, as the same call does when the signer makes it directly.
- Ruled out: A fixed gas amount: the compiled code calls the precompile with GAS (all gas), so nothing fails on activation day with nobody migrating; the dossier holds no replay of this address's transactions.
- Ruled out: A signature another party already holds and acts on: the meta-transaction is checked in the same call that executes it, so this is not a voucher or a channel state.
- Ruled out: A closed or dormant path: a meta-transaction signed by the named user is accepted at block 26,438,999, so the signed path is live.
- Ruled out: A missing direct path: setApprovalForAll called directly by the same account succeeds at the block, and the ERC-721 functions a user relays (approve, setApprovalForAll, transferFrom, safeTransferFrom, burn) all read _msgSender().
- Ruled out: A proxy or an unused implementation: the address runs 11,893 bytes of its own code, makes no delegatecall, and the study's scan lists one address with this code.
- Ruled out: A replay: the dossier holds none for this address, so the card rests on the verified source and calls at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
