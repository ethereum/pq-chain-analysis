---
id: connectclubrootevents-7c560343-signed-shortcut-lost
format: 2
title: Holders lose signed ConnectClubEvents transfers once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path stops for a holder with real code; direct transfers and approvals keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  name: ConnectClubRootEvents
  code: verified
  code_url: https://etherscan.io/address/0x7c560343200ae87e003474b0f7a2a5f8754d5bba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders moving their accounts to real code to transfer and approve by direct call; their signed meta-transactions
  stop working.
evidence_level: source
checks:
- id: ecrecover
  source: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 95
  - 103
  has: signer ==
  says: the relay accepts the call only if ecrecover returns the named user's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 32
  - 66
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction calls the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  file: contracts/common/ContextMixin.sol
  lines:
  - 10
  - 21
  has: if (msg.sender == address(this)) {
  says: a relayed call acts as the appended user; a direct call acts as msg.sender
  for:
  - justification
  - what
- id: direct-sender
  source: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  file: contracts/root/RootToken/RootMintableERC1155.sol
  lines:
  - 103
  - 110
  has: return ContextMixin.msgSender();
  says: the token takes its sender from ContextMixin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-guard
  source: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 116
  - 128
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: safeTransferFrom accepts the holder's own call or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: predicate
  call: '0x7c560343200ae87e003474b0f7a2a5f8754d5bba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  - '0x2d641867411650cd05dB93B59964536b1ED5b1B7'
  is: true
  says: the constructor's predicate address holds PREDICATE_ROLE at the block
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
- who: r-7c560343, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ConnectClubRootEvents (ERC-1155): the meta-transaction relay accepts only signer == ecrecover
    (no ERC-1271); direct transfers and approvals stay open; no upgrade path. LOW to INFORMATIONAL PQ-19. Refuter
    agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "e616dac3cf2bc7fb614599c9e3d8fbf2d510ca495dad9c7bcffdebfb6cdc9691"
related: []
---

## What happens

This ERC-1155 token lets a holder act through a relayed meta-transaction that the holder signs with ECDSA, or by calling it directly. A holder whose account takes real code loses the signed path and keeps direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7c560343200ae87e003474b0f7a2a5f8754d5bba#code) acts for the named user only if ecrecover returns that user's address.
- [safeTransferFrom](https://etherscan.io/address/0x7c560343200ae87e003474b0f7a2a5f8754d5bba#code) accepts the holder's own call, so transfers stay open without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires userAddress != 0 and ecrecover(hash, v, r, s) == userAddress (lines 95-103), increments the user's nonce, then calls address(this) with functionSignature and userAddress appended. _msgSender (RootMintableERC1155.sol, lines 103-110) uses ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself and msg.sender otherwise (ContextMixin.sol, lines 10-21). So every function that uses _msgSender (safeTransferFrom, safeBatchTransferFrom, setApprovalForAll, and the role functions) can be called either directly or through a signed relay. Under EIP-8151 ecrecover returns nothing for a user whose account has real code, so the require fails and the relay reverts for that user; direct calls are unchanged. There is no pause, deadline or role check on the relay path. The guards that hold at the block: mint and mintBatch need PREDICATE_ROLE, which the constructor's predicate address holds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify (lines 88-104) compares only the ecrecover result with the named user.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with no gas argument, and the relay call forwards all gas (line 60).
- Ruled out: a signature another party relies on later: the signature is checked in the same call that uses it, with a per-user nonce.
- Ruled out: an upgrade path: the code has no upgradeTo function and the EIP-1967 implementation slot is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
