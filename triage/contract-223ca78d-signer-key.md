---
id: contract-223ca78d-signer-key
format: 2
title: "Loom-style gateway pays withdrawals on one validator's forgeable signature"
status: candidate
severity: CRITICAL
justification: "One forged key withdraws the tokens and NFTs the gateway holds; its code cannot change."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x223ca78df868367d214b444d561b9123c018963a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
value:
  usd: 33739
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum validator signature and sign the tokens over to it."
evidence_level: bytecode
checks:
- id: "numval"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "numValidators()(uint256)"
  args: []
  is: "1"
  says: "the gateway has one validator"
  for:
  - what
  - evidence-2
  - justification
- id: "isval"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "checkValidator(address)(bool)"
  args: ["0x8efd82f00b86702186d7ce5849de1d565ad2ec75"]
  is: "true"
  says: "the key recovered in past withdrawals is the validator"
  for:
  - what
  - evidence-2
- id: "withdraw-msg"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "4d657373616765206e6f74207369676e656420627920612076616c696461746f"
  says: "withdrawals revert when the recovered signer is not a validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "quorum-msg"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "4e6f74207369676e656420627920656e6f7567682076616c696461746f7273"
  says: "validator changes need signatures of enough validators"
  for:
  - evidence-2
- id: "addval"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])"
  says: "a function adds a validator from signatures"
  for:
  - evidence-2
  - justification
- id: "deposit"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "depositERC20(uint256,address)"
  says: "users deposit tokens into the gateway"
  for:
  - what
  - whose
- id: "bnb"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  fn: "balanceOf(address)(uint256)"
  args: ["0x223ca78df868367d214b444d561b9123c018963a"]
  is: "72888505030000000000"
  says: "the gateway holds 72.89 BNB at the block"
  for:
  - evidence-3
- id: "withdraw-needs-return"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "3d6020811015610aaf57600080fd5b50511515610b0757"
  says: "after withdrawERC20's token.transfer the code reverts unless RETURNDATASIZE >= 32 and the returned word is true"
  for:
  - evidence-3
- id: "bnb-transfer-no-return"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  data: "0xa9059cbb0000000000000000000000008efd82f00b86702186d7ce5849de1d565ad2ec750000000000000000000000000000000000000000000000000000000000000001"
  from: "0x223ca78df868367d214b444d561b9123c018963a"
  is: "0x"
  says: "BNB's transfer, called by the gateway, succeeds and returns no data"
  for:
  - evidence-3
- id: "pay-caller"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "7fa9059cbb000000000000000000000000000000000000000000000000000000008152336004820152"
  says: "the token withdrawal calls transfer with the caller (CALLER) as recipient"
  for:
  - what
  - evidence-1
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-223ca78d-rotate-signer-before-migrating
---

## What happens

This gateway holds tokens users deposited for another chain. It pays the caller a withdrawal that its one validator signed with ECDSA. A quantum attacker who derives that key can withdraw the ETH, NFTs and most tokens in it.

## Evidence

- [The code](https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a#code) refuses a withdrawal whose recovered signer isn't a validator.
- The gateway lists [one validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75), and a new one needs the validator's own signature.
- It still holds deposited tokens; its [72.89 BNB](https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a) can't leave this way, since BNB's transfer returns no value.

## Reviewer notes

### Mechanism

Unverified. withdrawETH, withdrawERC20, withdrawERC721 and the ERC721X withdrawal recover a 66-byte signature with ecrecover, require a listed validator and pay msg.sender. withdrawERC20 reverts unless transfer returns a value, which BNB's doesn't. addValidator and removeValidator need the validators' votes. The contract isn't a proxy. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on the validator's signature, and nothing shows that the validator still signs.

### Checks

- eth_getCode at block 26,700,000: 9,553 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x620118ad98f2f2c02c823edf96555f8c6494c163
- Sourcify and Etherscan for 0x223ca78df868367d214b444d561b9123c018963a: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $33,739
- Ruled out: an owner path that replaces the validator.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
