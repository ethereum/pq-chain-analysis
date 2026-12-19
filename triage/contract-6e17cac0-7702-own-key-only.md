---
id: contract-6e17cac0-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this wallet logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0x6e17cac0db135a5c6a9fa45758e2a314b399bf00"
  name: 
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x15236f06922a288b68e57ab42e397920a3f3bb99#code
  proxy_of: 
  copies: 1
  family: '0x5d374561e2c082bbfc8ee1ade59e6fe9ae98f47801a23badb02fb6e95a90c189'
  upgradeable: 
  admin: 
value:
  usd: 155
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: source
checks:
- id: "deleg"
  code: "0x6e17cac0db135a5c6a9fa45758e2a314b399bf00"
  is: "delegation"
  target: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  is: "contract"
  bytes: 7411
  says: "the delegate is a 7411-byte contract"
  for:
  - what
- id: "self"
  source: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  file: "src/Account7702.sol"
  line: 113
  has: "require(msg.sender == address(this), Unauthorized());"
  says: "the direct execution path runs only on the account's own call"
  for:
  - what
  - evidence-1
- id: "own"
  source: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  file: "src/Account7702.sol"
  line: 238
  has: "return ECDSA.tryRecoverCalldata(_hash, signature) == address(this);"
  says: "the owner signature must recover the account itself"
  for:
  - what
  - evidence-1
- id: "self-2"
  bytecode: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  has: "5050565b33301461038f57"
  says: "the call path goes on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  has: "60015afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-exec"
  selector: "0x15236f06922a288b68e57ab42e397920a3f3bb99"
  fn: "execute(bytes32,bytes)"
  says: "the delegate has an ERC-7821 execution entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x6e17cac0db135a5c6a9fa45758e2a314b399bf00"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0x6e17cac0db135a5c6a9fa45758e2a314b399bf00"
  is: 9
  says: "the account has sent 9 transactions"
  for:
  - evidence-2
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates through EIP-7702 to wallet logic that runs calls only on the account's own call or on an owner signature that recovers the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The verified [delegate's code](https://etherscan.io/address/0x15236f06922a288b68e57ab42e397920a3f3bb99#code) accepts an owner signature only when it recovers the account itself.
- This [account](https://etherscan.io/address/0x6e17cac0db135a5c6a9fa45758e2a314b399bf00) delegates to that code, has sent 9 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The verified delegate (CowAccount7702, 7,411 bytes) runs ERC-7821 execute only when msg.sender == address(this) or when a non-empty opData carries an owner signature over the batch; that signature is checked by recovering it to address(this) (tryRecoverCalldata == address(this)). ERC-1271 isValidSignature accepts the owner's nested signature only when it recovers address(this), and ComposableCow's forwarder path is checked the same way. No stored key stands beside the recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot authorize anything.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (1) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
