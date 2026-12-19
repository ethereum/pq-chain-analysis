---
id: contract-d10528a2-rotate-signer-before-migrating
format: 2
title: Batch sender's executor key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the executor's account takes real code; its admin can replace the executor first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  code: bytecode
  code_url: https://etherscan.io/address/0xd10528a252c8a1bb06f690abadadcf7df891328b#code
  copies: 2
  family: 719d658217a1edf22ea6e3c662b6b726
  upgradeable: 'no'
value:
  usd: 37
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move the executor role to a new key with grantEexcuteRole and removeEexcuteRole before the old account takes
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  has: 60019060a0016020604051602081039080840390855afa15801561179d
  says: the code calls the ecrecover precompile (address 1) and forwards all its gas
  for:
  - evidence-1
  - justification
  - what
- id: illegal
  bytecode: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  has: 14da59db995c881a5cc81a5b1b1959d85b
  says: the code holds the revert text 'Signer is illegal' that a recovered signer without the role meets
  for:
  - evidence-1
  - what
- id: roleconst
  bytecode: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  has: cebf517aa4440d1d125e0355aae64401211d0848a23c02cc5d29a14822580ba4
  says: the executor role id is a constant in the code, next to the signer check
  for:
  - evidence-1
  - what
- id: eth
  selector: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: batchTransferEth(address[],uint256[],uint256,bytes)
  says: the contract has a batch ETH transfer that takes a signature as its last argument
  for:
  - what
- id: erc20
  selector: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: batchTransferERC20(address,address[],uint256[],uint256,bytes)
  says: a batch token transfer with a signature argument
  for:
  - what
- id: nft
  selector: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: batchTransferNFT((address[],address[],uint256[],uint256[],uint8[]),uint256,bytes)
  says: a batch NFT transfer with a signature argument
  for:
  - what
- id: grant
  selector: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: grantEexcuteRole(address)
  says: a function that grants the executor role
  for:
  - action
  - justification
- id: remove
  selector: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: removeEexcuteRole(address)
  says: a function that removes the executor role
  for:
  - action
- id: noadmin
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: grantEexcuteRole(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: The caller is not admin
  says: an account without the admin role cannot grant the executor role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4d2e1a38d07eadf5c62cfdaf93547dae09f1ef83'
  is: true
  says: the account holds the admin role
  for:
  - evidence-2
  - what
- id: adminn
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one holder
  for:
  - evidence-2
- id: exec
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xcebf517aa4440d1d125e0355aae64401211d0848a23c02cc5d29a14822580ba4'
  - 0
  is: '0x4d2e1a38d07eadf5c62cfdaf93547dae09f1ef83'
  says: the executor role's first holder is the same account
  for:
  - evidence-2
  - justification
  - what
- id: execn
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xcebf517aa4440d1d125e0355aae64401211d0848a23c02cc5d29a14822580ba4'
  is: 1
  says: the executor role has one holder
  for:
  - evidence-2
- id: eoa
  code: '0x4d2e1a38d07eadf5c62cfdaf93547dae09f1ef83'
  is: empty
  says: that account has no code, so it signs with its own key
  for:
  - evidence-2
  - what
- id: eoan
  nonce: '0x4d2e1a38d07eadf5c62cfdaf93547dae09f1ef83'
  min: 138
  says: that account has sent 138 transactions
  for:
  - evidence-2
- id: feeoff
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  fn: isFeeActive()(bool)
  is: false
  says: the fee switch is off at the block
  for:
  - what
- id: nosig
  call: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  data: '0xe7c393f7000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a batch call with an empty signature does not revert while the fee switch is off
  for:
  - what
- id: no1271a
  bytecode: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector 0x1626ba7e
  for:
  - notes
- id: no1271b
  bytecode: '0xd10528a252c8a1bb06f690abadadcf7df891328b'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector 0x20c13b0b
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d10528a2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A batch ETH, token and NFT sender (unverified; read from the bytecode): one plain account is
    both its only executor and admin; its signature check runs only when the fee switch is on, and it is off at
    the block, so nothing fails under EIP-8151 today and the notice is dormant. A migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL; a candidate. The refuter agreed. The family has one other member under a
    different code hash that could not be resolved to an address.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief checks pass; a state override setting the fee flag (slot 3 bit 160) made an empty-signature batch revert with an ECDSA error, and the sole executor and admin is one EOA."
  claims: "a13ad025a27e545b8d6b9c4fcd6f96990f27f92cc431984f42e5c3eaeb630190"
related: []
---

## What happens

This contract sends ETH, tokens and NFTs to many addresses in one call. Its batch call checks an executor's ECDSA signature once the fee switch is on; it is off. One plain account is executor and admin; if it takes real code, its signatures stop counting.

## Evidence

- [Contract code](https://etherscan.io/address/0xd10528a252c8a1bb06f690abadadcf7df891328b#code) recovers a signature with ECDSA and wants the signer to hold the executor role.
- Only the admin, [one plain account](https://etherscan.io/address/0x4d2e1a38d07eadf5c62cfdaf93547dae09f1ef83), can replace the executor, and it is the executor too.

## Reviewer notes

### Mechanism

The bytecode (unverified) recovers a signature with ECDSA (OpenZeppelin-style, all gas forwarded to the precompile) over a hash of the batch arguments, the contract address and the chain id, and reverts with 'Signer is illegal' unless the recovered address holds the executor role (constant cebf517a..., keccak of EXECUTE_ROLE). The three batch transfers reach this check only when the fee flag in slot 3 is set (feeSwitch, admin only); with the flag set, a state-override call reverted with ECDSA errors for an empty or bad signature. The flag is off at the block. grantEexcuteRole and removeEexcuteRole (admin only) replace executors; grantRole and revokeRole also exist. One EOA is the sole admin and sole executor.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code, so none.
- Ruled out: Fixed gas: the precompile gets all remaining gas (GAS before STATICCALL), so no PQ-14 issue.
- Ruled out: withDraw sends the contract's ETH to the admin with transfer (2,300 gas); the admin acts by a direct call, not a signature.

### Questions

- Which function the executor signature authorises (it looks like a fee approval) is read from unverified bytecode; the source is not published.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
