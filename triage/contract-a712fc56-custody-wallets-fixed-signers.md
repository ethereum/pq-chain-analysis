---
id: contract-a712fc56-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH to a
  new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 974464
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b96200000000000000000000000000000000000000000000003e5774bb09f33800000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000034a18806dc6286ac471a7f8dffdb71d730e1eac1c5c2176626c60ac58abd3678c096feab8f383d2a922dcdcbf2353558796d5652b98fa9caaac7ab31c416314c5481556d0215702a10d3550e2947ab5ce3fc9ab3c198bad6ecd1e2cc0d5cca4f60000000000000000000000000000000000000000000000000000000000000003054cbed7d05508bf2c5565f96ffa54e61fd1228447bd81b88fd4a45981a82ecf7283e1b6b8d7d43b1e76f5770372befc5b6934d30ff7ed9e6aa72d6558c8668942af193dff5c433baa415f66d462fa5590dc43c15674ac5d01b8bee29e5b0df50000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26385960
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b96200000000000000000000000000000000000000000000003e5774bb09f33800000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000034a18806dc6286ac471a7f8dffdb71d730e1eac1c5c2176626c60ac58abd3678c096feab8f383d2a922dcdcbf2353558796d5652b98fa9caaac7ab31c416314c5481556d0215702a10d3550e2947ab5ce3fc9ab3c198bad6ecd1e2cc0d5cca4f60000000000000000000000000000000000000000000000000000000000000003054cbed7d05508bf2c5565f96ffa54e61fd1228447bd81b88fd4a45981a82ecf7283e1b6b8d7d43b1e76f5770372befc5b6934d30ff7ed9e6aa72d6558c8668942af193dff5c433baa415f66d462fa5590dc43c15674ac5d01b8bee29e5b0df50000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26385960
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: loop
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must be marked in the owner mapping, else revert
  for:
  - evidence-1
  - what
- id: callseg
  bytecode: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: threshold
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: getOwners()(address[])
  is:
  - '0x1d6f1d2e10ec4f427195ba8c9ac29fc7ed12d9ea'
  - '0x6449623dccd1604bda0d41cc0dc783c9a4290261'
  - '0x64779ad1038d77c68f5a14602a0eb9e45a5a586e'
  - '0x6e62cc336f8fef314d5515ae5e743cce53587fb9'
  - '0x8d207232c53dd8c3ad305f1e14ce3b2e83bb38ef'
  - '0xd05d7918525bcaf35f07cea97926d793df76e2a7'
  - '0xe0b2bf0a42b5189bead15f059d75e6f2907cb6b5'
  says: the wallet has seven owners
  for:
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  is: '540000830599999913984'
  says: the wallet holds 540 ETH
  for:
  - what
- id: nonce
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  is: 2
  says: its nonce is 2
  for:
  - what
- id: nonce-old
  call: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()(uint256)
  is: 1
  at: 26000000
  says: the nonce was 1 at block 26,000,000
  for:
  - what
- id: no1271
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: selnonce
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: nonce()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selthreshold
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: threshold()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selisowner
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: isOwner(address)
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selgetowners
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: getOwners()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: seldomain
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: domainSeparator()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selname
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: NAME_HASH()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selversion
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: VERSION_HASH()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: seltxtype
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: TXTYPE_HASH()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: selsalt
  selector: '0xa712fc560cdb8f7055308c7f160d7450892c11c9'
  fn: SALT()
  says: one of the eleven selectors is a getter or constant, none sets owners
  for:
  - action
  - what
- id: o1
  code: '0x1d6f1d2e10ec4f427195ba8c9ac29fc7ed12d9ea'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0x6449623dccd1604bda0d41cc0dc783c9a4290261'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x64779ad1038d77c68f5a14602a0eb9e45a5a586e'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x6e62cc336f8fef314d5515ae5e743cce53587fb9'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: o5
  code: '0x8d207232c53dd8c3ad305f1e14ce3b2e83bb38ef'
  is: empty
  says: owner 5 has no code
  for:
  - what
- id: o6
  code: '0xd05d7918525bcaf35f07cea97926d793df76e2a7'
  is: empty
  says: owner 6 has no code
  for:
  - what
- id: o7
  code: '0xe0b2bf0a42b5189bead15f059d75e6f2907cb6b5'
  is: empty
  says: owner 7 has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers 3 of 7 fixed owners via ecrecover against a stored map; no ERC-1271 (0x1626ba7e, 0x20c13b0b absent), no owner setter, owners have no code: PQ-17 fits."
  claims: "74176ef6e6fce1ec3f5622fead86266a4970d06a7fc3e45f27e2957b8d9cc0bf"
related: [contract-a712fc56-wallet-owner-keys]
---

## What happens

This wallet sends ETH when three of its seven fixed owners sign with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds 540 ETH; its nonce is 2.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa712fc560cdb8f7055308c7f160d7450892c11c9#code) recovers each owner signature with ecrecover and checks it against its stored owners.

## Reviewer notes

### Mechanism

execute (selector 0xa0ab9653) loops threshold times, calls ecrecover and requires each recovered address to be a stored owner, then calls the signed destination with the signed value. No ERC-1271 selector is present, so a signer with real code is never asked. The eleven selectors are execute, getters and constants; none changes the owners. Seven owners with threshold three: once five owners hold real code, only two can still sign and the ETH is stuck. The quantum-exposure side of this address is its PQ-12 card.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Both payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a function replacing owners: the eleven dispatched selectors are execute, getters and constants.
- Ruled out: an ERC-1271 path: both selectors are absent.
- Ruled out: the other copies of this code: each is its own card; this wallet's owners, balance and nonce were read here.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
