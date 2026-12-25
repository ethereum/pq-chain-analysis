---
id: contract-b24dfbbd-7702-own-key-only
format: 2
title: "Account's own-key-only logic stops working if it takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xb24dfbbdc3e30c661227072ae5a02930bd9b9560"
  name: BatchCallDelegator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51ed8eee82dd01f97e4723f87eb92ed03093d98b#code
  proxy_of: 
  copies: 2
  family: '0xf4a2939e01875f40cfa79094d59e87e319934752f019ccd9a3c0a3d8c8d0ce2e'
  upgradeable: 
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: source
checks:
- id: "deleg"
  code: "0xb24dfbbdc3e30c661227072ae5a02930bd9b9560"
  is: "delegation"
  target: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  is: "contract"
  bytes: 5105
  says: "the delegate is a 5105-byte contract"
  for:
  - what
- id: "name"
  source: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  file: "src/BatchCallDelegator.sol"
  line: 8
  has: "contract BatchCallDelegator {"
  says: "the verified delegate is named BatchCallDelegator"
  for:
  - name
- id: "own"
  source: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  file: "src/BatchCallDelegator.sol"
  line: 82
  has: "if (signer != address(this)) revert InvalidSignature();"
  says: "the transfer goes on only when the signer is the account itself"
  for:
  - what
  - evidence-1
- id: "self"
  source: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  file: "src/BatchCallDelegator.sol"
  line: 45
  has: "if (users[i] == address(this)) {"
  says: "for the account itself the batch runs the signed transfer internally, under the same signature check"
  for:
  - what
  - evidence-1
- id: "own-2"
  bytecode: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461056057"
  says: "the recovered address is compared with the account itself"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  has: "6001888888886040515f8152602001604052604051610a099493929190611378565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-safe"
  selector: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  fn: "executeSafe((address,address,uint256,uint256,uint256),bytes)"
  says: "the delegate has a single-call entry point"
  for:
  - what
  - notes
- id: "sel-batch"
  selector: "0x51ed8eee82dd01f97e4723f87eb92ed03093d98b"
  fn: "batchExecuteSafe(address[],(address,address,uint256,uint256,uint256)[],bytes[])"
  says: "the delegate has a batch entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xb24dfbbdc3e30c661227072ae5a02930bd9b9560"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xb24dfbbdc3e30c661227072ae5a02930bd9b9560"
  is: 7
  says: "the account has sent 7 transactions"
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every transfer recovers the signer and reverts InvalidSignature unless it equals address(this) (own, own-2, prec); no caller gate, stored key or ERC-1271"
  claims: "5dd8b35229a34399a6d55b30d1b73e839d86b715024ade7c165c0974cb6d981a"
related: []
---

## What happens

This account delegates through EIP-7702 to transfer logic that moves the account's ETH or tokens only on a signature that recovers the account itself. A delegation keeps working; as real code its key would recover nothing; it holds no ETH.

## Evidence

- The verified [delegate's code](https://etherscan.io/address/0x51ed8eee82dd01f97e4723f87eb92ed03093d98b#code) moves the account's ETH or tokens only on a signature that recovers the account itself.
- This [account](https://etherscan.io/address/0xb24dfbbdc3e30c661227072ae5a02930bd9b9560) delegates to that code, has sent 7 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The verified delegate (BatchCallDelegator, 5,105 bytes) has two value-moving entry points, executeSafe and batchExecuteSafe, beside the view usedHashes(bytes32). executeSafe runs one signed transfer; batchExecuteSafe runs the same signed transfer internally for the account itself and calls executeSafe on any other user's account. Every transfer recovers the signer of the transfer hash and reverts with InvalidSignature() unless signer == address(this). No stored key and no ERC-1271 call stand beside the comparison. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither entry point can run for this account.

### Checks

- Read from the verified source; a disassembly of the runtime code at block 26664900 confirms the recovery call and the comparison with ADDRESS (the `own-2` and `prec` windows).
- The account's balance and nonce are checks at the block; copies (2) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-19: #3776: second reading from the delegate's verified source: every value-moving path accepts only a recovery equal to the account or the account's own call; corrections: the delegate makes only signed transfers, with no own-call path (no CALLER check in the code), so the account's own entry is signed too; impact `liveness` at value $0; `copies` is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,664,900 (#3670).
