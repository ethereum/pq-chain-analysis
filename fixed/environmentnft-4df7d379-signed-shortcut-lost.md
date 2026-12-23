---
id: environmentnft-4df7d379-signed-shortcut-lost
format: 2
title: Rove Environments holders with real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder whose account takes real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  name: EnvironmentNFT
  code: verified
  code_url: https://etherscan.io/address/0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25ba272695b064f33b843c32834f847255ff25dc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Tell holders to call transfers and approvals directly, not by signed relay, once their accounts take real
  code.
evidence_level: source
checks:
- id: entry
  selector: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay entry point is in the runtime code
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 97
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay-sender
  source: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 59
  - 61
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract with the user's address appended as sender
  for:
  - justification
  - what
- id: direct-sender
  source: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: outside a relayed call, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 125
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a holder moves its own tokens by calling safeTransferFrom directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4df7d379, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Rove Environments (ERC-1155): relayed calls run only with an ECDSA signature (ecrecover) and act
    for the signer through ContextMixin; no ERC-1271 path. A holder whose account takes real code loses the relay
    but can still transfer and approve directly. PQ-19, INFORMATIONAL (was LOW). Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires user == ecrecover (NativeMetaTransaction.sol:96-97); _msgSender returns msg.sender for direct calls (ContentMixin.sol:22), so safeTransferFrom stays direct."
  claims: "6fc103fedb542c014bf950e667dbf6d141b2f7a1b6ff6fea4712d3c68eb8a292"
related: []
---

## What happens

This Rove Environments token contract runs a call a user signed with ECDSA, relayed by anyone, as if that user sent it. A user whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and the user can still call every function directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02#code) requires the named user to equal the address ecrecover returns, with no ERC-1271 path.
- In the [verified source](https://etherscan.io/address/0x4df7d379b921b4fca0d77ba4bd12c539df2f6e02#code), a direct call counts its caller as the sender, so transfers need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 31-65) builds the user's meta-transaction with its nonce, requires verify() to pass, bumps the nonce and calls the contract itself with the user's address appended. verify (lines 87-103) requires the named user to be non-zero and equal to ecrecover of the EIP-712 hash. msgSender (ContentMixin.sol) reads the appended address only when the caller is the contract itself; otherwise it returns msg.sender, so every function (safeTransferFrom, setApprovalForAll, burn, userMint, and the admin and operator functions) is also open by direct call. At block 26,438,999 the contract is not paused; admin 0x25ba...25dc and operator 0xf287...c6ad are accounts without code, so they too keep direct calls if they move to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 1626ba7e nor its shifted form 0b135d3f is in the runtime code.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount; no replay of this contract is in the study's record, and the dossier shows no recoveries in its trace window.
- Ruled out: a signature another party holds and acts on later: each meta-transaction is executed in the same call it is checked, with a nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
