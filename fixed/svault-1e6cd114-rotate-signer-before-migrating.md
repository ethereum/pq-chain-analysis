---
id: svault-1e6cd114-rotate-signer-before-migrating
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
  address: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  name: "SVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e6cd114a23acac0d35c72763d260b003b3f2125#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4adbcfbfed3f8b90e330072d13f0a0d724e547f5"
value:
  usd: 28
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set fresh withdrawer and authorizer keys with setWithdrawer and setAuthorizer before the current keys take real code.
evidence_level: source
checks:
- id: recover
  source: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  file: src/SVault.sol
  lines: [215, 216]
  has: "(address recovered,,) = ECDSA.tryRecoverCalldata(_hashTypedDataV4(_structHash), _signature); if (recovered == address(0) || recovered != _signer) revert InvalidSignature();"
  says: every signed operation recovers its signer with ECDSA only
  for: [what, evidence-1]
- id: withdraw-signed
  source: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  file: src/SVault.sol
  line: 147
  has: "_checkSignature(withdrawer, keccak256(abi.encode(WITHDRAWAL_TYPEHASH, _withdrawal)), _signature);"
  says: withdrawals need the withdrawer's signature
  for: [what, evidence-1]
- id: deliver-signed
  source: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  file: src/SVault.sol
  line: 133
  has: "_checkSignature(withdrawer, keccak256(abi.encode(DELIVERY_TYPEHASH, _delivery)), _signature);"
  says: so do deliveries
  for: [what]
- id: quote-signed
  source: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  file: src/SVault.sol
  line: 204
  has: "_checkSignature(authorizer, keccak256(abi.encode(QUOTE_TYPEHASH, _quote)), _signature);"
  says: deposits need a quote signed by the authorizer
  for: [what]
- id: set-withdrawer
  source: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  file: src/SVault.sol
  line: 79
  has: "function setWithdrawer(address _withdrawer) public virtual onlyOwner {"
  says: the owner replaces the withdrawer
  for: [justification, action]
- id: set-authorizer
  source: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  file: src/SVault.sol
  line: 73
  has: "function setAuthorizer(address _authorizer) public virtual onlyOwner {"
  says: and the authorizer
  for: [justification, action]
- id: no-1271
  bytecode: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: withdrawer
  call: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  fn: withdrawer()(address)
  is: "0xd6533fd0923fa7687686023b0ad34073d63c083e"
  says: the withdrawer is 0xd653...083e
  for: [evidence-2]
- id: authorizer
  call: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  fn: authorizer()(address)
  is: "0x5a611d672d97efcd3c6cb8fd5c2372d7694e8d72"
  says: the authorizer is 0x5a61...8d72
  for: [evidence-2]
- id: withdrawer-code
  code: "0xd6533fd0923fa7687686023b0ad34073d63c083e"
  is: empty
  says: the withdrawer key's account has no code
  for: [justification]
- id: authorizer-code
  code: "0x5a611d672d97efcd3c6cb8fd5c2372d7694e8d72"
  is: empty
  says: nor does the authorizer's
  for: [justification]
- id: owner
  call: "0x1e6cd114a23acac0d35c72763d260b003b3f2125"
  fn: owner()(address)
  is: "0x4adbcfbfed3f8b90e330072d13f0a0d724e547f5"
  says: the owner is 0x4adb...47f5
  for: [evidence-2, action]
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (SVault.sol 215-216) recovers with ECDSA only, no 1626ba7e; deposits, deliveries and withdrawals all use it; setAuthorizer and setWithdrawer are onlyOwner."
  claims: "57db3c1335f08777b69826232875a79c26e485351abe9dcc7a42b873a38eec3a"
related: []
---

## What happens

This vault takes deposits on quotes signed by its authorizer key and pays out on deliveries and withdrawals signed by
its withdrawer key, recovered with ECDSA only. If either key's account takes real code, its signatures stop counting
until the owner sets a new key.

## Evidence

- [Every signed operation](https://etherscan.io/address/0x1e6cd114a23acac0d35c72763d260b003b3f2125#code) recovers its signer with ECDSA; withdrawals and
  deliveries need the withdrawer, deposits the authorizer.
- [The vault](https://etherscan.io/address/0x1e6cd114a23acac0d35c72763d260b003b3f2125#readContract) names both keys, plain accounts, and an owner that can
  replace them.

## Reviewer notes

### Mechanism

_checkSignature (lines 214-217) recovers an EIP-712 digest with OpenZeppelin's ECDSA.tryRecoverCalldata and requires
the expected signer. deposit and swapAndDeposit use it on the authorizer's quote (line 204); deliver and withdraw, run
by relayers, on the withdrawer's payout (lines 133, 147). Under EIP-8151 a key whose account has real code is not
recovered, so its operations stop. setAuthorizer and setWithdrawer are the owner's (lines 73-83). The same code is
filed for another deployment as `svault-05b21522-rotate-signer-before-migrating`.

### Checks

- Header facts at block 26,590,000; row 616 of the post-snapshot rows (#465, task #604), family `0xb71eec13`.
- The withdrawer key has nonce 9, the authorizer key nonce 0, the owner nonce 1; none has code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
