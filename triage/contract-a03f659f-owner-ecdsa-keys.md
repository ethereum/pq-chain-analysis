---
id: contract-a03f659f-owner-ecdsa-keys
format: 2
title: Quantum-forged owner keys could empty this multisig's Aave deposit
status: candidate
severity: CRITICAL
justification: Nobody can change the wallet's signature check, and nothing shows that the money is its owners' own.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa3d5699a389c1be44468add10134cb33f726d391#code
  proxy_of: "0xa3d5699a389c1be44468add10134cb33f726d391"
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the funds, the Aave deposit included, to a wallet whose owners sign with post-quantum keys.
evidence_level: source
checks:
- id: no1271
  selector: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: fntransfer
  selector: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: transfer(address,address,uint256,bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: transfer takes arrays of v, r, s signatures
  for:
  - action
  - what
- id: fnbatch
  selector: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: batchTransfer(address,address[],uint256[],bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: batchTransfer takes arrays of v, r, s signatures
  for:
  - action
  - what
- id: fnexecute
  selector: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: execute(address,uint256,bytes,bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: execute makes an arbitrary call and takes arrays of v, r, s signatures
  for:
  - what
- id: fnreplace
  selector: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: replaceOwner(address[],address[],uint256,bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: owners are replaced with arrays of v, r, s signatures
  for:
  - what
- id: proxyfactory
  bytecode: '0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e'
  has: 7f000000000000000000000000d04d29022b5e7e25ab36a4f020c906f78def112a6001600160a01b03166334c5c27e
  says: the wallet's code holds the factory address as a constant and calls its getWalletImpl()
  for:
  - evidence-3
  - justification
  - proxy_of
  - upgradeable
  - what
- id: proxydelegate
  bytecode: '0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e'
  has: 6000808284865af4
  says: the wallet delegatecalls the address the factory returns
  for:
  - evidence-3
  - proxy_of
  - what
- id: getimpl
  call: '0xd04d29022b5e7e25ab36a4f020c906f78def112a'
  fn: getWalletImpl()(address)
  is: '0xa3d5699a389c1be44468add10134cb33f726d391'
  says: the factory returns implementation 0xa3d5699a
  for:
  - evidence-3
  - justification
  - proxy_of
  - upgradeable
  - what
- id: implconst
  bytecode: '0xd04d29022b5e7e25ab36a4f020c906f78def112a'
  has: 7f000000000000000000000000a3d5699a389c1be44468add10134cb33f726d3919056
  says: getWalletImpl returns the implementation as a constant in the factory's code
  for:
  - evidence-3
  - justification
  - upgradeable
  - what
- id: switch
  call: '0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e'
  fn: isSecuritySwitchOn()(bool)
  is: true
  says: the inactivity rule is switched on
  for:
  - what
- id: interval
  call: '0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e'
  fn: getDeactivatedInterval()(uint256)
  is: 62208000
  says: the idle interval is 62,208,000 seconds, 720 days
  for:
  - what
- id: required
  call: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  fn: getRequired()(uint256)
  is: 2
  says: "2 owner signatures are required at the block"
  for: [what, evidence-2, justification, action]
- id: owners
  call: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  fn: getOwners()(address[])
  is: ["0xd8ff459da99e93d50c568384dbc7cf87328f6f01", "0xc6ab865f9a75c0ce8c9cdbb48bdf65aa150c6307", "0xd441724f971c295c5d1e30c4fb390adb3846527d"]
  says: "the wallet has these 3 owners"
  for: [what, evidence-2]
- id: owner1
  code: "0xd8ff459da99e93d50c568384dbc7cf87328f6f01"
  is: empty
  says: "owner 1 is a plain key with no code"
  for: [evidence-2]
- id: owner2
  code: "0xc6ab865f9a75c0ce8c9cdbb48bdf65aa150c6307"
  is: empty
  says: "owner 2 is a plain key with no code"
  for: [evidence-2]
- id: owner3
  code: "0xd441724f971c295c5d1e30c4fb390adb3846527d"
  is: empty
  says: "owner 3 is a plain key with no code"
  for: [evidence-2]
- id: lastactive
  call: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  fn: getLastActivatedTime()(uint256)
  is: 1777888367
  says: "the last signed operation was at timestamp 1,777,888,367, in May 2026"
  for: [what, notes]
- id: tx
  tx: "0xfc212f5bb481050ab3e7380c1642675964e9d97c0cce2ff5a9e28200fc02bdad"
  to: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  ok: true
  says: "two owner signatures sent USDT to Aave in this transaction"
  for: [evidence-2, action]
- id: ausdt
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: balanceOf(address)(uint256)
  args: ["0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"]
  is: 4197842449263
  says: "the wallet holds 4,197,842 aUSDT, its USDT deposit in Aave"
  for: [evidence-3, what]
- id: ausdt-token
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "that token is Aave's claim on USDT"
  for: [evidence-3, what]
- id: src-recover
  source: "0xa3d5699a389c1be44468add10134cb33f726d391"
  file: MultiSignWallet.sol
  line: 409
  has: "signedAddresses[i] = ecrecover(recoverMsg, vs[i]+27, rs[i], ss[i]);"
  says: "each signature is recovered with ecrecover"
  for: [what, evidence-1]
- id: src-count
  source: "0xa3d5699a389c1be44468add10134cb33f726d391"
  file: MultiSignWallet.sol
  line: 405
  has: "require(vs.length >= getRequired());"
  says: "at least the required number of signatures must come"
  for: [what, evidence-1]
- id: src-distinct
  source: "0xa3d5699a389c1be44468add10134cb33f726d391"
  file: MultiSignWallet.sol
  line: 412
  has: "require(_distinctSignedOwners(signedAddresses)"
  says: "each must be a different owner"
  for: [what, evidence-1]
- id: src-decay
  source: "0xa3d5699a389c1be44468add10134cb33f726d391"
  file: MultiSignWallet.sol
  lines: [258, 260]
  has: "return required.sub(_deactivate);"
  says: "once idle past its interval, the wallet needs one signature fewer every three days"
  for: [what]
- id: src-interval
  source: "0xa3d5699a389c1be44468add10134cb33f726d391"
  file: MultiSignWallet.sol
  line: 36
  has: "uint256 constant securityInterval = 3 days;"
  says: "the step is three days"
  for: [what]
- id: signed-call
  call: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  data: "0x47ac0fbd00000000000000000000000087870bca3f3fd6335c3f4ce8392d69350b4fa4e2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001003f29cc8c4c62870000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000069f873680000000000000000000000000000000000000000000000000000000000000084617ba037000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000003bd70aac5d8000000000000000000000000a03f659f38987f1f9d2966aa0a27d7b728d7b17e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002136f5019c223adf0ee98747056726cc14a789f52ce382a5a807d11428b7288626566faa462378bf0772914d4ff0d1cc63bef82cb3695ed4b3e26d623fa7231a7000000000000000000000000000000000000000000000000000000000000000215f29fcf5f55c8428892d4bdf11cc9e0cce24044a334910abd1a7952ee2b3d4d2852058b8fa7a013168b6eaee3a84b9e2b347a061e8390d02c888c22317572b9"
  from: "0x1111111111111111111111111111111111111111"
  at: 25020858
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that call passes just before its own block, whoever sends it"
  for: [notes]
- id: amount-changed
  call: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  data: "0x47ac0fbd00000000000000000000000087870bca3f3fd6335c3f4ce8392d69350b4fa4e2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001003f29cc8c4c62870000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000069f873680000000000000000000000000000000000000000000000000000000000000084617ba037000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000003bd70aac5d9000000000000000000000000a03f659f38987f1f9d2966aa0a27d7b728d7b17e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002136f5019c223adf0ee98747056726cc14a789f52ce382a5a807d11428b7288626566faa462378bf0772914d4ff0d1cc63bef82cb3695ed4b3e26d623fa7231a7000000000000000000000000000000000000000000000000000000000000000215f29fcf5f55c8428892d4bdf11cc9e0cce24044a334910abd1a7952ee2b3d4d2852058b8fa7a013168b6eaee3a84b9e2b347a061e8390d02c888c22317572b9"
  from: "0x1111111111111111111111111111111111111111"
  at: 25020858
  reverts: true
  says: "with its amount changed by one unit, the same signatures are refused"
  for: [notes]
- id: used-once
  call: "0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e"
  data: "0x47ac0fbd00000000000000000000000087870bca3f3fd6335c3f4ce8392d69350b4fa4e2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001003f29cc8c4c62870000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000069f873680000000000000000000000000000000000000000000000000000000000000084617ba037000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000003bd70aac5d8000000000000000000000000a03f659f38987f1f9d2966aa0a27d7b728d7b17e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002136f5019c223adf0ee98747056726cc14a789f52ce382a5a807d11428b7288626566faa462378bf0772914d4ff0d1cc63bef82cb3695ed4b3e26d623fa7231a7000000000000000000000000000000000000000000000000000000000000000215f29fcf5f55c8428892d4bdf11cc9e0cce24044a334910abd1a7952ee2b3d4d2852058b8fa7a013168b6eaee3a84b9e2b347a061e8390d02c888c22317572b9"
  from: "0x1111111111111111111111111111111111111111"
  at: 25020859
  reverts: true
  says: "right after its own block, the same call is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related: []
---

## What happens

This multisig sends tokens and makes calls when 2 of its 3 owners sign with ECDSA. Its code cannot change, so anyone who forges 2 owner keys with a quantum computer can take what it holds. About 720 days after the last signature, one owner is enough.

## Evidence

- The [_validSignature](https://etherscan.io/address/0xa3d5699a389c1be44468add10134cb33f726d391#code) recovers each signature with ecrecover and needs a different owner for each; the code never asks ERC-1271.
- 2 of 3 owners, all plain keys, must sign; two signed [this deposit](https://etherscan.io/tx/0xfc212f5bb481050ab3e7380c1642675964e9d97c0cce2ff5a9e28200fc02bdad) into Aave.
- The [wallet](https://etherscan.io/address/0xa03f659f38987f1f9d2966aa0a27d7b728d7b17e) holds 4,197,842 aUSDT, its deposit in Aave, and nothing else the tool prices.

## Reviewer notes

### Mechanism

The same kind of wallet as 0xca7fbeb7 (contract-ca7fbeb7-owner-ecdsa-keys), from an earlier factory. The wallet keeps factory 0xd04d2902 as a constant, staticcalls its getWalletImpl() and delegatecalls the answer, 0xa3d5699a. The factory returns that address as a constant, so the code cannot change. The signed functions (transfer, batchTransfer, execute, replaceOwner and others) all jump to one check: at least getRequired() signatures, each recovered with ecrecover, each a distinct owner (_validSignature, MultiSignWallet.sol 401-416). No function reads msg.sender. Adding owners does not help: every signature is ECDSA.

Rating: nobody can change the check. The owners moving the funds is a fix only when the money is their own (the census on #6482), and that is not shown, so the card is CRITICAL while `whose` is open. A check that the money is the operator's own makes it MEDIUM.

### Checks

- `value.usd` is 0: aUSDT is not among the tokens the tool prices. One aUSDT redeems one USDT, so the wallet holds about $4.2 million.
- The last signed call was run again: just before its own block it passes from any sender, with a changed amount it is refused, and right after its block it is refused as already executed.
- Not shown here with a run: a payout on test signatures.

### Questions

Whose money is this? The operator is not identified.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-29: found by a search for contracts that hold their money in Aave (#209).
