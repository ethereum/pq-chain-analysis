---
id: invaderacademy-1209f894-signed-shortcut-lost
format: 2
title: InvaderAcademy NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for an account with real code; its holder still calls every function directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  name: InvaderAcademy
  code: verified
  code_url: https://etherscan.io/address/0x1209f894adac8b9f25f0163d91f4602be027b496#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6be687a5143ff5220cc5f4b3c6a43468b5331bc1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call the NFT contract directly, not through relayed meta-transactions, once their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  file: InvaderAcademy.sol
  lines:
  - 1690
  - 1698
  has: ecrecover(
  says: verify compares the named user with the address ECDSA recovers, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  file: InvaderAcademy.sol
  lines:
  - 1627
  - 1662
  has: address(this).call(
  says: executeMetaTransaction runs the signed call on the contract itself after verify passes
  for:
  - evidence-1
  - justification
  - what
- id: ctx-direct
  source: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  file: InvaderAcademy.sol
  lines:
  - 746
  - 760
  has: sender = payable(msg.sender);
  says: for any caller other than the contract itself, the acting user is msg.sender
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  file: InvaderAcademy.sol
  line: 1042
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token when the caller owns it or is approved
  for:
  - action
  - justification
  - what
  - whose
- id: supply
  call: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  fn: totalSupply()(uint256)
  is: '801'
  says: 801 tokens exist at the block
  for:
  - what
  - whose
- id: self-balance
  call: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1209f894adac8b9f25f0163d91f4602be027b496'
  is: '0'
  says: the contract holds none of its own tokens; they belong to holders
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1209f894adac8b9f25f0163d91f4602be027b496'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: last-direct
  tx: '0x3aeefe2b84c11a9e57d48ffa8ba696715602f05504fcb9d352d647122495efc2'
  to: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  ok: true
  says: a holder called the contract directly and the call succeeded
  for:
  - evidence-2
  - what
- id: last-log
  logs: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  topic: '0x17307eab39ab6107e8899845ad3d59bd9653f200f220920489ca2b5937696c31'
  from: 26306107
  to: 26306107
  topics:
  - '0x000000000000000000000000400895bc20e1c73fa5e5402b91add541390ab2a6'
  count: 1
  says: that direct call set an approval for its sender, the holder, at block 26,306,107
  for:
  - evidence-2
  - what
- id: name
  source: '0x1209f894adac8b9f25f0163d91f4602be027b496'
  file: InvaderAcademy.sol
  has: contract InvaderAcademy is
  says: the verified source names the contract InvaderAcademy
  line: 1703
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1209f894, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call, direct path open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9baa4f6f605ac5fd99d749850c4a4942eb1d452873a17a5d158ce053749d9d70"
related: []
---

## What happens

InvaderAcademy, an NFT collection with 801 tokens, runs a relayed call for any holder who signs it with ECDSA; nothing pauses this path. A holder whose account takes real code loses the relayed call and keeps the direct one; an EIP-7702 delegation keeps working. The latest call read is a direct one.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1209f894adac8b9f25f0163d91f4602be027b496#code) runs a call only when ECDSA recovers the named user, and has no ERC-1271 path.
- [A direct setApprovalForAll](https://etherscan.io/tx/0x3aeefe2b84c11a9e57d48ffa8ba696715602f05504fcb9d352d647122495efc2) from a holder succeeds without any signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1627-1662) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() to return true and then calls address(this) with userAddress appended. verify (lines 1683-1700) requires signer != 0 and signer == ecrecover(...). _msgSender (line 1824) returns ContextMixin.msgSender (lines 746-761), which reads the appended address only when msg.sender is the contract itself and is msg.sender otherwise, so transferFrom, safeTransferFrom, approve, setApprovalForAll and the onlyOwner functions all work by a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails and only the relayed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify (lines 1683-1700) compares ecrecover only.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the scaffold reads the contract as not upgradeable.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: held value: the contract holds no ETH and none of its own tokens; the owner (an EOA with 1,995 transactions) can withdraw ETH directly.
- Ruled out: buy() through a relayed call: the inner call carries no ETH, so minting is direct only and is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
