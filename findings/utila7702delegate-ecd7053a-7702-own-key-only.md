---
id: utila7702delegate-ecd7053a-7702-own-key-only
format: 2
title: Account's funds lock if it takes Utila's delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  name: Utila7702Delegate
  project: utila
  code: verified
  code_url: https://etherscan.io/address/0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c#code
  copies: 3276
  family: '0x5ceb1012b80bc2fd2dfd3db6f3d05c6b6f386a466e4fb70eda6ce68bab396220'
value:
  usd: 144283
  whose: users
  basis: held
activity:
  txs_90d: 35
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  is: delegation
  target: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  says: the account's code is an EIP-7702 delegation to the verified Utila7702Delegate logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  is: 41
  says: 'the account has sent 41 transactions: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  is: '79954523748264517790'
  says: the account holds 79.95 ETH
  for:
  - evidence-3
- id: tx
  tx: '0x91b58ce87d83c57101b7bf6292d22a7293dfc151750f245bbc9409d2ecbfc21d'
  to: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  ok: true
  says: the account's own executeIfDelegated transaction, signed by its key, succeeded
  for:
  - evidence-3
- id: domain
  call: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Utila7702Delegate
  - '1'
  - '1'
  - '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's EIP-712 domain is Utila7702Delegate, version 1, verifying contract the account itself
  for:
  - what
- id: contract
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  line: 8
  has: contract Utila7702Delegate is EIP712, IERC1271 {
  says: the verified logic is Utila7702Delegate
  for:
  - name
  - what
- id: ownkey
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  lines:
  - 581
  - 584
  has: ECDSA.recover(typedDataHash, signature) == address(this),
  says: a signed execute is valid only when ECDSA recovery returns the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  line: 208
  has: _validateSignature(typedDataHash, signature);
  says: the signed execute checks the signature before running its calls
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  line: 173
  has: if (err == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: ERC-1271 answers yes only for a signature that recovers to the account itself
  for:
  - evidence-2
  - what
- id: storage
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  lines:
  - 24
  - 28
  has: mapping(uint192 => uint64) nonces;
  says: the logic's storage holds only stored hashes and nonces, no other key
  for:
  - action
  - what
- id: self
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  line: 69
  has: if (msg.sender != address(this) || address(this) == _implementation) {
  says: the unsigned execute and invalidateNonce run only for calls from the account itself
  for:
  - evidence-2
  - what
- id: noself
  source: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  file: contracts/Utila7702Delegate.sol
  line: 464
  has: if (to == address(0) || to == self) {
  says: a signed batch cannot call the account itself
  for:
  - evidence-2
  - what
- id: plain
  call: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  data: '0x2a500c11000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a signed execute with the current nonce and another key's signature reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: selfcall
  call: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  fn: execute((address,bytes,uint256)[])()
  args:
  - - - '0x1111111111111111111111111111111111111111'
      - 0x
      - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x14d4a4e8'
  says: the unsigned execute reverts OnlySelf for any other caller
  for:
  - evidence-2
- id: foreign1271
  call: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c'
  is: '0xffffffff'
  says: a signature by another key gets the ERC-1271 failure value
  for:
  - evidence-2
- id: impl
  call: '0xecd7053a0689f0ad101f7778ff0cfc435bb252d6'
  fn: aggregate3((address,bool,bytes)[])((bool,bytes)[])
  args:
  - []
  reverts_with: '0xc99547ad'
  says: the fan-out functions revert NotImplementation at the account
  for:
  - what
- id: no4337a
  selector: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - what
- id: no4337b
  selector: '0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 validateUserOp
  for:
  - what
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
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ecd7053a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 41, 79.95 ETH) delegated by EIP-7702 to the verified Utila7702Delegate 0x5ac4...:
    signed execute and ERC-1271 replies pass only when ECDSA recovers the account itself (lines 582, 173); no co-signer,
    guardian or stored key (storage holds hashes and nonces); unsigned execute only from the account; aggregate3/executeIfDelegated
    revert away from the logic. Re-rated LOW -> INFORMATIONAL PQ-20 migration notice, impact funds-locked; project
    utila from the verified name and EIP-712 domain; action addressed to the account holder (who holds the key is
    not shown). Refuter agreed with no objection; reader read the sheet.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3,276, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "8ea47029db101505cf258f65726f812864def283d431a44751e45d057c7b9985"
related: []
---

## What happens

This account runs Utila's delegate logic through an EIP-7702 delegation, which keeps working. Its signed calls and ERC-1271 replies count only if they recover to the account itself; it keeps no co-signer or other key. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c#code) runs a signed batch only when ECDSA recovery returns the account's own address.
- Its [ERC-1271 check](https://etherscan.io/address/0x5ac4c3f3d60d9186baf971aa1bda7c3924adec4c#code) uses the same key; the unsigned batch runs only for calls from the account itself.
- The [account](https://etherscan.io/address/0xecd7053a0689f0ad101f7778ff0cfc435bb252d6) delegates to this logic and holds 79.95 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 41) whose code is the EIP-7702 indicator to Utila7702Delegate 0x5ac4...ec4c (verified, not upgradeable; its EIP-712 domain at the account names Utila7702Delegate, version 1). Entry points at the account: execute(Execute, signature) checks the deadline and optional origin/sender lists that are part of the signed message, consumes the keyed nonce (2 at the block), and requires ECDSA.recover(typedDataHash, signature) == address(this) (lines 580-583) before running the calls. execute(Call[]) and invalidateNonce are onlySelf: msg.sender must be the account (line 69). isValidSignature returns the ERC-1271 magic only when tryRecover gives address(this) (line 173). executeIfDelegated, aggregate3 and aggregate3Value run only on the implementation (line 90) and executeIfDelegated still calls the account's signed execute. Storage holds only nonces and stored hashes (lines 24-28): no co-signer, guardian or other key. Today the account sends its own transactions (it called executeIfDelegated itself). Under EIP-8151 the delegation keeps recovering. If the account took this logic as real code, its key would no longer recover, the signed execute and ERC-1271 replies would fail, it could not send a transaction (EIP-3607) and signed batches cannot call the account itself (line 464), so onlySelf is out of reach: its ETH and tokens would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,276 accounts delegate to this code.
- Ruled out: a co-signer, guardian or stored key (Utila is a custody provider): the storage struct holds only nonce and hash mappings (lines 24-28); restrictToOrigins and restrictToSenders are optional filters inside the signed message, not signers.
- Ruled out: an ERC-1271 route for another signer: isValidSignature recovers and compares with the account itself (line 173); a foreign signature returns 0xffffffff at the account.
- Ruled out: a direct path once the account has real code: execute(Call[]) needs msg.sender to be the account (reverts OnlySelf for a plain caller), and signed batches refuse the account as a target (line 464).
- Ruled out: the implementation-only fan-out (aggregate3, executeIfDelegated): reverts NotImplementation at the account; executeIfDelegated ends in the account's signed execute.
- Ruled out: fixed-gas-recovery and breaks-by-itself: OpenZeppelin ECDSA uses the Solidity builtin with all gas; the family's replay 0x2b49...2015 is another account's (0xb89e...9fd5), succeeds under EIP-8151 alone and reverts only with real code at that account; not cited for this address.
- Ruled out: unused-implementation: this address is a live account (nonce 41, 79.95 ETH), not the logic; the other 3,276 accounts running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3,277 -> 3,276 (#3670).
