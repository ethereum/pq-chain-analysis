---
id: contract-ca7fbeb7-owner-ecdsa-keys
format: 2
title: Quantum-forged owner keys could empty this multisig and its Aave deposit
status: candidate
severity: CRITICAL
justification: Nobody can change the wallet's signature check, and nothing shows that the money is its owners' own.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xca7fbeb797927ad0fc5357cacae9e60b25308e79"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xca7fbeb797927ad0fc5357cacae9e60b25308e79#code
  proxy_of: "0x8ff1ae80507d4c714456b7535e736ef4cfdaea19"
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 1471604
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the funds, the Aave deposit included, to a wallet whose owners sign with post-quantum keys.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 6001878783815181106113e157634e487b7160e01b600052603260045260246000fd5b6020026020010151601b6113f59190613ab4565b87848151811061141557634e487b7160e01b600052603260045260246000fd5b602002602001015187858151811061143d57634e487b7160e01b600052603260045260246000fd5b60200260200101516040516000815260200160405260405161146294939291906131c9565b6020604051602081039080840390855afa158015611484573d
  says: for each signature the implementation calls address 1 (ecrecover) with v+27, r and s, forwarding all gas;
    this is its only STATICCALL
  for:
  - evidence-1
  - justification
  - what
- id: lows
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the signature loop bounds s by half the secp256k1 order, an ECDSA-only check
  for:
  - evidence-1
  - what
- id: isowner
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 6001600160a01b031681526020019081526020016000205460001415611fd85760
  says: each recovered address is looked up in the owner mapping (slot 1) and the check fails if it is not an owner
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: fntransfer
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: transfer(address,address,uint256,bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: transfer takes arrays of v, r, s signatures
  for:
  - action
  - what
- id: fnbatch
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: batchTransfer(address,address[],uint256[],bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: batchTransfer takes arrays of v, r, s signatures
  for:
  - action
  - what
- id: fnexecute
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: execute(address,uint256,bytes,bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: execute makes an arbitrary call and takes arrays of v, r, s signatures
  for:
  - what
- id: fnreplace
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: replaceOwner(address[],address[],uint256,bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: owners are replaced with arrays of v, r, s signatures
  for:
  - what
- id: proxyfactory
  bytecode: '0xca7fbeb797927ad0fc5357cacae9e60b25308e79'
  has: 7f000000000000000000000000657975f60cd55b81e0c029dd0572d5e678b3a9cf6001600160a01b03166334c5c27e
  says: the wallet's code holds the factory address as a constant and calls its getWalletImpl()
  for:
  - evidence-3
  - justification
  - proxy_of
  - upgradeable
  - what
- id: proxydelegate
  bytecode: '0xca7fbeb797927ad0fc5357cacae9e60b25308e79'
  has: 6000808284865af4
  says: the wallet delegatecalls the address the factory returns
  for:
  - evidence-3
  - proxy_of
  - what
- id: getimpl
  call: '0x657975f60cd55b81e0c029dd0572d5e678b3a9cf'
  fn: getWalletImpl()(address)
  is: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  says: the factory returns implementation 0x8ff1ae80
  for:
  - evidence-3
  - justification
  - proxy_of
  - upgradeable
  - what
- id: implconst
  bytecode: '0x657975f60cd55b81e0c029dd0572d5e678b3a9cf'
  has: 7f0000000000000000000000008ff1ae80507d4c714456b7535e736ef4cfdaea199056
  says: getWalletImpl returns the implementation as a constant in the factory's code
  for:
  - evidence-3
  - justification
  - upgradeable
  - what
- id: decay
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 5b6105536203f48061054d6004
  says: getRequired lowers the count by one per 259,200 seconds (3 days) once the wallet has been idle past its
    interval
  for:
  - what
- id: switch
  call: '0xca7fbeb797927ad0fc5357cacae9e60b25308e79'
  fn: isSecuritySwitchOn()(bool)
  is: true
  says: the inactivity rule is switched on
  for:
  - what
- id: interval
  call: '0xca7fbeb797927ad0fc5357cacae9e60b25308e79'
  fn: getDeactivatedInterval()(uint256)
  is: 15552000
  says: the idle interval is 15,552,000 seconds, 180 days
  for:
  - what
- id: floor
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 11156105745760005461056c908261151c565b91505061057a565b50600190505b
  says: getRequired never falls below 1
  for:
  - what
- id: required
  call: "0xca7fbeb797927ad0fc5357cacae9e60b25308e79"
  fn: getRequired()(uint256)
  is: 7
  says: "7 owner signatures are required at the block"
  for: [what, evidence-2, justification, action]
- id: owners
  call: "0xca7fbeb797927ad0fc5357cacae9e60b25308e79"
  fn: getOwners()(address[])
  is: ["0xf62312ceba7ad05d6da14c8a6dbde29d386eb50f", "0x5ffb7390e569fc06a376049912005098fd8b18ac", "0xc7a84c919c7169a2e611db4a2ed8719cfa898684", "0xd3fe7af745705ad8bc7490c026ffb3dc94ba4b39", "0xb7d84ff7125553143ff7641dc6eb5c71c1395893", "0x901c06088f7a8acb75f8076a06c89f40660ec4f6", "0x570eaec51b09200fb05db932b1fa672b3eaa0edc", "0x2d5da6fcd85fd16008357597ec4dc8254abf76f3", "0x169040eba6629419fc53c7bda824beb824de39ab", "0xf8cd8668bc8446e54618757f75bd790c77c77ae3", "0xa76d273815d9607f12ea03c9792b6b144e44bf19", "0x957c4f0963e40f5d344b8c331efa9214b69dbec4"]
  says: "the wallet has these 12 owners"
  for: [what, evidence-2]
- id: owner1
  code: "0xf62312ceba7ad05d6da14c8a6dbde29d386eb50f"
  is: empty
  says: "owner 1 is a plain key with no code"
  for: [evidence-2]
- id: owner2
  code: "0x5ffb7390e569fc06a376049912005098fd8b18ac"
  is: empty
  says: "owner 2 is a plain key with no code"
  for: [evidence-2]
- id: owner3
  code: "0xc7a84c919c7169a2e611db4a2ed8719cfa898684"
  is: empty
  says: "owner 3 is a plain key with no code"
  for: [evidence-2]
- id: owner4
  code: "0xd3fe7af745705ad8bc7490c026ffb3dc94ba4b39"
  is: empty
  says: "owner 4 is a plain key with no code"
  for: [evidence-2]
- id: owner5
  code: "0xb7d84ff7125553143ff7641dc6eb5c71c1395893"
  is: empty
  says: "owner 5 is a plain key with no code"
  for: [evidence-2]
- id: owner6
  code: "0x901c06088f7a8acb75f8076a06c89f40660ec4f6"
  is: empty
  says: "owner 6 is a plain key with no code"
  for: [evidence-2]
- id: owner7
  code: "0x570eaec51b09200fb05db932b1fa672b3eaa0edc"
  is: empty
  says: "owner 7 is a plain key with no code"
  for: [evidence-2]
- id: owner8
  code: "0x2d5da6fcd85fd16008357597ec4dc8254abf76f3"
  is: empty
  says: "owner 8 is a plain key with no code"
  for: [evidence-2]
- id: owner9
  code: "0x169040eba6629419fc53c7bda824beb824de39ab"
  is: empty
  says: "owner 9 is a plain key with no code"
  for: [evidence-2]
- id: owner10
  code: "0xf8cd8668bc8446e54618757f75bd790c77c77ae3"
  is: empty
  says: "owner 10 is a plain key with no code"
  for: [evidence-2]
- id: owner11
  code: "0xa76d273815d9607f12ea03c9792b6b144e44bf19"
  is: empty
  says: "owner 11 is a plain key with no code"
  for: [evidence-2]
- id: owner12
  code: "0x957c4f0963e40f5d344b8c331efa9214b69dbec4"
  is: empty
  says: "owner 12 is a plain key with no code"
  for: [evidence-2]
- id: lastactive
  call: "0xca7fbeb797927ad0fc5357cacae9e60b25308e79"
  fn: getLastActivatedTime()(uint256)
  is: 1798003619
  says: "the last signed operation was at timestamp 1,798,003,619, under seven days before the block"
  for: [what, notes]
- id: tx
  tx: "0xf2dd9a689861e6419d60472bf5aeb1c6ca9d65960061868dc8b67748a9fbef44"
  to: "0xca7fbeb797927ad0fc5357cacae9e60b25308e79"
  ok: true
  says: "seven owner signatures sent 50,000,000 USDT to Aave in this transaction"
  for: [evidence-2, action]
- id: ausdt
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: balanceOf(address)(uint256)
  args: ["0xca7fbeb797927ad0fc5357cacae9e60b25308e79"]
  is: 168441259532044
  says: "the wallet holds 168,441,259 aUSDT, its USDT deposit in Aave"
  for: [evidence-3, what]
- id: ausdt-token
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "that token is Aave's claim on USDT"
  for: [evidence-3, what]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xca7fbeb797927ad0fc5357cacae9e60b25308e79"]
  is: 1473062793354
  says: "the wallet also holds 1,473,062 USDT"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related:
- contract-54805468-owner-keys
---

## What happens

This multisig sends tokens and makes calls when 7 of its 12 owners sign with ECDSA. Its code cannot change, so anyone who forges 7 owner keys with a quantum computer can take what it holds. After 180 days without a signature the 7 falls by one every 3 days, down to 1.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x8ff1ae80507d4c714456b7535e736ef4cfdaea19#code) recovers each signature with ECDSA, counts it only for an owner, and never asks ERC-1271.
- 7 of 12 owners, all plain keys, must sign; seven signed [this deposit](https://etherscan.io/tx/0xf2dd9a689861e6419d60472bf5aeb1c6ca9d65960061868dc8b67748a9fbef44) into Aave.
- The [wallet](https://etherscan.io/address/0xca7fbeb797927ad0fc5357cacae9e60b25308e79) holds 168,441,259 aUSDT, its deposit in Aave, beside 1,473,062 USDT.

## Reviewer notes

### Mechanism

The same 394-byte wallet and factory as 0x54805468 (contract-54805468-owner-keys), which paid all it had left into this one. The wallet keeps factory 0x657975f6 as a constant, staticcalls its getWalletImpl() and delegatecalls the answer, 0x8ff1ae80. The factory returns that address as a constant, so the code cannot change. The signed functions (transfer, batchTransfer, execute, replaceOwner and others) all jump to one check: at least getRequired() signatures, each recovered with ecrecover, each a distinct owner in the mapping (slot 1). No function reads msg.sender. Adding owners does not help: every signature is ECDSA.

Rating: nobody can change the check. The owners moving the funds is a fix only when the money is their own (the census on #6482), and that is not shown, so the card is CRITICAL while `whose` is open. A check that the money is the operator's own makes it MEDIUM.

### Checks

- `value.usd` counts the USDT only: aUSDT is not among the tokens the tool prices. One aUSDT redeems one USDT, so the wallet holds about $170 million.
- Read from the token's logs: 0x54805468 paid in 149,283,607 USDT, and 0x163907a7 paid in 21,569,000.
- Not shown here with a run: a payout on test signatures.

### Questions

Whose money is this? The operator is not identified, here or on 0x54805468.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-29: found while checking whether older cards went stale: 0x54805468 had sent this wallet everything it held.
- 2026-12-31: a check added for the USDT it holds (#209).
