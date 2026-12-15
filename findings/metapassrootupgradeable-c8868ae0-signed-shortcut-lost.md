---
id: metapassrootupgradeable-c8868ae0-signed-shortcut-lost
format: 2
title: MetaPass holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and the same transfers and approvals stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8868ae0019ab675e9149bf9c8424f169d2f73c4'
  name: MetaPassRootUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xfd16443158b9e9f7e6d86f38d941622f7003ad3a#code
  proxy_of: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  copies: 2
  family: e7f0425a1a718a6b4dc3f00f502d8959
  upgradeable: 'yes'
  admin: '0x6dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to transfer, approve and burn by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: name
  call: '0xc8868ae0019ab675e9149bf9c8424f169d2f73c4'
  fn: name()(string)
  is: Bloodshed Bears MetaPass
  says: the collection's name at the proxy
  for:
  - what
- id: selector
  selector: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the code the proxy runs
  for:
  - what
- id: recover
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 94
  - 102
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 59
  - 60
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/ContextMixinUpgradeable.sol
  line: 9
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/root/MetaPassRootUpgradeable.sol
  line: 101
  has: return ContextMixinUpgradeable.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/ContextMixinUpgradeable.sol
  line: 20
  has: sender = msg.sender;
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/ERC1155Upgradeable.sol
  line: 159
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: safeTransferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/ERC1155Upgradeable.sol
  line: 132
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-burn
  source: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  file: contracts/collections-upgradeable/shared/ERC1155BurnableUpgradeable.sol
  line: 25
  has: account == _msgSender() || isApprovedForAll(account, _msgSender())
  says: burn acts for _msgSender
  for:
  - action
- id: no-1271
  bytecode: '0xfd16443158b9e9f7e6d86f38d941622f7003ad3a'
  has: 1626ba7e
  absent: true
  says: the code the proxy runs holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0xc8868ae0019ab675e9149bf9c8424f169d2f73c4'
  fn: getDomainSeperator()(bytes32)
  is: '0xfee94cad309f517267b36117a7dadab92e4a27172e2b0bb41ac56a5093fcbe2a'
  says: the proxy's EIP-712 domain is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0xc8868ae0019ab675e9149bf9c8424f169d2f73c4'
  fn: totalSupply(uint256)(uint256)
  args:
  - '0'
  is: '4'
  says: 4 passes of token id 0 exist at the block
  for:
  - what
- id: paused
  call: '0xc8868ae0019ab675e9149bf9c8424f169d2f73c4'
  fn: paused()(bool)
  is: 'false'
  says: transfers are not paused
  for:
  - what
- id: padmin-owner
  call: '0x6dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
  fn: owner()(address)
  is: '0x98f6ab4799cD3626A088147d1b2A940080f0A1b7'
  says: the ProxyAdmin's owner, who can upgrade the proxy
  for:
  - notes
- id: owner-eoa
  code: '0x98f6ab4799cd3626a088147d1b2a940080f0a1b7'
  is: empty
  says: the ProxyAdmin owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x98f6ab4799cd3626a088147d1b2a940080f0a1b7'
  is: 238
  says: the ProxyAdmin owner has sent 238 transactions, a live key
  for:
  - notes
- id: upgrade
  selector: '0x6dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
  fn: upgrade(address,address)
  says: the ProxyAdmin can upgrade the proxy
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
- who: r-c8868ae0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): MetaPass ERC-1155 proxy, executeMetaTransaction
    ECDSA-only, every relayed action has a direct twin; 4 passes, admin live. Refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: executeMetaTransaction (NativeMetaTransactionUpgradeable.sol:94-102) needs ecrecover == userAddress, no ERC-1271; direct transfer/approve/burn use _msgSender (ERC1155Upgradeable.sol:159,132); paused false, supply 4."
  claims: "5f53c017295be2cdce1e4c21975d7f3cb9eafdbccd221438f5c6278eaf463f6b"
related: []
---

## What happens

Bloodshed Bears MetaPass is an ERC-1155 collection whose holders can transfer, approve or burn by a relayed call signed with ECDSA. A holder whose account takes real code loses that call; direct calls keep working, and an EIP-7702 delegation still signs. 4 passes exist and transfers are unpaused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfd16443158b9e9f7e6d86f38d941622f7003ad3a#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [safeTransferFrom and setApprovalForAll](https://etherscan.io/address/0xfd16443158b9e9f7e6d86f38d941622f7003ad3a#code) act for the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

The transparent proxy delegates to MetaPassRootUpgradeable 0xfd164431. executeMetaTransaction (NativeMetaTransactionUpgradeable.sol 31-65) requires verify(userAddress, ...) (87-103: signer != 0 and signer == ecrecover of the EIP-712 hash under the proxy's domain separator), bumps nonces[userAddress], then calls the contract itself with functionSignature ++ userAddress (59-60). MetaPassRootUpgradeable overrides _msgSender with ContextMixinUpgradeable.msgSender (line 101), which returns the appended address when msg.sender is the contract (line 9) and msg.sender otherwise (line 20). So safeTransferFrom, safeBatchTransferFrom, setApprovalForAll, burn and the role-gated functions act for the signer in a relayed call and for the direct caller otherwise. The only guard on transfers is the pause (ERC1155Pausable); paused() is false. mint and mintBatch are PREDICATE_ROLE only, held by 0x98f6ab47 and Polygon's MintableERC1155 predicate proxy 0x2d641867, so supply can grow through the bridge. The ProxyAdmin 0x6dd9f0b1, owned by the account 0x98f6ab47 (no code, 238 transactions), can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's runtime code holds no 1626ba7e selector; verify compares only with ecrecover.
- Ruled out: a gas problem: the recovery is a plain ecrecover with all gas forwarded.
- Ruled out: a stored operator key: the recovered address is compared only with the userAddress argument, never with a stored signer.
- Ruled out: an unused address: the proxy is initialized (name, domain separator, roles) and 4 tokens of id 0 exist.
- Ruled out: the other address the study counts with this code: the dossier lists none, so it is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
