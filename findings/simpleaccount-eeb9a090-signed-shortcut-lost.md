---
id: simpleaccount-eeb9a090-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  name: "SimpleAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2#code
  proxy_of: "0x8abb13360b87be5eeb1b98647a016add927a136c"
  copies: 426
  family: "0x82a437911149039ccd41779a93168467ac416f8bd62bd32a2790bb258e50027f"
  upgradeable: "yes"
  admin: "0x00e4ec0f0d570841edddf9b08fbe259be57c8aa1"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008abb13360b87be5eeb1b98647a016add927a136c"
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  fn: entryPoint()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: the EntryPoint the wallet trusts is v0.6
  for:
  - notes
- id: ep-nonce
  call: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  fn: getNonce(address,uint192)(uint256)
  args:
  - "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  - 0
  is: "5"
  says: the EntryPoint has run five user operations of this wallet
  for:
  - evidence-3
  - notes
- id: recover
  source: "0x8abb13360b87be5eeb1b98647a016add927a136c"
  file: contracts/samples/SimpleAccount.sol
  lines: [93, 99]
  has: if (owner != hash.recover(userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: "0x8abb13360b87be5eeb1b98647a016add927a136c"
  file: contracts/core/BaseAccount.sol
  lines: [42, 46]
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
- id: no1271
  selector: "0x8abb13360b87be5eeb1b98647a016add927a136c"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: "0x8abb13360b87be5eeb1b98647a016add927a136c"
  file: contracts/samples/SimpleAccount.sol
  lines: [88, 90]
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: "0x8abb13360b87be5eeb1b98647a016add927a136c"
  file: contracts/samples/SimpleAccount.sol
  lines: [133, 136]
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  fn: owner()(address)
  is: "0x00e4ec0f0d570841edddf9b08fbe259be57c8aa1"
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: "0x00e4ec0f0d570841edddf9b08fbe259be57c8aa1"
  is: delegation
  target: "0x490aac77c960b0569c8e446ac7e12490bd44ca1d"
  says: the owner is a key-held account with an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0x00e4ec0f0d570841edddf9b08fbe259be57c8aa1"
  is: 772
  says: the owner has nonce 772
  for:
  - notes
- id: exec-owner
  call: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00e4ec0f0d570841edddf9b08fbe259be57c8aa1"
  is: 0x
  says: the owner can call execute directly and move the wallet's ETH
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: init
  call: "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  data: "0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2"
  is: "1132606352059421"
  says: the wallet holds 0.00113 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature compares the owner with ECDSA.recover, no 1271 branch (93-99); execute takes the owner's direct call (line 89); checks ok."
  claims: "45125ae876404c1efe4baac907717e8643bbf88896becf4eb26b080c0daee9fa"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "2eb12d1fb8feb9d03b6158b1332b15add9f9cd13c05a5d230d564889e47744d3"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner, a key-held account with an EIP-7702 delegation; the owner can also call execute directly. If the owner's account takes real code, they stop: the recovery runs before any code of the owner..

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0x8abb13360b87be5eeb1b98647a016add927a136c) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://sourcify.dev/server/repo-ui/1/0x8abb13360b87be5eeb1b98647a016add927a136c) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.
- The [wallet](https://etherscan.io/address/0xeeb9a0908986ef14089db05111a8a8ed0fdf96b2) holds 0.00113 ETH, and the EntryPoint has run five of its user operations.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x8abb13360b87be5eeb1b98647a016add927a136c (EntryPoint v0.6 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), initialized. validateUserOp (BaseAccount, lines 42-46) calls _validateSignature (SimpleAccount, lines 93-99), which compares the stored owner with ECDSA.recover of the eth-signed user operation hash; there is no code check and no fixed gas. owner is written only by initialize (lines 78-85), which reverts as already initialized; there is no setter. execute and executeBatch (lines 57-71) accept the EntryPoint or a direct call from the owner (line 89), and _authorizeUpgrade (lines 133-136) lets the owner, or the wallet itself, upgrade. The owner 0x00e4ec0f0d570841edddf9b08fbe259be57c8aa1 is a key-held account (nonce 772) delegated by EIP-7702 to 0x490aac77c960b0569c8e446ac7e12490bd44ca1d, which keeps its ECDSA recoveries under the change.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 426 addresses running this proxy code, each its own wallet; this is the family's richest by ETH and stablecoins.
- Ruled out: the row's rotate-the-signer issue: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until it is replaced.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and _validateSignature asks no account.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unused copy: the EntryPoint's nonce for this wallet (key 0) is 5, so it has run user operations.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-18: rewritten for the amended EIP-8151.
