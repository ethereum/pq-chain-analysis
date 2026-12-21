---
id: covercharts-4f03b260-signed-shortcut-lost
format: 2
title: Cover Charts holders whose accounts take real code lose signed relayed calls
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
  address: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  name: CoverCharts
  code: verified
  code_url: https://etherscan.io/address/0x2f88f633d66d9a813c124c6c254c3cdac2299506#code
  proxy_of: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  copies: 1
  upgradeable: 'yes'
  admin: '0x77a32bb7784f15007dc0b41794676131b3df752a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: impl
  call: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  fn: implementation()(address)
  is: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  says: the proxy runs the CoverCharts code
  for:
  - what
- id: name
  call: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  fn: name()(string)
  is: Cover Charts
  says: the collection's name at the proxy is Cover Charts
  for:
  - what
- id: selector
  selector: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the deployed code
  for:
  - what
- id: recover
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: contracts/ERC721Tradable.sol
  line: 106
  has: return ContextMixin.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 165
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 145
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2f88f633d66d9a813c124c6c254c3cdac2299506'
  has: 1626ba7e
  absent: true
  says: the code the proxy runs holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  fn: getDomainSeperator()(bytes32)
  is: '0x73ea4a7e02f50dc8c834dcd08d38662d0c4685fff496b7da00e5d5bcee47f120'
  says: the proxy's EIP-712 domain is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  fn: totalSupply()(uint256)
  is: '4'
  says: 4 tokens exist at the block
  for:
  - what
- id: paused
  call: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  fn: paused()(bool)
  is: 'false'
  says: token transfers are not paused
  for:
  - what
- id: powner
  call: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  fn: proxyOwner()(address)
  is: '0x77a32bb7784f15007dc0b41794676131b3df752a'
  says: the proxy's owner, who can upgrade it
  for:
  - admin
  - upgradeable
- id: powner-slot
  storage: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  slot: '0x337c729c04082e3bdd94ba7d2b5a8a642f3a138702366a91707825373a2029ba'
  is: '0x00000000000000000000000077a32bb7784f15007dc0b41794676131b3df752a'
  says: the ZeppelinOS proxy owner slot holds that address
  for:
  - admin
- id: owner-eoa
  code: '0x77a32bb7784f15007dc0b41794676131b3df752a'
  is: empty
  says: the proxy owner is an account without code, a live key
  for:
  - upgradeable
- id: upgrade
  source: '0x4f03b26031198d5b69cdd3b1f6756ed14090c94d'
  file: OwnedUpgradabilityProxy.sol
  line: 74
  has: function upgradeTo(address implementation) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4f03b260, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: CoverCharts proxy; executeMetaTransaction acts only for the ecrecover
    signer with no ERC-1271 path, and every act has a direct call; open at the block; upgradeable by the proxy owner;
    refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: verify() (NativeMetaTransaction.sol:97-104) is ecrecover-only with no ERC-1271; transferFrom/approve/setApprovalForAll use _msgSender, the direct caller (ContentMixin.sol:22); 4 tokens, not paused."
  claims: "d3e9753371f5ac8b5fff211aedc81d3afd9082528fbe7a714bc7f89a98a0c778"
related: []
---

## What happens

Cover Charts is an NFT whose holders can transfer, approve or rename tokens by a relayed call they sign with ECDSA. A holder whose account takes real code loses that call; direct calls keep working, and an EIP-7702 delegation still signs. The path is open: 4 tokens exist and transfers are unpaused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x2f88f633d66d9a813c124c6c254c3cdac2299506#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom, approve and setApprovalForAll](https://etherscan.io/address/0x2f88f633d66d9a813c124c6c254c3cdac2299506#code) take the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

The proxy (OwnedUpgradabilityProxy) delegates every call to CoverCharts 0x2f88f633. executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires verify(userAddress, ...) (94-104: signer != 0 and signer == ecrecover of the EIP-712 hash under the proxy's own domain separator), bumps nonces[userAddress], then calls the contract itself with functionSignature ++ userAddress. ERC721Tradable overrides _msgSender with ContextMixin.msgSender (line 106), which returns the appended address when msg.sender is the contract (ContentMixin.sol 11) and msg.sender otherwise (line 22). So approve, setApprovalForAll, transferFrom, burn, changeTokenName and onlyOwner functions all act for the signer in a relayed call and for the direct caller otherwise. The only guard on the path is whenNotPaused on token transfers (ERC721Tradable 62); paused() is false. The proxy owner 0x77a32bb7, an account without code, can upgrade the proxy with upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's runtime code holds no 1626ba7e selector; verify compares only with ecrecover.
- Ruled out: a gas problem: the recovery is a plain ecrecover with all gas forwarded.
- Ruled out: an unused address: the proxy is initialized with its own owner, name and domain separator and 4 tokens exist; the implementation 0x2f88f633 itself is uninitialized and was removed as its own row.
- Ruled out: a stored operator key: the recovered address is compared only with the userAddress argument, never with a stored signer, so no key rotation applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
