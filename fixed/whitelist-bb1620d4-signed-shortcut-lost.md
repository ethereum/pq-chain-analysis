---
id: whitelist-bb1620d4-signed-shortcut-lost
format: 2
title: Whitelist owners who take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed call stops for an owner whose account takes real code; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  name: Whitelist
  project: securitize
  code: verified
  code_url: https://etherscan.io/address/0xbb1620d4377021a7be05e5787593c9e77ce451a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell owners to call the whitelist functions directly instead of executeAddWallet once their accounts take
  real code.
evidence_level: source
checks:
- id: exec-entry
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 98
  - 104
  has: function executeAddWallet(
  says: executeAddWallet is a public entry point taking a signature, call data and a gas limit
  for:
  - action
  - what
- id: eip712
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 107
  - 121
  has: bytes32 totalHash = keccak256(
  says: executeAddWallet builds an EIP-712 digest from the call data and gas limit
  for:
  - notes
- id: recover
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  line: 123
  has: address recovered = ecrecover(totalHash, _sigV, _sigR, _sigS);
  says: executeAddWallet recovers the signer of the digest with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners-check
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  line: 124
  has: require(owners[recovered], 'Invalid signature per verification');
  says: the recovered address must be in the stored owner set or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: owner-zero
  call: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  fn: owners(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not in the owner set, so an empty recovery reverts
  for:
  - what
- id: no-1271
  bytecode: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: only-owners
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 29
  - 35
  has: owners[msg.sender]
  says: onlyOwners requires the caller to be in the stored owner set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-owner
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 52
  - 54
  has: function addOwner(address _newOwner) public onlyOwners
  says: addOwner adds an owner and is guarded by onlyOwners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-owner
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 56
  - 58
  has: function removeOwner(address _owner) public onlyOwners
  says: removeOwner removes an owner and is guarded by onlyOwners
  for:
  - action
  - evidence-2
  - what
- id: add-wallet
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 66
  - 71
  has: function addWallet(address _wallet, uint256 _blockLimit) public onlyOwners
  says: addWallet whitelists a wallet and is guarded by onlyOwners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-wallet
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 73
  - 77
  has: function removeWalletFromOwner(address _wallet) public onlyOwners
  says: removeWalletFromOwner removes a wallet and is guarded by onlyOwners
  for:
  - action
  - evidence-2
  - what
- id: add-wallet-owner
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 60
  - 64
  has: function addWalletFromOwner(address _wallet) public onlyOwners
  says: addWalletFromOwner whitelists a wallet and is guarded by onlyOwners
  for:
  - action
  - evidence-2
  - what
- id: destination
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  line: 105
  has: address destination = address(this);
  says: executeAddWallet targets this contract itself
  for:
  - what
- id: self-call
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 128
  - 138
  has: success := call(
  says: executeAddWallet calls this contract with the signed data and gas limit
  for:
  - what
- id: constructor-owner
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  lines:
  - 37
  - 39
  has: owners[address(this)] = true;
  says: the constructor makes the contract itself an owner
  for:
  - notes
- id: owner-contract
  call: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  fn: owners(address)(bool)
  args:
  - '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  is: true
  says: the contract itself is in the stored owner set at the block
  for:
  - notes
- id: owner-eoa
  call: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  fn: owners(address)(bool)
  args:
  - '0xb053389939e0631133fc4aefd34b485ca5ff2b65'
  is: true
  says: the owner account 0xb053389939e0631133fc4aefd34b485ca5ff2b65 is in the stored owner set at the block
  for:
  - notes
- id: owner-code
  code: '0xb053389939e0631133fc4aefd34b485ca5ff2b65'
  is: empty
  says: the owner account 0xb053389939e0631133fc4aefd34b485ca5ff2b65 has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xb053389939e0631133fc4aefd34b485ca5ff2b65'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - notes
- id: total-wallets
  call: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  fn: totalWallets()(uint256)
  is: 59
  says: 59 wallets are whitelisted at the block
  for:
  - notes
- id: no-proxy
  storage: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: team
  source: '0xbb1620d4377021a7be05e5787593c9e77ce451a1'
  file: Whitelist.sol
  line: 20
  has: Securitize Wallet Whitelisting for Securitize ID
  says: the verified source names Securitize in its EIP-712 domain name
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bb1620d4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to root issue signed-shortcut-lost (PQ-19, INFORMATIONAL): Whitelist''s signed relayed call
    executeAddWallet recovers an owner with ecrecover (line 123) and requires owners[recovered] (line 124), with
    no ERC-1271 path; every executeAddWallet act is also an onlyOwners direct call, so an owner whose account takes
    real code loses only the signed shortcut, not the act. At block 26,438,999 totalWallets() is 59 and owners include
    the contract itself and EOA 0xb0533899...; refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show executeAddWallet recovers ecrecover owner, same acts callable onlyOwners directly; no ERC-1271; owners include contract and live EOA."
  claims: "6fee2396d2745fb58fd5f43f815ecedc2ae3eb3d0b0e080ac54ce3507ac46e53"
related: []
---

## What happens

Owners manage wallets and owners on this whitelist directly or by a signed relayed call. executeAddWallet recovers the signer with ECDSA and accepts only a stored owner, never asking the account. An owner whose account takes real code loses that path; direct calls and EIP-7702 delegations work.

## Evidence

- [executeAddWallet](https://etherscan.io/address/0xbb1620d4377021a7be05e5787593c9e77ce451a1#code) recovers the signer with ECDSA and accepts only an address in the stored owner set.
- [The whitelist functions](https://etherscan.io/address/0xbb1620d4377021a7be05e5787593c9e77ce451a1#code) are also public owner-only functions, callable directly with no signature.

## Reviewer notes

### Mechanism

executeAddWallet (Whitelist.sol lines 98-141) builds an EIP-712 digest over the destination (this contract), value 0, keccak256(_data), nonce 0, executor 0 and _gasLimit, recovers the signer with ecrecover (line 123), requires owners[recovered] (line 124), then calls address(this) with _data and _gasLimit (lines 128-138) and requires success. onlyOwners (lines 29-35) requires owners[msg.sender]. addOwner, removeOwner, addWalletFromOwner, addWallet and removeWalletFromOwner (lines 52-77) are public onlyOwners functions. The constructor sets owners[msg.sender] and owners[address(this)] true (lines 37-39). Under EIP-8151 ecrecover returns no address for a signer with real code, so owners[recovered] fails (owners[address(0)] is false) and the relayed path reverts; an EIP-7702 delegation still recovers. The same functions remain callable directly by an owner: owners[msg.sender] is true. Neither isValidSignature selector is in the runtime code. The contract itself is an owner, so the self-call passes onlyOwners, but any owner can call the same functions directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: executeAddWallet calls ecrecover directly and the runtime code holds neither isValidSignature selector.
- Ruled out: another signed entry point: executeAddWallet is the only function in the source that calls ecrecover; the other state-changing functions are guarded by onlyOwners or the wallet's own address.
- Ruled out: a direct path that does not exist: addOwner, removeOwner, addWallet, addWalletFromOwner and removeWalletFromOwner are public onlyOwners functions, and an owner calling directly passes owners[msg.sender].
- Ruled out: a closed or unused path: totalWallets() is 59 at the block; the contract itself and the owner account 0xb053389939e0631133fc4aefd34b485ca5ff2b65 are in the owner set, and that account has no code and has sent transactions.
- Ruled out: a fixed gas amount on the signature check: ecrecover is called as a builtin with no gas argument; _gasLimit is a signed parameter used only for the self-call after the check.
- Ruled out: a signature checked after another party relied on it: the signature is checked in the same call that executes the signed data; no earlier step relies on it.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty at the block and the code is verified at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
