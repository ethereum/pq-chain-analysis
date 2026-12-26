---
id: simpleaccount-dfca25a7-signed-shortcut-lost
format: 2
title: Smart account's owner loses signed operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfca25a7250bafac013c3bb9a3640c781e95765e'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 20
  family: f9825a2e7b4ae61f6ce0179343f662d8
  upgradeable: 'yes'
  admin: '0xee933252c346fd09e81df6eb1d6b4824c92268c5'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner's account to real code, switch to calling the account directly; an EIP-7702 delegation
  keeps signatures working.
evidence_level: source
checks:
- id: sig
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation is valid only when the ECDSA-recovered address is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: exec-owner
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute and executeBatch also accept a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: only-owner
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: upgrades are allowed for the owner calling directly or the account itself
  for:
  - evidence-2
  - justification
- id: owner
  call: '0xdfca25a7250bafac013c3bb9a3640c781e95765e'
  fn: owner()(address)
  is: '0xee933252c346fd09e81df6eb1d6b4824c92268c5'
  says: the account's stored owner at the block
  for:
  - what
  - whose
- id: owner-code
  code: '0xee933252c346fd09e81df6eb1d6b4824c92268c5'
  is: empty
  says: the owner is a plain EOA at the block
  for:
  - action
- id: ep
  call: '0xdfca25a7250bafac013c3bb9a3640c781e95765e'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account trusts the EntryPoint v0.8 at 0x4337084d
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdfca25a7250bafac013c3bb9a3640c781e95765e'
  is: 0
  says: the account holds no ETH at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdfca25a7250bafac013c3bb9a3640c781e95765e'
  is: 10586892
  says: the account holds 10.586892 USDC at the block
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfca25a7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The SimpleAccount v0.8 family''s parent (implementation 0x28426d75): user operations run only when
    ECDSA recovers the owner 0xee933252 (no code), with no ERC-1271 path; the owner can still call execute, executeBatch
    and upgrade directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds
    about 10.59 USDC and no ETH. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner and its lack of code. PQ-19 at INFORMATIONAL fits."
  claims: "8e37f7bae8b1e263554b83dd401aff9c5654bc9bc77ceb7e1ce7bd3467cdb452"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "41dd8f3bb9b68f3233b08c341783764e13f3abd556b44236aa6aea67854ff616"
related: []
---

## What happens

This smart account runs an ERC-4337 operation only when its owner signs it with ECDSA; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) compares the ECDSA-recovered address with the stored owner.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also accepts a direct call from the owner, and the owner alone can upgrade the account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to SimpleAccount (EntryPoint v0.8). validateUserOp (BaseAccount, called only by the entry point 0x4337084d...) calls _validateSignature, which returns SIG_VALIDATION_FAILED unless ECDSA.recover(userOpHash, signature) equals the stored owner (SimpleAccount line 77). execute and executeBatch accept the entry point or the owner as msg.sender (line 69); upgrades and withdrawDepositTo accept the owner or the account itself (line 49). No function changes the owner other than an upgrade by the owner. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations fail validation; the owner keeps the direct path through execute and upgradeToAndCall. At the block the owner 0xee933252 is a plain EOA (no code, nonce 1).

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature has none (line 77), but the direct call from the owner covers the same acts (line 69).
- Ruled out: unused implementation: this address is the proxy; its implementation slot points at 0x28426d75 and it has its own owner set at the block.
- Ruled out: a rated issue: OpenZeppelin ECDSA recovers through a staticcall with all gas, so no gas amount is fixed; the dossier lists no replays or failing transactions.
- Ruled out: signer-upgrade-only, the old root issue: the owner can still act by a direct call, so nothing is locked and only the signed shortcut is lost.
- Ruled out: other copies of this code (the family's other addresses) are judged on their own rows; this card is about this address only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
