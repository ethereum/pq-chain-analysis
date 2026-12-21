---
id: svault-05b21522-rotate-signer-before-migrating
format: 2
title: Swap vault's payouts stop if its signing keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the withdrawer or authorizer key's account takes real code; the owner can set new keys.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  name: "SVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05b21522d4dfa274be480c02fbe4cdc15f1aad89#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x141240e159d5eb89039e01e2c289f470d75e8e4c"
value:
  usd: 675324
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set fresh withdrawer and authorizer keys with setWithdrawer and setAuthorizer before the current keys take real code.
evidence_level: source
checks:
- id: recover
  source: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  file: src/SVault.sol
  lines: [215, 216]
  has: "(address recovered,,) = ECDSA.tryRecoverCalldata(_hashTypedDataV4(_structHash), _signature); if (recovered == address(0) || recovered != _signer) revert InvalidSignature();"
  says: every signed operation recovers its signer with ECDSA only
  for: [what, evidence-1]
- id: withdraw-signed
  source: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  file: src/SVault.sol
  line: 147
  has: "_checkSignature(withdrawer, keccak256(abi.encode(WITHDRAWAL_TYPEHASH, _withdrawal)), _signature);"
  says: withdrawals need the withdrawer's signature
  for: [what, evidence-1]
- id: deliver-signed
  source: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  file: src/SVault.sol
  line: 133
  has: "_checkSignature(withdrawer, keccak256(abi.encode(DELIVERY_TYPEHASH, _delivery)), _signature);"
  says: so do deliveries
  for: [what]
- id: quote-signed
  source: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  file: src/SVault.sol
  line: 204
  has: "_checkSignature(authorizer, keccak256(abi.encode(QUOTE_TYPEHASH, _quote)), _signature);"
  says: deposits need a quote signed by the authorizer
  for: [what]
- id: set-withdrawer
  source: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  file: src/SVault.sol
  line: 79
  has: "function setWithdrawer(address _withdrawer) public virtual onlyOwner {"
  says: the owner replaces the withdrawer
  for: [justification, action]
- id: set-authorizer
  source: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  file: src/SVault.sol
  line: 73
  has: "function setAuthorizer(address _authorizer) public virtual onlyOwner {"
  says: and the authorizer
  for: [justification, action]
- id: no-1271
  bytecode: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: withdrawer
  call: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  fn: withdrawer()(address)
  is: "0xb18cbe9633f16c2b2cdbf59285a46ff00bfd7a2b"
  says: the withdrawer is 0xb18c...7a2b
  for: [evidence-2]
- id: authorizer
  call: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  fn: authorizer()(address)
  is: "0x81b829cd7255f250f66a95c70aa6db9335266325"
  says: the authorizer is 0x81b8...6325
  for: [evidence-2]
- id: withdrawer-code
  code: "0xb18cbe9633f16c2b2cdbf59285a46ff00bfd7a2b"
  is: empty
  says: the withdrawer key's account has no code
  for: [justification]
- id: authorizer-code
  code: "0x81b829cd7255f250f66a95c70aa6db9335266325"
  is: empty
  says: nor does the authorizer's
  for: [justification]
- id: owner
  call: "0x05b21522d4dfa274be480c02fbe4cdc15f1aad89"
  fn: owner()(address)
  is: "0x141240e159d5eb89039e01e2c289f470d75e8e4c"
  says: the owner is 0x1412...8e4c, a contract
  for: [evidence-2, action]
- id: owner-code
  code: "0x141240e159d5eb89039e01e2c289f470d75e8e4c"
  is: contract
  says: the owner is a contract
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: every signed operation recovers with ECDSA only; both keys have no code and the owner can set fresh ones."
  claims: "dd91074b65858d0c690025692865d74118ad5dd7fc83cbfc4a13a676b1a9eedc"
related: []
---

## What happens

This vault takes deposits on quotes signed by its authorizer key and pays out on deliveries and withdrawals signed by
its withdrawer key, recovered with ECDSA only. If either key's account takes real code, its signatures stop counting
until the owner sets a new key.

## Evidence

- [Every signed operation](https://etherscan.io/address/0x05b21522d4dfa274be480c02fbe4cdc15f1aad89#code) recovers its signer with ECDSA; withdrawals and
  deliveries need the withdrawer, deposits the authorizer.
- [The vault](https://etherscan.io/address/0x05b21522d4dfa274be480c02fbe4cdc15f1aad89#readContract) names both keys, plain accounts, and an owner that can
  replace them.

## Reviewer notes

### Mechanism

_checkSignature (lines 214-217) recovers an EIP-712 digest with OpenZeppelin's ECDSA.tryRecoverCalldata and requires
the expected signer. deposit and swapAndDeposit use it on the authorizer's quote (line 204); deliver and withdraw, run
by relayers, on the withdrawer's payout (lines 133, 147). Under EIP-8151 a key whose account has real code is not
recovered, so its operations stop. setAuthorizer and setWithdrawer are the owner's (lines 73-83).

### Checks

- Header facts at block 26,590,000; row 651 of the post-snapshot rows (#465, task #600), family `0xc7c43243`.
- The withdrawer key has nonce 410, the authorizer key nonce 0; neither has code. The owner is a contract.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #600).
