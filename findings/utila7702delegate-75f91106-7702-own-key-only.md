---
id: utila7702delegate-75f91106-7702-own-key-only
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
  address: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  name: Utila7702Delegate
  project: utila
  code: verified
  code_url: https://etherscan.io/address/0x03a46a241aa7073552652032aba85be46f647795#code
  copies: 7331
  family: '0x7db4ddc5dcd1fe6012840c0db869c96a924ba4cd127ad65f593498630f9d3019'
value:
  usd: 17667
  whose: users
  basis: held
activity:
  txs_90d: 699
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  is: delegation
  target: '0x03a46a241aa7073552652032aba85be46f647795'
  says: the account's code is an EIP-7702 delegation to the verified Utila7702Delegate logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  is: 517
  says: 'the account has sent 517 transactions: an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  is: '9790200007825358348'
  says: the account holds 9.79 ETH
  for:
  - evidence-3
- id: domain
  call: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Utila7702Delegate
  - '1'
  - '1'
  - '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's EIP-712 domain is Utila7702Delegate, version 1, verifying contract the account itself
  for:
  - what
- id: contract
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  line: 8
  has: contract Utila7702Delegate is EIP712, IERC1271 {
  says: the verified logic is Utila7702Delegate
  for:
  - name
  - what
- id: ownkey
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  lines:
  - 535
  - 538
  has: ECDSA.recover(typedDataHash, signature) == address(this),
  says: a signed execute is valid only when ECDSA recovery returns the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  line: 202
  has: _validateSignature(typedDataHash, signature);
  says: the signed execute checks the signature before running its calls
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  line: 167
  has: if (err == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: ERC-1271 answers yes only for a signature that recovers to the account itself
  for:
  - evidence-2
  - what
- id: storage
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  lines:
  - 23
  - 27
  has: mapping(uint192 => uint64) nonces;
  says: the logic's storage holds only stored hashes and nonces, no other key
  for:
  - action
  - what
- id: self
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  line: 68
  has: if (msg.sender != address(this) || address(this) == _implementation) {
  says: the unsigned execute and invalidateNonce run only for calls from the account itself
  for:
  - evidence-2
  - what
- id: noself
  source: '0x03a46a241aa7073552652032aba85be46f647795'
  file: contracts/Utila7702Delegate.sol
  line: 418
  has: if (to == address(0) || to == self) {
  says: a signed batch cannot call the account itself
  for:
  - evidence-2
  - what
- id: plain
  call: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  fn: execute((uint256,uint256,address[],address[],(address,bytes,uint256)[],bool),bytes)()
  args:
  - - '0'
    - '0'
    - []
    - []
    - []
    - false
  - '0x6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a signed execute with the current nonce and another key's signature reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: selfcall
  call: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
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
  call: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c'
  is: '0xffffffff'
  says: a signature by another key gets the ERC-1271 failure value
  for:
  - evidence-2
- id: impl
  call: '0x75f91106e62ac24df2987d033eb8471bd4ed8439'
  fn: aggregate3((address,bool,bytes)[])((bool,bytes)[])
  args:
  - []
  reverts_with: '0xc99547ad'
  says: the fan-out functions revert NotImplementation at the account
  for:
  - what
- id: no4337a
  selector: '0x03a46a241aa7073552652032aba85be46f647795'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - what
- id: no4337b
  selector: '0x03a46a241aa7073552652032aba85be46f647795'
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
- who: r-75f91106, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the nonce 517 counts sent transactions plus EIP-7702 authorizations; the account
    holds a delegation, so at least one authorization was applied and it has sent at most 516 transactions. Say
    ''its nonce is 517'' (transactions and delegation authorizations), not ''has sent 517 transactions''. (the card
    was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 517, 9.79 ETH) delegated by EIP-7702 to a Utila7702Delegate build 0x03a4...7795
    (verified; no executeIfDelegated in this build): signed execute and ERC-1271 replies pass only when the signature
    recovers to the account itself; no stored key; unsigned execute only for the account''s own calls. Re-rated
    LOW -> INFORMATIONAL PQ-20, impact funds-locked; project utila from the verified name and EIP-712 domain. Refuter''s
    single objection resolved by the reader: evidence-3 said ''has sent 517 transactions'', but 517 is the nonce
    (which also counts delegation authorizations); now ''has nonce 517''. Resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 7,331, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b84f20aa31ba56060bd12b6b30ddd5018250eccf55c3bad85a659cd4769c52ef"
related: []
---

## What happens

This account runs Utila's delegate logic through an EIP-7702 delegation, which keeps working. Its signed calls and ERC-1271 replies count only if they recover to the account itself; it keeps no co-signer or other key. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x03a46a241aa7073552652032aba85be46f647795#code) runs a signed batch only when ECDSA recovery returns the account's own address.
- Its [ERC-1271 check](https://etherscan.io/address/0x03a46a241aa7073552652032aba85be46f647795#code) uses the same key; the unsigned batch runs only for calls from the account itself.
- The [account](https://etherscan.io/address/0x75f91106e62ac24df2987d033eb8471bd4ed8439) delegates to this logic, has nonce 517 and holds 9.79 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 517, 9.79 ETH) whose code is the EIP-7702 indicator to Utila7702Delegate 0x03a4...7795 (verified, no proxy, not upgradeable; a different build from 0x5ac4...ec4c: it has no executeIfDelegated). Its EIP-712 domain at the account names Utila7702Delegate, version 1, verifying contract the account. Entry points at the account: execute(Execute, signature) checks the deadline and optional origin/sender lists that are part of the signed message, consumes the keyed nonce (key 0 is still at 0 at the block) and requires ECDSA.recover(typedDataHash, signature) == address(this) (lines 535-538) before running the calls. execute(Call[]) and invalidateNonce are onlySelf: msg.sender must be the account (line 68). isValidSignature returns the ERC-1271 magic only when tryRecover gives address(this) (line 167). aggregate3 and aggregate3Value run only on the implementation (line 84). Storage holds only nonces and stored hashes (lines 23-27): no co-signer, guardian or other key. Under EIP-8151 the delegation keeps recovering. If the account took this logic as real code, its key would no longer recover, the signed execute and ERC-1271 replies would fail, it could not send a transaction (EIP-3607), and signed batches cannot call the account itself (line 418), so onlySelf is out of reach: its ETH would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 7,331 accounts delegate to this code.
- Ruled out: a co-signer, guardian or stored key (Utila is a custody provider): the storage struct holds only nonce and hash mappings (lines 23-27); restrictToOrigins and restrictToSenders are optional filters inside the signed message, not signers.
- Ruled out: an ERC-1271 route for another signer: isValidSignature recovers and compares with the account itself (line 167); a foreign signature returns 0xffffffff at the account.
- Ruled out: a direct path once the account has real code: execute(Call[]) needs msg.sender to be the account (reverts OnlySelf for a plain caller), and signed batches refuse the account as a target (line 418).
- Ruled out: the implementation-only fan-out (aggregate3, aggregate3Value): reverts NotImplementation at the account. The verified source has no executeIfDelegated, and no validateUserOp (v0.6, v0.7) selector is in the logic's code.
- Ruled out: fixed-gas-recovery and breaks-by-itself: OpenZeppelin ECDSA uses the Solidity builtin with all gas; the family's replay 0xf694...c0b4 is another account's (0x4b89...3b66), succeeds under EIP-8151 alone and cannot run with real code at its sender (not an EOA); not cited for this address.
- Ruled out: unused-implementation: this address is a live account (nonce 517, 9.79 ETH), not the logic; the other accounts delegating to this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 7,332 -> 7,331 (#3670).
