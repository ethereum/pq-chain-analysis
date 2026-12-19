---
id: contract-04b806c7-7702-own-key-only
format: 2
title: "Fee collector's funds lock if it takes this logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0x04b806c729dbb6e7124b4e7c2f2f1e2b7fbfc2f2"
  name: 
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44ed0d64068e5c8bb22b866251b50716fb02dde4#code
  proxy_of: 
  copies: 1
  family: '0x4e4a0996a1a23715d7d36b854749bcee0126ac9261bee832adc0cf6e2b276acb'
  upgradeable: 
  admin: 
value:
  usd: 0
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
  code: "0x04b806c729dbb6e7124b4e7c2f2f1e2b7fbfc2f2"
  is: "delegation"
  target: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  is: "contract"
  bytes: 8261
  says: "the delegate is a 8261-byte contract"
  for:
  - what
- id: "own"
  source: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  file: "contracts/GlobalFeeCollectorEIP7702.sol"
  lines:
  - 111
  - 112
  has: "bool isAttachedEOASigner = address(this) == recovered && err == ECDSA.RecoverError.NoError;"
  says: "the initializer requires the recovered signer to be the account itself"
  for:
  - what
  - evidence-1
- id: "admin"
  source: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  file: "contracts/GlobalFeeCollectorEIP7702.sol"
  line: 118
  has: "_grantRole(DEFAULT_ADMIN_ROLE, address(this));"
  says: "the admin role is granted to the account itself only"
  for:
  - what
  - evidence-1
- id: "transfer"
  source: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  file: "contracts/GlobalFeeCollectorEIP7702.sol"
  line: 238
  has: ") external virtual onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "transfer(IERC20) is gated by the admin role"
  for:
  - what
  - evidence-1
- id: "ether"
  source: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  file: "contracts/GlobalFeeCollectorEIP7702.sol"
  line: 245
  has: "function transferEther() external virtual onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "transferEther is gated by the admin role"
  for:
  - what
  - evidence-1
- id: "sel-transfer"
  selector: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  fn: "transfer(address)"
  says: "the delegate moves tokens through transfer(address)"
  for:
  - what
  - notes
- id: "sel-ether"
  selector: "0x44ed0d64068e5c8bb22b866251b50716fb02dde4"
  fn: "transferEther()"
  says: "the delegate moves ETH through transferEther()"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x04b806c729dbb6e7124b4e7c2f2f1e2b7fbfc2f2"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0x04b806c729dbb6e7124b4e7c2f2f1e2b7fbfc2f2"
  is: 1
  says: "the account has sent 1 transactions"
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

This account delegates through EIP-7702 to fee-collector logic whose initializer recovers the account itself and grants the admin role to the account only. As real code its own key recovers nothing and it cannot send transactions, so the funds it holds lock.

## Evidence

- The verified [delegate's code](https://etherscan.io/address/0x44ed0d64068e5c8bb22b866251b50716fb02dde4#code) compares the recovered initializer with the account itself and gives the admin role only to the account.
- This [account](https://etherscan.io/address/0x04b806c729dbb6e7124b4e7c2f2f1e2b7fbfc2f2) delegates to that code, has sent 1 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The verified delegate (GlobalFeeCollectorEIP7702, 8,261 bytes) initializes once: it recovers the signer of the initialization data through ECDSA and requires address(this) == recovered, then grants DEFAULT_ADMIN_ROLE to address(this) only. transfer(IERC20) and transferEther() are onlyRole(DEFAULT_ADMIN_ROLE), and every role change is itself onlyRole(DEFAULT_ADMIN_ROLE); no other address holds a role. No stored key and no ERC-1271 path stand beside the account's own recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot run its initializer or move the funds.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (1) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
