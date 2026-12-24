---
id: contract-05ecba1d-fixed-signer
format: 2
title: Token drop claims stop if the fixed signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  code: bytecode
  code_url: https://etherscan.io/address/0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9f815b3c0bd46454ce8444704c16fc5a8a1c3b71'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Withdraw the unclaimed tokens and redeploy with a new signer before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  has: 6000600182848787604051600081526020016040526040516103cd9493929190610e61565b6020604051602081039080840390855afa
  says: claim calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - what
- id: compare
  bytecode: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  has: 8073ffffffffffffffffffffffffffffffffffffffff167f000000000000000000000000cceb231309fc453c7a1fd812b73502c4323edff073ffffffffffffffffffffffffffffffffffffffff161461048957
  says: the recovered address must equal 0xcceb231309fc453c7a1fd812b73502c4323edff0, a constant in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: pay
  bytecode: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  has: 5b6104938787610901565b7f0000000000000000000000003fca093a8945290ed6e28d6d95943f26b53c8bdd73ffffffffffffffffffffffffffffffffffffffff1663a9059cbb
  says: after a match it marks the recipient claimed and calls transfer on the token 0x3fca093a8945290ed6e28d6d95943f26b53c8bdd
  for:
  - what
- id: selectors
  bytecode: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  has: 60003560e01c80639049682e116100665780639049682e1461010e578063963084a01461012c578063d9caed1214610148578063f2fde38b14610164578063fc0c546a1461018057610093565b8063238ac93314610098578063715018a6146100b65780638cc08025146100c05780638da5cb5b146100f057
  says: 'the dispatcher lists nine functions: claim, withdraw, ownership, getters, isClaimed; none sets a signer'
  for:
  - action
  - justification
  - what
- id: bad-sig
  call: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  fn: claim(address,uint256,bytes32,bytes32,uint8)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  reverts_with: 'MasterClaim: Invalid signer.'
  says: a claim whose signature does not recover the fixed signer is refused
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: signer
  call: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  fn: signer()(address)
  is: '0xcceb231309fc453c7a1fd812b73502c4323edff0'
  says: signer() returns the fixed key
  for:
  - evidence-1
- id: signer-code
  code: '0xcceb231309fc453c7a1fd812b73502c4323edff0'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - notes
- id: signer-nonce
  nonce: '0xcceb231309fc453c7a1fd812b73502c4323edff0'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: token
  call: '0x3fca093a8945290ed6e28d6d95943f26b53c8bdd'
  fn: symbol()(string)
  is: MERKLE
  says: the token paid out is MERKLE
  for:
  - evidence-2
  - what
- id: balance
  call: '0x3fca093a8945290ed6e28d6d95943f26b53c8bdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  is: 10000000000000000000000000
  says: the contract holds 10,000,000 MERKLE (18 decimals)
  for:
  - evidence-2
- id: owner
  call: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  fn: owner()(address)
  is: '0x9f815b3c0bd46454ce8444704c16fc5a8a1c3b71'
  says: the owner is 0x9f815b3c0bd46454ce8444704c16fc5a8a1c3b71, not the signer
  for:
  - action
  - what
  - whose
- id: owner-live
  nonce: '0x9f815b3c0bd46454ce8444704c16fc5a8a1c3b71'
  min: 511
  says: the owner key has sent at least 511 transactions, so it is live
  for:
  - notes
- id: owner-withdraw
  call: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  data: '0xd9caed120000000000000000000000003fca093a8945290ed6e28d6d95943f26b53c8bdd0000000000000000000000009f815b3c0bd46454ce8444704c16fc5a8a1c3b71000000000000000000000000000000000000000000084595161401484a000000'
  from: '0x9f815b3c0bd46454ce8444704c16fc5a8a1c3b71'
  is: ''
  says: withdraw(token, owner, 10,000,000 MERKLE) called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw-owner-only
  call: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  data: '0xd9caed120000000000000000000000003fca093a8945290ed6e28d6d95943f26b53c8bdd0000000000000000000000009f815b3c0bd46454ce8444704c16fc5a8a1c3b71000000000000000000000000000000000000000000084595161401484a000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdraw is refused for anyone but the owner
  for:
  - notes
- id: no-1271
  bytecode: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-proxy
  storage: '0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-05ecba1d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MERKLE claim contract: claim pays only on an ECDSA signature from the fixed signer
    0xcceb..dff0, which nothing replaces. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if the signer moves
    to real code; the live owner withdraws all 10,000,000 MERKLE without a signature, so nothing is locked. Refuter
    agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the recovery with constant 0xcceb..dff0; no setter or ERC-1271; owner withdraw needs no signature"
  claims: "5b9182a5d43bb784332e5adb1082b6bd22a42224520027000ecb25786d6d8320"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "fcee0910a616631b1554e1614fdc5f01cc82e8c96c3e10ce9090ff4c49a8c4bc"
related: []
---

## What happens

This contract pays MERKLE tokens to an address once, when one signer key set in its code signs that address and amount. No function replaces that key, so if its account moves to real code every claim fails. Claimants cannot make it vouch. The owner can still withdraw all tokens.

## Evidence

- The [contract code](https://etherscan.io/address/0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24#code) compares the recovered address with 0xcceb…dff0, a constant, and otherwise reverts with "Invalid signer".
- The contract holds 10,000,000 MERKLE, which its owner's [withdraw](https://etherscan.io/address/0x05ecba1df915b8cb4ea51055a0f1a354f9a93f24#code) can move out in full.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly. claim(address,uint256,bytes32,bytes32,uint8), selector 0x963084a0: reverts 'Drop already claimed' if the recipient's slot in a mapping is set; hashes abi.encode(constant 0xc6f6...6103, address(this), recipient, amount), wraps it in the Ethereum Signed Message prefix, calls precompile 0x01 with all remaining gas (GAS STATICCALL), and requires the result to equal the PUSH32 immutable 0xcceb231309fc453c7a1fd812b73502c4323edff0, else 'MasterClaim: Invalid signer.'. It then marks the recipient claimed and calls transfer(recipient, amount) on the immutable token 0x3fca...8bdd (MERKLE). The signer sits in the runtime code, not in storage; the dispatcher lists nine functions (claim, withdraw, transferOwnership, renounceOwnership, owner, signer, token, isClaimed and a constant getter 0x9049682e), none of which sets a signer, and the code has no DELEGATECALL or proxy slot. withdraw(address token, address to, uint256 amount), owner-only, sends ETH or any token; an eth_call from the owner withdrawing the full MERKLE balance succeeds at the block. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the only check is the comparison with the constant.
- Ruled out: a direct call by the signer that does the same act: claim has no caller branch, and the signer is not the owner (owner() is 0x9f81...3b71); the owner's withdraw is another key's path.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a key already unusable: the signer address has no code and nonce 0 at the block (never sent a transaction), so it is presumed live.
- Ruled out: a signature another party relied on earlier: the signature is checked in the same call that pays, so this is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
