---
id: contract-d5e22e22-voucher-signer
format: 2
title: "One forged voucher key takes the USDC this vault holds"
status: candidate
severity: CRITICAL
justification: "One forged key takes everything; replacing it needs a signature from a token contract, which can't sign."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xd5e22e225f58c85be0cfbac718f0b04be887f995"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd5e22e225f58c85be0cfbac718f0b04be887f995#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15377
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pay the USDC out to its owners while the key still holds; the signer can no longer be replaced."
evidence_level: executed
checks:
- id: signer
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x1'
  is: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  says: the signer the vault trusts (storage slot 1) is 0x2362a7e9…9a96
  for:
  - what
- id: signer-eoa
  code: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  is: empty
  says: that signer is a plain account with no code at the block
  for:
  - notes
- id: verify
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 5b600180546040805160008082526020820180845289905260ff861692820192909252606081018790526080810186905290926001600160a01b03909216919060a0016020604051602081039080840390855afa158015612742573d6000803e3d6000fd5b505050602060405103516001600160a01b031614
  says: the voucher check recovers with the precompile and compares with slot 1; it never asks the signer's code
  for:
  - evidence-1
  - what
  - justification
- id: claim
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 6110a3818686866126de565b15156001146110b157600080fd5b60008681526005602052604090819020805460ff19166001179055517fa9059cbb000000000000000000000000000000000000000000000000000000008152336004820152602481018890526001600160a01b0383169063a9059cbb90604401602060405180830381600087803b15801561112b57600080fd5b505af1
  says: the token claim checks the voucher with that check, marks it used, then transfers tokens to the caller
  for:
  - evidence-1
  - what
- id: rotate
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 5b426105558b61012c612bfb565b11801561056c57508961056a61012c42612c13565b105b61057557600080fd5b600460008154811061059757634e487b7160e01b600052603260045260246000fd5b600091825260209182902001546040516bffffffffffffffffffffffff1960608f901b1692810192909252603482018c90526001600160a01b03169060019060540160408051601f198184030181528282528051602091820120600084529083018083525260ff8b1690820152606081018c9052608081018b905260a0016020604051602081039080840390855afa158015610637573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461065457600080fd5b600460018154811061067657634e487b7160e01b600052603260045260246000fd5b600091825260209182902001546040516bffffffffffffffffffffffff1960608f901b1692810192909252603482018c90526001600160a01b03169060019060540160408051601f198184030181528282528051602091820120600084529083018083525260ff881690820152606081018990526080810188905260a0016020604051602081039080840390855afa158015610716573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461073357600080fd5b600460028154811061075557634e487b7160e01b600052603260045260246000fd5b600091825260209182902001546040516bffffffffffffffffffffffff1960608f901b1692810192909252603482018c90526001600160a01b03169060019060540160408051601f198184030181528282528051602091820120600084529083018083525260ff851690820152606081018690526080810185905260a0016020604051602081039080840390855afa1580156107f5573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461081257600080fd5b5050600180547fffffffffffffffffffffffff0000000000000000000000000000000000000000166001600160a01b039a909a1699909917909855
  says: the only function that writes the signer recovers three signatures and requires them to equal authorities 0, 1 and 2 before it writes slot 1
  for:
  - evidence-3
  - justification
  - action
- id: setauth
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 5b60005b60045481101561162e57336001600160a01b0316600482815481106115ad57634e487b7160e01b600052603260045260246000fd5b6000918252602090912001546001600160a01b0316141561161c5781600482815481106115ea57634e487b7160e01b600052603260045260246000fd5b9060005260206000200160006101000a8154816001600160a01b0302191690836001600160a01b031602179055505050565b8061162681612c2a565b915050611578565b50600080fd
  says: an authority entry changes only when the caller is that entry
  for:
  - evidence-3
  - justification
- id: auth-count
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x4'
  is: '0x3'
  says: the authority list holds three entries
  for:
  - evidence-3
- id: auth1
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19c'
  is: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  says: authority 1 is the LOOT token contract
  for:
  - evidence-3
  - justification
  - action
- id: loot-code
  code: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  is: contract
  bytes: 4255
  says: authority 1 runs contract code, so no key signs for it
  for:
  - evidence-3
  - justification
  - action
- id: loot-no-call
  bytecode: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  has: c913d649
  absent: true
  says: the LOOT code never names the vault's authority-replacing selector, so it cannot call it
  for:
  - justification
  - action
  - what
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xd5e22e225f58c85be0cfbac718f0b04be887f995"]
  is: 15380514100
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620000c4620000775f395f5f620000c45f5f73d5e22e225f58c85be0cfbac718f0b04be887f9955af16200003b573d5f5f3e3d5ffd5b620000246200013b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff37f60e776000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000394b1b233000000000000000000000000000000000000000000000000000000003ade68b1939cd71e3f9f1571a4b2bad4e008638bdc2be1c9921a9225a49f430e1d9d9e9a23dd3548cf3e9615f29588a99a22ddb7ec6870d1bdba9c77ae87014576f7b1e7000000000000000000000000000000000000000000000000000000000000001b70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xd5e22e225f58c85be0cfbac718f0b04be887f995":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x0000000000000000000000000000000000000000000000000000000394b1b233"
  says: "with a test key as signer, its voucher pays the vault's USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620000c4620000775f395f5f620000c45f5f73d5e22e225f58c85be0cfbac718f0b04be887f9955af16200003b573d5f5f3e3d5ffd5b620000246200013b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff37f60e776000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000394b1b233000000000000000000000000000000000000000000000000000000003ade68b1cf892122c23eff36667ea9ef2a3a5d0d83ab5f5fac9a1b2e6a793f7c9354fb39474a1242a77079a4c6702ebaebadf5902a50dd75733cb3a04ae8e3f071008d6c000000000000000000000000000000000000000000000000000000000000001c70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xd5e22e225f58c85be0cfbac718f0b04be887f995":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620000c4620000775f395f5f620000c45f5f73d5e22e225f58c85be0cfbac718f0b04be887f9955af16200003b573d5f5f3e3d5ffd5b620000246200013b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff37f60e776000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000394b1b233000000000000000000000000000000000000000000000000000000003ade68b1939cd71e3f9f1571a4b2bad4e008638bdc2be1c9921a9225a49f430e1d9d9e9a23dd3548cf3e9615f29588a99a22ddb7ec6870d1bdba9c77ae87014576f7b1e7000000000000000000000000000000000000000000000000000000000000001b70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-d5e22e22-fixed-signer]
---

## What happens

This vault pays the caller tokens for a voucher that one stored key signed with ECDSA. Nobody can replace that key any more. A quantum attacker who recovers it signs itself a voucher for the vault's 15,380 USDC.

## Evidence

- [The voucher check](https://etherscan.io/address/0xd5e22e225f58c85be0cfbac718f0b04be887f995#code) recovers the signer and compares it with one stored address. A claim pays whoever sends it.
- In a simulation, one test key as signer claims 15,379 of the 15,380 USDC in [the vault](https://etherscan.io/address/0xd5e22e225f58c85be0cfbac718f0b04be887f995); another key is refused.
- [Replacing the signer](https://etherscan.io/address/0xd5e22e225f58c85be0cfbac718f0b04be887f995#code) takes the signatures of three authorities, and one of them is a token contract that has no key.

## Reviewer notes

### Mechanism

Unverified code. claimErc20TokenCheck (0x7f60e776) takes a token, an amount, a voucher number and a signature, marks the number used and pays the caller. A claim for the last dollar reverts; a slightly smaller one passes.

The only function that writes the signer recovers three signatures and compares them with the three authorities. Authority 1 is the LOOT token, and an entry changes only when that entry itself calls. The owner can't change the owner or the pause without them either. The only way out is an ordinary voucher from the same key: CRITICAL while the owner of the money isn't established (the census on #6482, 2026-12-29).

### Checks

- eth_getCode at block 26,732,540: 11,496 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan for 0xd5e22e225f58c85be0cfbac718f0b04be887f995: not verified
- value at block 26,732,540: 0.00 ETH + 1 priced token = $15,377

### Questions

Whose USDC is this? The signer paid in 6,031 USDC and other accounts more, the largest 11,799; the vault has paid 54 accounts. If it counts as the signer's own, the proposed rating is MEDIUM.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
