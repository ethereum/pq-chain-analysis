---
id: contract-b38fa778-7702-own-key-only
format: 2
title: Account's funds lock if it takes IthacaAccount logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5'
  code: verified
  code_url: https://etherscan.io/address/0x7c27e3aecbf42879b64d76f604dc3430f4886462#code
  copies: 3180
  family: '0x6986d19cae90e97fabbe261be00a02dcdd056940a294cb9b7926ce9e0d3592f2'
value:
  usd: 6
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5'
  is: delegation
  target: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  says: the account's code is a 23-byte EIP-7702 delegation to the relay proxy 0x7c27e3ae
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
  - whose
- id: slot
  storage: '0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the account's EIP-1967 implementation slot is empty
  for:
  - what
- id: proxy-admin
  storage: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the relay proxy's admin slot is zero
  for:
  - what
- id: proxy-impl
  storage: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  says: the relay proxy's implementation slot holds IthacaAccount at 0xa928ab21
  for:
  - what
- id: default-impl
  bytecode: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  has: 000000000000000000000000a928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e
  says: the relay proxy's runtime code carries 0xa928ab21 as its default implementation
  for:
  - what
- id: proxy-src
  source: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  file: src/accounts/EIP7702Proxy.sol
  lines:
  - 52
  - 63
  has: defaultImplementation := mul(lt(initialAdmin, iszero(iszero(initialImplementation))), initialImplementation)
  says: the proxy sets its default implementation from the initial one only when admin is zero
  for:
  - what
- id: proxy-fb
  source: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  file: src/accounts/EIP7702Proxy.sol
  lines:
  - 116
  - 137
  has: implementation := defaultImplementation
  says: for a delegation, the proxy reads the account's implementation slot and falls back to its default
  for:
  - what
- id: src
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  lines:
  - 501
  - 508
  has: if (LibBit.or(signature.length == 64, signature.length == 65)) { return (ECDSA.recoverCalldata(digest, signature)
    == address(this), 0);
  says: a 64- or 65-byte signature is valid only when it recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  call: '0xd2431ca38735c2fd438e2caa23f094191d89675b'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe4156345e894b3a2497fcc9cd7f3df81fb3df05e6988295acdff25f99ee760486f25b7c0ad6006a13bcfa2bb24c6fcaec2f1847e4527a0349de92e4aeca8d9b41b'
  is:
  - 'true'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0xef01007c27e3aecbf42879b64d76f604dc3430f4886462'
  says: at a test account with this delegation, the account's own key is accepted
  for:
  - evidence-2
  - what
- id: other
  call: '0xd2431ca38735c2fd438e2caa23f094191d89675b'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xd6aed48f318b60a2324162c61e7952de2b169deb1f75e8aaf4654eeeb500e2cd7e0eccc4513ca73402a70c8fb107c35b410576c544c41412a52bae243140fbdc1b'
  is:
  - 'false'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0xef01007c27e3aecbf42879b64d76f604dc3430f4886462'
  says: at the same test account, another key's signature is refused
  for:
  - evidence-2
  - what
- id: keys
  call: '0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5'
  fn: getKeys()((uint40,uint8,bool,bytes)[],bytes32[])
  args: []
  is:
  - []
  - []
  says: the account has no stored keys authorized at the block
  for:
  - evidence-3
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5'
  is: '3295813157476685'
  says: the account holds 0.003295813157476685 ETH at the block
  for:
  - evidence-3
  - what
  - whose
- id: nonce
  nonce: '0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5'
  is: 1
  says: the account's nonce at the block is 1
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b38fa778, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account running IthacaAccount logic through relay proxy 0x7c27e3ae to default implementation
    0xa928ab21; getKeys() is empty at the block, and its own-key signature checks recover the account itself, so
    if it takes this logic as real code its key stops recovering and its 0.0033 ETH locks. Migration notice PQ-20,
    INFORMATIONAL, funds-locked; the signature checks are eth_call overrides on a test account carrying the same
    delegation. Refuter agreed with every part. The verify_card check rejected the src check line range (506-507,
    the Blockscout-formatted source) because the Sourcify source has the own-key check at 501-502; widened the range
    to 501-508 so both versions match, and re-checked.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the account is a 23-byte EIP-7702 delegation via proxy 0x7c27e3ae to IthacaAccount 0xa928ab21, getKeys() is empty, its 65-byte own-key check is the only path, and it holds 0.0033 ETH."
  claims: "331b57b54dead2e0877a0977b8de4b72d08bf47ee731bfc9acf2803592612f2f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 3,180) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "bf8ffd904334f52e307a9b106c3b0adb1fb4eff1dbe62287f8f8962fc01ee240"
related: []
---

## What happens

This account is an EIP-7702 delegation to a relay proxy running IthacaAccount logic. The logic accepts a signature only when it recovers to the account itself; it has no stored keys. If it takes this logic as real code, its key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [IthacaAccount logic](https://etherscan.io/address/0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e#code) accepts a 65-byte signature only when it recovers to the account itself.
- At a test account given this delegation, [unwrapAndValidateSignature](https://etherscan.io/address/0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e#code) accepts the account's own key and refuses another.
- The [account](https://etherscan.io/address/0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5) delegates to the relay proxy, holds 0.003295813157476685 ETH and has no stored keys.

## Reviewer notes

### Mechanism

Account 0xb38fa7787e6aaf3773d31517d112e8cfe39d16e5 holds a 23-byte EIP-7702 delegation to the Solady EIP7702Proxy at 0x7c27e3aecbf42879b64d76f604dc3430f4886462. The account's EIP-1967 implementation slot is empty, so the proxy's EOA workflow uses its immutable default implementation, 0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e (IthacaAccount), which its runtime code carries (its constructor stored the same address as initial implementation and admin zero), and delegatecalls it. IthacaAccount.unwrapAndValidateSignature (src/IthacaAccount.sol lines 506-507) returns ECDSA.recoverCalldata(digest, signature) == address(this) for 64- or 65-byte signatures. getKeys() on the account is empty, so no stored key (P256, WebAuthnP256, Secp256k1, External) is authorized; authorize is onlyThis. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, while an EIP-7702 delegation still recovers; if the account takes this logic as real code its own key's signature fails, and EIP-3607 stops an account with code sending transactions, so the ETH it holds locks. The amended text's vouch does not help: only the account's own code can write the transient slot, and this logic never does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No stored key path: getKeys() on the account returns empty arrays at the block, and authorize (IthacaAccount.sol line 306) is onlyThis; GuardedExecutor.onlyThis (line 682) requires msg.sender == address(this).
- Ruled out: No ERC-1271 alternative: isValidSignature (IthacaAccount.sol line 275) calls unwrapAndValidateSignature, so it accepts the same own-key signature and nothing else without a stored key.
- Ruled out: No direct path: execute (ERC7821.sol line 73) routes to _execute, which requires the orchestrator, a self-call, or unwrapAndValidateSignature (IthacaAccount.sol lines 681-720); the orchestrator's _verify calls unwrapAndValidateSignature on the account (Orchestrator.sol line 727).
- Ruled out: No fixed gas amount: recovery uses Solidity ECDSA.recoverCalldata, which forwards gas; an EIP-7702 delegation still recovers under EIP-8151, so nothing fails with nobody migrating.
- Ruled out: The address is in use: it holds 0.003295813157476685 ETH, has nonce 1, and its code is a 23-byte delegation; the dossier listed no copies.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 3,180, every account on the delegate at block 26,438,999 (#3670).
