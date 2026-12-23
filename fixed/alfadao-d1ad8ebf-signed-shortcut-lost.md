---
id: alfadao-d1ad8ebf-signed-shortcut-lost
format: 2
title: AlfaDAO holders whose accounts take real code lose relayed approve and transfer
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed signature path, and only by moving its account to real code; direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  name: AlfaDAO
  code: verified
  code_url: https://etherscan.io/address/0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x189ff23a3e879cee54956a16a203695f91a1acb8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Tell holders that relayed signatures stop once their account takes real code; a direct approve or transferFrom
  still works.
evidence_level: source
checks:
- id: collection
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/AlfaDAO.sol
  lines:
  - 40
  - 47
  has: ERC721,
  says: the contract is an ERC-721 token contract
  for:
  - what
- id: sale-off
  call: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  fn: saleActive()(bool)
  is: false
  says: the active mint sale is switched off at this block
  for:
  - what
- id: recover
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer == ecrecover(
  says: the relay recovers the signer and requires the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay checks the signature against the user named in the call
  for:
  - evidence-1
  - what
- id: append
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the user's address appended to the data
  for:
  - evidence-2
  - what
- id: caller
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: mload(add(array, index))
  says: a call from the contract itself reads the sender from the end of the data
  for:
  - evidence-2
  - what
- id: caller-direct
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: any other call takes the sender from the transaction
  for:
  - evidence-2
  - justification
  - what
- id: sender-override
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: contracts/AlfaDAO.sol
  lines:
  - 178
  - 180
  has: return ContextMixin.msgSender();
  says: the collection's caller checks all read that sender
  for:
  - evidence-2
  - what
- id: approve-caller
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the token's owner or an approved operator through
  for:
  - action
  - evidence-2
- id: transfer-caller
  source: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token's owner or an approved operator through
  for:
  - action
  - evidence-2
- id: direct-approve
  call: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  fn: approve(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  from: '0x32cb4d6093b854061c63c1d3f243347a45a17e0b'
  says: the owner of token zero approves a spender by a direct call, with no signature
  is: 0x
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  call: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x32cb4d6093b854061c63c1d3f243347a45a17e0b'
  - '0x0000000000000000000000000000000000000003'
  - 0
  from: '0x32cb4d6093b854061c63c1d3f243347a45a17e0b'
  says: the owner of token zero moves it by a direct call, with no signature
  is: 0x
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-live
  call: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xa22cb465000000000000000000000000d1ad8ebfb0fb6306962e48260cf1e8062eb28cfa0000000000000000000000000000000000000000000000000000000000000001'
  - '0xd7ca9fc76e6fb70588c798d6c69fdfde8535d35133b5de3dbc9a200d3bd58b51'
  - '0x1ed814e61cc195270fa7973f28e2b5037ac68db94f8f23a02bf48cf191cb8f8a'
  - 27
  is: 0x
  says: a relayed approval naming the contract as operator runs at this block
  for:
  - what
- id: relay-bound
  call: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0xa22cb465000000000000000000000000d1ad8ebfb0fb6306962e48260cf1e8062eb28cfa0000000000000000000000000000000000000000000000000000000000000001'
  - '0xd7ca9fc76e6fb70588c798d6c69fdfde8535d35133b5de3dbc9a200d3bd58b51'
  - '0x1ed814e61cc195270fa7973f28e2b5037ac68db94f8f23a02bf48cf191cb8f8a'
  - 27
  reverts_with: Signer and signature do not match
  says: a relay naming anyone but the signer reverts
  for:
  - evidence-1
  - justification
- id: no-1271
  bytecode: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 signature check
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy account-signature check
  for:
  - evidence-3
  - what
- id: own-tokens
  call: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  is: 0
  says: the contract holds none of the collection's tokens
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  is: 0
  says: the contract holds no ETH at this block
  for:
  - notes
- id: code
  code: '0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa'
  is: contract
  bytes: 11457
  says: this address runs its own code, not a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1ad8ebf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AlfaDAO: a PQ-19 migration notice, kept. executeMetaTransaction recovers the named user with ecrecover
    (no ERC-1271 selector in the 11,457-byte code) and runs the relayed call as that user; a real relay still executes
    at the block while a relay naming anyone but the signer reverts, so the signed path is open and bound to the
    user. Direct approve and transferFrom still succeed from the account, so only the relayed shortcut is lost,
    and only if the holder moves its account to real code; an EIP-7702 delegation still recovers (the live-relay
    account itself delegates at the block). The sale is inactive and the merkle root zero, so the notice rests on
    the relay, not minting. INFORMATIONAL, PQ-19, liveness. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: executeMetaTransaction recovers the signer with ecrecover and requires it to equal the named user (relay-bound reverts for another name, relay-live executes at the block), ContentMixin takes the caller from the appended address on a self-call and from msg.sender otherwise, so approve and transferFrom work by a direct call (both succeed from token 0's owner), and the runtime code has no ERC-1271 selector. The loss is only the relayed path, only for a holder whose account takes real code, which is the PQ-19 notice."
  claims: "fbd066c8a17921090f61d5b2dcd08aab409fdfacbc5f90266d42f7a57d0b2e8f"
related: []
---

## What happens

AlfaDAO is an ERC-721 collection with its mint sale inactive at this block. A holder approves an operator or moves a token by a relayed signature, and can do the same by calling directly. A holder whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa#code) recovers the signer with ecrecover and requires it to equal the named user.
- [approve](https://etherscan.io/address/0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa#code) and transferFrom take their caller from the address appended to the relayed data; a direct call takes the transaction's sender.
- The [runtime code](https://etherscan.io/address/0xd1ad8ebfb0fb6306962e48260cf1e8062eb28cfa#code) holds no ERC-1271 signature check, so a holder's account is never asked for a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 33-67) hashes the user's nonce, the named user and keccak256(functionSignature) into the EIP-712 typed message, recovers the signer with ecrecover (lines 96-104) and requires it to equal that user (lines 46-49). It bumps the nonce and calls the contract itself with abi.encodePacked(functionSignature, userAddress) (lines 60-63). When msg.sender is the contract, ContextMixin.msgSender (lines 11-20) reads the last 20 bytes of the data as the sender, and AlfaDAO._msgSender (lines 178-180) returns it, so ERC721 approve (line 117), setApprovalForAll (line 137) and transferFrom (line 156) see the signer as the caller. Under EIP-8151 ecrecover returns nothing for an account with real code, so the require fails with "Signer and signature do not match"; a direct call passes msg.sender instead. The sale is inactive and the merkle root is zero at the block, so the mint functions, which read msg.sender and take no signature, are closed and carry nothing of this notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code test for a holder with real code: neither isValidSignature selector is in the runtime code, and verify (NativeMetaTransaction.sol lines 89-105) calls only ecrecover.
- Ruled out: another signed entry: ecrecover appears once in the source, in verify; whitelistMint and activeMint read msg.sender and take no signature.
- Ruled out: a rated break at activation: the dossier's scan of this code finds no gas constant at the recovery and lists no replay, and the source passes no gas limit to the precompile.
- Ruled out: the mint path: saleActive is false and merkleRoot is zero at the block, so minting is closed; the relayed approve and transfer do not depend on it.
- Ruled out: what the contract holds: no ETH and none of its own tokens at the block, so no holder's asset sits in it.
- Ruled out: another copy in use: the dossier's family for this code lists this address alone.
- Ruled out: the relay's caller being the contract rather than the user: a relayed setApprovalForAll naming the contract as operator succeeds, which it could not if the caller were the contract (the collection refuses an approval to the caller).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
