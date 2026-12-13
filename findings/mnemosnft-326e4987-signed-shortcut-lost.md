---
id: mnemosnft-326e4987-signed-shortcut-lost
format: 2
title: MnemosNFT holders lose relayed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder with real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  name: MnemosNFT
  code: verified
  code_url: https://etherscan.io/address/0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a5a0a9aad18a846eeae0e4a9b8c625de3acb788'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve directly, not through signed meta-transactions.
evidence_level: source
checks:
- id: verify
  source: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  file: MnemosNFT.sol
  lines:
  - 1600
  - 1608
  has: signer ==
  says: verify accepts the meta-transaction only if ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  file: MnemosNFT.sol
  lines:
  - 1565
  - 1566
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed calldata is executed on the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  file: MnemosNFT.sol
  lines:
  - 1412
  - 1423
  has: sender = payable(msg.sender);
  says: outside a relayed call, the acting user is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  file: MnemosNFT.sol
  line: 679
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller transfer directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  file: MnemosNFT.sol
  line: 659
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the caller's own approval
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  fn: totalSupply()(uint256)
  is: '460'
  says: 460 tokens exist at the block, held by their owners
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-326e4987, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MnemosNFT: executeMetaTransaction relays any call after ecrecover returns the named user, with
    no ERC-1271 path; holders whose accounts take real code lose the relayed path but keep direct transferFrom and
    setApprovalForAll. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only meta-transaction relay beside direct calls, a PQ-19 INFORMATIONAL notice"
  claims: "8331a7ac5d888838acc4517f1b83a6f8f3893e366723fd4f8451a7a57a2ad10d"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the relay verifies by ecrecover only and every relayed act is also open to a direct call; the contract holds no ETH"
  claims: "8331a7ac5d888838acc4517f1b83a6f8f3893e366723fd4f8451a7a57a2ad10d"
related: []
---

## What happens

MnemosNFT, an NFT collection with 460 tokens, runs any of its functions for a holder through a relayed call that the holder signs with ECDSA. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f#code) runs a call for the named user only if ecrecover returns that user.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x326e4987bf4f8086fbe7a2fd8cf7b6f4711c613f#code) also accept the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1537-1571) builds a MetaTransaction from the user's nonce, address and calldata, and verify (lines 1593-1610) requires the named user to equal ecrecover of the EIP-712 hash; there is no ERC-1271 branch. It then calls the contract itself with the user's address appended (lines 1565-1566), and _msgSender (ContextMixin, lines 1407-1426, used at line 1894) reads that appended address when the caller is the contract itself, else msg.sender. Every function that uses _msgSender (transferFrom, safeTransferFrom, approve, setApprovalForAll, buy, redeem) is therefore open both to a relayed signed call and to the holder's own direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that holder; the direct calls are unaffected. The redemption window (December 2021) is over at the block; 460 tokens exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify (lines 1593-1610) compares only the ecrecover result.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all remaining gas.
- Ruled out: a path closed for good: executeMetaTransaction has no pause or owner gate, and transfers and approvals stay relayable while tokens exist (totalSupply 460).
- Ruled out: funds held by the contract: 0 ETH and none of its own tokens at the block; payments in buy go straight to the payee.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
