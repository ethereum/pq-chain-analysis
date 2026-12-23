---
id: accaproxy-5bf110cd-signed-shortcut-lost
format: 2
title: Biconomy smart account loses signed operations if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the owner's account takes real code, and the owner keeps a direct call and can replace
  the key.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  name: AccaProxy
  code: verified
  code_url: https://etherscan.io/address/0x00006b7e42e01957da540dc6a8f7c30c4d816af5#code
  proxy_of: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x181f3b14df228a188d78bea160ab783ae7c82d3b'
value:
  usd: 10
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate the owner key with setOwner before the key's account takes real code; executeCall from the owner
  keeps working either way.
evidence_level: source
checks:
- id: impl
  storage: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  slot: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  is: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  says: 'the proxy stores its implementation at the slot equal to its own address: Biconomy''s SmartAccount'
  for:
  - proxy_of
- id: proxycode
  code: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  is: contract
  bytes: 95
  says: the address runs a 95-byte delegation proxy, not an EIP-7702 delegation
  for:
  - notes
- id: owner
  call: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  fn: owner()(address)
  is: '0x181f3b14df228a188d78bea160ab783ae7c82d3b'
  says: the account's one stored owner key at the block
  for:
  - whose
- id: ownerplain
  code: '0x181f3b14df228a188d78bea160ab783ae7c82d3b'
  is: empty
  says: the owner is a plain address, not an account with code
  for:
  - whose
- id: ownernonce
  nonce: '0x181f3b14df228a188d78bea160ab783ae7c82d3b'
  is: 0
  says: the owner has never sent a transaction; it has only signed operations
  for:
  - notes
- id: entrypoint
  call: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account's entry point is the canonical v0.6 one
  for:
  - notes
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  - 0
  is: 14
  says: the entry point counts 14 operations executed for this account
  for:
  - what
- id: userop
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/BaseSmartAccount.sol
  lines:
  - 63
  - 73
  has: validationData = _validateSignature(userOp, userOpHash);
  says: only the entry point may call validateUserOp, and it hands the operation to the signature check
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 732
  - 754
  has: if (owner != hash.recover(userOp.signature))
  says: the operation passes only when ECDSA recovers the stored owner; a mismatch returns SIG_VALIDATION_FAILED;
    no ERC-1271 on the path
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: direct
  call: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  data: '0x9e5d4c49000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x181f3b14df228a188d78bea160ab783ae7c82d3b'
  is: 0x
  says: the owner executes a call from the account directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: directother
  call: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  data: '0x9e5d4c49000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x65b7a78e'
  says: any other address is refused when it calls the account's execute functions
  for:
  - evidence-2
  - whose
- id: executesrc
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 123
  - 126
  has: if (msg.sender != address(entryPoint()) && msg.sender != owner)
  says: executing from the account takes only the entry point or the owner, with no signature
  for:
  - evidence-2
- id: execfn
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 637
  - 643
  has: _requireFromEntryPointOrOwner();
  says: executeCall, the function a user operation runs, sits behind that guard
  for:
  - evidence-2
- id: setowner
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 112
  - 147
  has: function setOwner(address _newOwner) public mixedAuth
  says: the owner, or the account itself, replaces the key with a direct call
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 603
  - 612
  has: function transfer(address payable dest, uint256 amount) external onlyOwner
  says: the owner also moves ETH out by a direct call that forwards all gas
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  is: '4086923249877932'
  says: the account holds about 0.0041 ETH at the block
  for:
  - evidence-3
  - whose
- id: deposit
  call: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  fn: getDeposit()(uint256)
  is: '3302813335543077'
  says: the account's gas deposit at the entry point is about 0.0033 ETH
  for:
  - evidence-3
- id: nomodules
  call: '0x5bf110cd070d0e0747e5d87787a01debc75ac92e'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 3
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is registered, so the module branch of the signature check never decides
  for:
  - evidence-1
  - what
- id: upgradeimpl
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 154
  - 166
  has: sstore(address(), _implementation)
  says: updateImplementation (owner or self) writes the same slot the proxy reads, so the owner can change the implementation
  for:
  - upgradeable
- id: erc1271
  source: '0x00006b7e42e01957da540dc6a8f7c30c4d816af5'
  file: contracts/smart-contract-wallet/SmartAccount.sol
  lines:
  - 766
  - 781
  has: ISignatureValidator(owner).isValidSignature(
  says: the wallet's own ERC-1271 is a separate outward check; with a coded owner it forwards to the owner
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5bf110cd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Biconomy''s SmartAccount behind this AccaProxy validates ERC-4337 operations only on the stored
    owner''s ECDSA signature; the owner keeps direct calls (executeCall, transfer, withdrawDepositTo) and can replace
    the key with setOwner, so the row is the lost signed shortcut, not a stored signer. Re-rooted from rotate-signer-before-migrating
    to signed-shortcut-lost (PQ-19), INFORMATIONAL: the signed path stops when the owner''s account takes real code,
    the direct call keeps working, and the owner is the party that could vouch or replace the key, so no unfixed
    reason; the card is on its way to fixed/. The signed path is live (entry-point nonce 14, the account holds ETH
    and a gas deposit). The author''s draft was accepted as written; the refuter agreed with every part after re-proving
    the direct-call gate on chain.'
- who: "reader-177"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the proxy runs Biconomy's SmartAccount whose validation recovers the single stored owner, the owner keeps direct calls (owner succeeds, another address reverts), the signed path is live at nonce 14, and PQ-19 with no unfixed is right since the owner is both the loser and the party whose account could vouch"
  claims: "9fcd6bdeae8af485a495c1dcba35037fe28736d26e0800489c1a3a8616a21e42"
related: []
---

## What happens

This smart account runs ERC-4337 operations signed by its stored owner key; 14 have gone through. If the owner's account takes real code, the recovery returns nothing and the operations stop; an EIP-7702 delegation keeps working. The owner keeps direct calls (executeCall, transfer); nothing locks.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x00006b7e42e01957da540dc6a8f7c30c4d816af5#code) accepts an operation only when ECDSA recovers the stored owner.
- [executeCall and setOwner](https://etherscan.io/address/0x00006b7e42e01957da540dc6a8f7c30c4d816af5#code) take a plain call from the owner, with no signature (others are refused).
- [The account](https://etherscan.io/address/0x5bf110cd070d0e0747e5d87787a01debc75ac92e) holds about 0.0041 ETH and a 0.0033 ETH gas deposit at the entry point.

## Reviewer notes

### Mechanism

The address runs AccaProxy, a 95-byte proxy that delegates to Biconomy's SmartAccount at 0x00006b7e42e01957da540dc6a8f7c30c4d816af5; the implementation address sits at the storage slot equal to the proxy's own address, written by the proxy's constructor and rewritable by updateImplementation (owner or self). The wallet's single stored owner is 0x181f3b14df228a188d78bea160ab783ae7c82d3b, a plain address with no code that has never sent a transaction. Only the entry point 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 (v0.6) may call validateUserOp, which requires ECDSA over the operation hash to recover the owner; a mismatch returns SIG_VALIDATION_FAILED and the operation is dropped. The branch that lets a registered module validate instead is inert: none is registered. The entry point's nonce for the account is 14, so the signed path is in use. Under the pinned EIP-8151 text, an owner account with real code makes every such operation fail. Under the amended text the owner's own code could vouch for one signature where it runs first, and the owner can replace the key with a direct call (setOwner, owner or self) before or after migrating. Nothing locks either way: executeCall and executeBatchCall_4by sit behind an entry-point-or-owner check, and transfer and withdrawDepositTo are owner-only, so the owner moves the ETH and the gas deposit directly. The wallet's own isValidSignature is a separate outward ERC-1271 check; with a coded owner it forwards to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A locked wallet: executeCall, executeBatchCall_4by, transfer and withdrawDepositTo all accept the owner's direct call (from the owner it succeeds; from any other address it reverts), so the change alone locks nothing.
- Ruled out: A stored-key refusal that must wait for the key to be replaced: the same direct calls keep the whole act open without touching the key, and setOwner replaces it anyway, so the row is the lost signed shortcut, not the stored key.
- Ruled out: An ERC-1271 route on the validation path: none; the path only recovers with ECDSA. The wallet's own isValidSignature is a separate outward check.
- Ruled out: A break with nobody migrating: the recovery gets no fixed gas, and the dossier holds no replay for this account.
- Ruled out: A dormant or closed path: the entry point's nonce for the account is 14 and the account holds ETH and a deposit, so the signed path is live.
- Ruled out: A module deciding validations instead of the owner check: none is registered (the module list is empty).
- Ruled out: An owner that is already an account with code, or an EIP-7702 delegation at the owner: the owner's code is empty and it has never sent a transaction.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
