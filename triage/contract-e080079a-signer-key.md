---
id: contract-e080079a-signer-key
format: 2
title: "Loom-style gateway pays tokens out on one validator's forgeable signature"
status: candidate
severity: CRITICAL
justification: "One forged key withdraws the tokens the gateway holds; its code cannot change."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
value:
  usd: 17386
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum validator signature and sign the tokens over to it."
evidence_level: bytecode
checks:
- id: "sel-add"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])"
  says: "the code has addValidator taking a list of signatures"
  for:
  - evidence-2
- id: "sel-rm"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "removeValidator(address,uint8[],bytes32[],bytes32[])"
  says: "the code has removeValidator taking a list of signatures"
  for:
  - evidence-2
- id: "sel-deposit"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "depositERC20(uint256,address)"
  says: "users deposit tokens into the gateway"
  for:
  - what
  - whose
- id: "str-sig"
  bytecode: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  has: "4e6f74207369676e656420627920656e6f7567682076616c696461746f7273"
  says: "the code holds the revert text 'Not signed by enough validators'"
  for:
  - evidence-1
- id: "numv"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "numValidators()(uint256)"
  is: 1
  says: "one validator is listed"
  for:
  - what
  - evidence-2
  - justification
- id: "isval"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "checkValidator(address)(bool)"
  args: ["0x8efd82f00b86702186d7ce5849de1d565ad2ec75"]
  is: true
  says: "0x8efd82f0 is a validator"
  for:
  - what
  - evidence-2
- id: "vnonce"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "nonce()(uint256)"
  is: 0
  says: "no signed validator change has ever run"
  for:
  - notes
- id: "no-1271"
  bytecode: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  has: "1626ba7e"
  absent: true
  says: "the ERC-1271 selector is not in the code"
  for:
  - notes
- id: "add-open"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])"
  args: ["0x0000000000000000000000000000000000000001", [27], ["0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be"], ["0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a"]]
  reverts_with: "Not signed by enough validators"
  says: "addValidator from any sender gets to the validator-signature count"
  for:
  - evidence-2
  - justification
- id: "wd-eth"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawETH(uint256,bytes)"
  args: [1, "0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b"]
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  reverts_with: "Message not signed by a validator"
  says: "an ETH withdrawal, even by the owner, needs a signature that recovers to a validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "wd-erc20"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC20(uint256,bytes,address)"
  args: [1, "0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b", "0xb8c77482e45f1f44de1745f52c74426c631bdd52"]
  reverts_with: "Message not signed by a validator"
  says: "a token withdrawal needs a signature that recovers to a validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "sel-wd721x"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC721X(uint256,uint256,bytes,address)"
  says: "NFT withdrawals take a signature too"
  for:
  - what
- id: "owner"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "owner()(address)"
  is: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  says: "the owner, whose call above still needs a validator signature"
  for:
  - evidence-1
- id: "dai"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe080079ac12521d57573f39543e1725ea3e16dcc"]
  is: 1000000000000000000000
  says: "the gateway holds 1,000 DAI"
  for:
  - what
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-e080079a-rotate-signer-before-migrating
---

## What happens

This gateway holds tokens and NFTs users deposited for another chain. It pays a withdrawal that its one validator signed with ECDSA. A quantum attacker who derives that key can withdraw the ETH, NFTs and most tokens in it, such as 1,000 DAI.

## Evidence

- [The code](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code) refuses withdrawals that carry no signature of a listed validator, even from its owner.
- The gateway lists [one validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75), and a new one needs the validator's own signature.
- It holds [1,000 DAI](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc) and other deposited tokens.

## Reviewer notes

### Mechanism

Unverified, with the functions of Loom's transfer gateway. withdrawETH, withdrawERC20, withdrawERC721 and withdrawERC721X recover a signature with ecrecover and require a listed validator. addValidator and removeValidator count validators' votes; nonce() is 0, so the set never changed. The contract isn't a proxy. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on the validator's signature, and nothing shows that the validator still signs.

### Checks

- eth_getCode at block 26,700,000: 9,620 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x620118ad98f2f2c02c823edf96555f8c6494c163
- Sourcify and Etherscan for 0xe080079ac12521d57573f39543e1725ea3e16dcc: not verified
- value at block 26,700,000: 0.24 ETH + 2 priced tokens = $17,386
- Ruled out: an ERC-1271 path: the selector is not in the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
