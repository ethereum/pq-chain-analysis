---
id: trippyloot-bac1dc8a-signed-shortcut-lost
format: 2
title: TrippyLoot holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A relayed call stops for a holder whose account takes real code; the same call sent directly still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  name: TrippyLoot
  code: verified
  code_url: https://etherscan.io/address/0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders whose accounts take real code to send transfers and approvals directly instead of signing relayed
  calls.
evidence_level: source
checks:
- id: verify
  source: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  file: TrippyLoot.sol
  lines:
  - 1664
  - 1666
  has: signer ==
  says: verify accepts the signature only when ecrecover returns the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: require-verify
  source: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  file: TrippyLoot.sol
  lines:
  - 1613
  - 1616
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction reverts unless verify passes
  for:
  - evidence-1
- id: relay
  source: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  file: TrippyLoot.sol
  lines:
  - 1628
  - 1630
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed calldata is run on the contract itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  file: TrippyLoot.sol
  lines:
  - 1479
  - 1491
  has: sender = payable(msg.sender);
  says: for any caller other than the contract itself, the acting user is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  file: TrippyLoot.sol
  line: 825
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a holder moves its own tokens by calling safeTransferFrom itself
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  file: TrippyLoot.sol
  line: 797
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: a holder sets approvals by calling setApprovalForAll itself
  for:
  - action
- id: selector-meta
  selector: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has executeMetaTransaction
  for:
  - what
- id: domain
  call: '0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24'
  fn: getDomainSeperator()(bytes32)
  is: '0x8b9c10c76adf40fc7ad1662db5ddcb042be5c106b691a3f3feb4198944800405'
  says: the EIP-712 domain separator is set at the block, so signed calls can verify
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bac1dc8a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TrippyLoot NFT: executeMetaTransaction checks the holder''s signature with ecrecover only (no
    ERC-1271 path), open with no gate; holders keep direct transfers and approvals since _msgSender is the caller.
    PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only signed path beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "ff0aa3da7640a6d9ad664365a3ad15b86da1a057a85799c39bfd3e714192092c"
related: []
---

## What happens

TrippyLoot, an ERC-1155 collection, runs a call for a user who signed it with ECDSA, so a relayer can pay the gas. A user whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24#code) runs a call only if ecrecover returns the user named in it.
- [_msgSender](https://etherscan.io/address/0xbac1dc8a3f8567dfe81dd21c11ae533637ae8b24#code) is the caller for a direct call, so transfers and approvals need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1600-1634) builds a MetaTransaction from the user's nonce, address and calldata, and requires verify (lines 1656-1672): signer == ecrecover(EIP-712 hash, v, r, s). It then calls itself with the user's address appended. msgSender (ContextMixin, lines 1478-1494) reads that appended address when the caller is the contract itself, else returns msg.sender; ERC1155Tradable overrides _msgSender with it, so ERC1155 transfers, approvals, creator functions and onlyOwner all see the user. Called directly, the same functions see msg.sender and need no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for it and only the relayed path is lost. The domain separator is set at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, so a signer with real code has no signed path.
- Ruled out: a fixed gas amount: verify calls ecrecover as a Solidity builtin with all gas forwarded.
- Ruled out: a signature another party holds and acts on later: each meta-transaction is checked and executed in the same call, and the nonce is bumped.
- Ruled out: unused address: the dossier lists 17 transactions to it in the 90 days to the block; the owner 0xe17f…d4f9 has no code and nonce 352 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
