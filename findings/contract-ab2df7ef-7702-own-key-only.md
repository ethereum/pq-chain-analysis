---
id: contract-ab2df7ef-7702-own-key-only
format: 2
title: This account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  code: verified
  code_url: https://etherscan.io/address/0x7c27e3aecbf42879b64d76f604dc3430f4886462#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  is: delegation
  target: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  says: the account's code is a 23-byte EIP-7702 delegation to the relay proxy at 0x7c27e3ae
  for:
  - action
  - evidence-3
  - justification
  - what
- id: slot
  storage: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the account's EIP-1967 implementation slot is empty
  for:
  - what
- id: proxy-impl
  storage: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  says: the relay proxy's implementation slot holds IthacaAccount at 0xa928ab21
  for:
  - what
- id: proxy-admin
  storage: '0x7c27e3aecbf42879b64d76f604dc3430f4886462'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the relay proxy's admin slot is zero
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
- id: name-src
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  line: 29
  has: contract IthacaAccount is IIthacaAccount, EIP712, GuardedExecutor {
  says: the logic contract is named IthacaAccount
  for:
  - evidence-1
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
- id: ecdsa
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: lib/solady/src/utils/ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the signature check calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: ecdsa-revert
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 87
  - 108
  has: mstore(0x00, 0x8baa579f) // `InvalidSignature()`.
  says: on empty output from the precompile the recovery reverts with InvalidSignature
  for:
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
  - justification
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
- id: keys
  call: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  fn: keyCount()(uint256)
  args: []
  is: '0'
  says: the account has no authorized keys at the block
  for:
  - evidence-3
  - what
- id: wrapped
  call: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200'
  reverts_with: '0xe57b6304'
  says: a wrapped signature reverts with KeyDoesNotExist because no stored key exists
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - evidence-3
- id: nonce
  nonce: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - notes
- id: used
  call: '0xab2df7efce97e21182b1b97699ec2962cc707e0f'
  fn: getNonce(uint192)(uint256)
  args:
  - 0
  is: '3'
  says: the account's nonce sequence 0 stands at 3
  for:
  - notes
- id: isvalid-src
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  line: 275
  has: (bool isValid, bytes32 keyHash) = unwrapAndValidateSignature(digest, signature);
  says: ERC-1271 isValidSignature validates through unwrapAndValidateSignature
  for:
  - notes
- id: exec-src
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  has: (bool isValid, bytes32 keyHash) = unwrapAndValidateSignature(
  says: the execute path validates its signature with unwrapAndValidateSignature
  lines:
  - 679
  - 712
  for:
  - notes
- id: exec-orch
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  has: if (msg.sender == ORCHESTRATOR) {
  says: the orchestrator workflow requires msg.sender to be the orchestrator
  lines:
  - 679
  - 687
  for:
  - notes
- id: exec-self
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: the empty-opData execute workflow requires msg.sender to be the account itself
  lines:
  - 694
  - 702
  for:
  - notes
- id: auth-src
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/IthacaAccount.sol
  line: 306
  has: function authorize(Key memory key) public virtual onlyThis returns (bytes32 keyHash) {
  says: authorize, which adds keys, is onlyThis
  for:
  - what
- id: onlythis-src
  source: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  file: src/GuardedExecutor.sol
  lines:
  - 682
  - 685
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: onlyThis requires msg.sender to be the account itself
  for:
  - what
- id: vouch-absent
  bytecode: '0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e'
  has: 0a49df071b52ad385cf3b868cfb9a22dcb15cf05316eb181a1c94a3b7ef68e19
  absent: true
  says: the implementation bytecode carries no EIP-8151 vouch prefix
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless it vouches; a delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab2df7ef, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegating through Solady EIP7702Proxy 0x7c27e3ae to IthacaAccount 0xa928ab21: the
    proxy''s default implementation is read from the account''s EIP-1967 slot (empty) and its EOA workflow falls
    back to the immutable default; unwrapAndValidateSignature accepts a 64/65-byte signature only when ECDSA.recoverCalldata
    == address(this), with no stored keys (keyCount 0) and no other path; ecrecover forwards all gas. PQ-20 migration
    notice, INFORMATIONAL, liveness: the account holds no ETH at the block and value is $0 (unpriced tokens not
    read). Keep the delegation or move to logic with another key. Refuter agreed. Fixed the source-check line ranges
    to [679,712], [679,687] and [694,702] so they match both the Sourcify and Routescan line numbering (the gate
    read the Routescan source where the call is at line 712); re-checked and the verifier accepted; confirmed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: the 23-byte EIP-7702 delegation falls back to IthacaAccount, whose own-key-only check (keyCount 0) stops validating under EIP-8151 if it takes real code; no duplicate."
  claims: "454ec8d581a10d40f005dc4e8bb66eeec01edae602269aa13a5666fa90282511"
related: []
---

## What happens

This account delegates by EIP-7702 to a relay proxy running IthacaAccount logic. Its signature check accepts only a signature recovering to the account itself; no stored keys. If it takes this logic as real code, its own key stops validating and it cannot send transactions, so it stops working.

## Evidence

- The [IthacaAccount logic](https://etherscan.io/address/0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e#code) accepts a 64- or 65-byte signature only when it recovers to the account itself.
- At a test account with this delegation, [unwrapAndValidateSignature](https://etherscan.io/address/0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e#code) accepts its own key and refuses another.
- The [account](https://etherscan.io/address/0xab2df7efce97e21182b1b97699ec2962cc707e0f) delegates to the relay proxy, holds no ETH at the block and has no stored keys.

## Reviewer notes

### Mechanism

Account 0xab2df7efce97e21182b1b97699ec2962cc707e0f holds a 23-byte EIP-7702 delegation to the Solady EIP7702Proxy at 0x7c27e3aecbf42879b64d76f604dc3430f4886462. The account's EIP-1967 implementation slot is empty, so the proxy's EOA workflow falls back to its immutable default implementation 0xa928ab21cab2366d5e0ef73c68f85a6dc7d0cb9e (IthacaAccount) and delegatecalls it. IthacaAccount.unwrapAndValidateSignature (src/IthacaAccount.sol lines 506-507) returns ECDSA.recoverCalldata(digest, signature) == address(this) for 64- or 65-byte signatures. keyCount() is 0 at the block, so no stored key is authorized; authorize is onlyThis. ECDSA.recoverCalldata calls the ecrecover precompile (address 1) with all remaining gas (ECDSA.sol line 104) and reverts InvalidSignature when the precompile returns empty output (lines 87-108). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, while an EIP-7702 delegation still recovers; if the account takes this logic as real code its own key no longer validates, and EIP-3607 stops it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No stored key path: keyCount() is 0; a wrapped signature reverts KeyDoesNotExist; authorize (IthacaAccount.sol line 306) is onlyThis (GuardedExecutor.sol lines 682-685).
- Ruled out: No ERC-1271 alternative: isValidSignature (line 275) calls unwrapAndValidateSignature, so it accepts the same own-key signature.
- Ruled out: No direct path: execute reaches _execute (ERC7821.sol line 101); its branches trust the orchestrator (line 679), require a self-call (line 694), or check the signature with unwrapAndValidateSignature (lines 704-707).
- Ruled out: No orchestrator bypass: the orchestrator 0x36A7Cd5b1F475122A2b52580FC8e170A2Cd312eF verifies intents through the account's unwrapAndValidateSignature (Orchestrator.sol lines 710-731).
- Ruled out: No fixed gas: ECDSA.recoverCalldata forwards all remaining gas (ECDSA.sol line 104), and a delegation still recovers under EIP-8151, so nothing fails with nobody migrating.
- Ruled out: In use: nonce 1 and nonce sequence 0 at 3 (getNonce(0)); it holds no ETH at the block.
- Ruled out: Value $0 at the block (no ETH, no priced tokens); unpriced token holdings were not read, so the card does not claim the account holds nothing.
- Ruled out: Not an unused implementation: the address is an EOA whose 23-byte code is the delegation; the proxy and implementation run for it.
- Ruled out: The amended text's vouch does not help: the implementation bytecode carries no vouch prefix, and this logic never writes the vouch slot.
- Ruled out: Other accounts on the same relay proxy are their own rows.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
