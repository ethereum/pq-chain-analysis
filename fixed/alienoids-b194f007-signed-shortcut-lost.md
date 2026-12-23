---
id: alienoids-b194f007-signed-shortcut-lost
format: 2
title: Alienoids holders whose accounts take real code lose signed relayed calls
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
  address: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  name: Alienoids
  code: verified
  code_url: https://etherscan.io/address/0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50#code
  copies: 1
  upgradeable: 'no'
  admin: '0x529f9f541e888661c2948957d59d77e5c468e281'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: name
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  line: 1720
  has: string _name = "Alienoids";
  says: the token's name in code is Alienoids
  for:
  - what
- id: recover
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  lines:
  - 1687
  - 1695
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  lines:
  - 1652
  - 1653
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  line: 744
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  line: 1872
  has: return ContextMixin.msgSender();
  says: Alienoids uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  line: 755
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  line: 1012
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  line: 1039
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - what
- id: no-guard
  source: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  file: Alienoids.sol
  lines:
  - 1637
  - 1643
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: executeMetaTransaction checks only the signature and advances the user's nonce; no pause or window
  for:
  - what
- id: no-1271
  bytecode: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
  - what
- id: selector
  selector: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the deployed code
  for:
  - what
- id: domain
  call: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xa267327e75707dfb5f69c607d91cb87b7ac43c9ee5d644ec8e466d4ad885f3a5'
  says: the EIP-712 domain for this address and chain 1 is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50'
  fn: totalSupply()(uint256)
  args: []
  is: 534
  says: 534 tokens exist at the block, so holders have something to transfer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b194f007, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Alienoids holders whose accounts take real
    code lose signed relayed calls. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() needs userAddress == ecrecover (Alienoids.sol:1687-1695), no 1271 bytes; approve/setApprovalForAll/transferFrom use _msgSender = msg.sender on direct calls (755, 977, 1012, 1039)"
  claims: "fb215e5c5da40d4c4f2e74c5bf354ac68642be2255a1dea7e44dbef83c20a775"
related: []
---

## What happens

Alienoids is an NFT whose holders can transfer or approve tokens through a relayed call they sign with ECDSA. A holder whose account takes real code loses that signed call; direct calls keep working, and an EIP-7702 delegation still signs. The signed path is open at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom, approve and setApprovalForAll](https://etherscan.io/address/0xb194f007c8cf2fa0e073385af2a26edf6b6b7d50#code) take the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1624-1658) builds the struct from nonces[userAddress], requires verify(), which requires userAddress != 0 and userAddress == ecrecover(EIP-712 hash) (1680-1696), increments the nonce (1643) and calls the contract itself with the user address appended (1652-1653). ContextMixin.msgSender (742-758) returns that appended address when msg.sender is the contract, else msg.sender; Alienoids overrides _msgSender with it (1871-1873). ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom, and onlyOwner, use _msgSender. The domain separator is set once in the constructor (1729). No pause, window or cap sits on executeMetaTransaction; the only guards are the signature, the nonzero user and the per-user nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify() (1680-1696) calls ecrecover only, and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a lost act: every relayed function reads _msgSender, which is msg.sender on a direct call (755), so the holder or the owner does the same act directly.
- Ruled out: signed buying as a lost act: the relayed self-call sends no ETH (1652) and the sale functions require msg.value equal to the price (1759, 1793), so a relayed purchase is not a working path to lose.
- Ruled out: an unused implementation: the address is not a proxy and its constructor set its own name and domain separator (1727-1730).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
