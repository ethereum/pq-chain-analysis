---
id: usdm-59d9356e-signed-shortcut-lost
format: 2
title: USDM holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: The gasless approval is lost only by a holder's own migration; the direct approve call remains, so
  this is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  name: USDM
  project: mountain-protocol
  label: 'Mountain Protocol: USDM Token'
  code: verified
  code_url: https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code
  proxy_of: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  copies: 2
  family: 7217f9ac3c617a07b882605ab0d7bfde
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 377
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that an approve call from the account
  keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  says: the code behind this address is the implementation whose source is cited
  for:
  - evidence-1
- id: permit-fn
  selector: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation carries the permit function
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x667dd7ecf414c5d6edd76f243d40856aa638ff44'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x466e61b6'
  says: permit runs at this address and rejects an expired deadline
  for:
  - what
- id: recover
  source: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  file: contracts/USDM.sol
  line: 733
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile call the change restricts
  for:
  - evidence-1
  - what
- id: compare
  source: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  file: contracts/USDM.sol
  lines:
  - 735
  - 737
  has: if (signer != owner) { revert ERC2612InvalidSignature(owner, spender); }
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-fn
  source: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  file: contracts/USDM.sol
  line: 553
  has: function approve(address spender, uint256 amount) external returns (bool) {
  says: the same allowance can be set by a direct call
  for:
  - action
  - evidence-3
  - justification
- id: msg-sender
  source: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  file: contracts/USDM.sol
  line: 554
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself, with no signature and no code test
  for:
  - action
  - evidence-3
  - justification
- id: approve-code-caller
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x57f5e098cad7a3d1eed53991d4d66c45c9af7812'
  is: true
  says: a caller with code sets an allowance through approve
  for:
  - action
  - evidence-3
- id: supply
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: totalSupply()(uint256)
  is: '1283532339622438956314696'
  says: 1,283,532 USDM are issued, so the token is in use
  for:
  - what
- id: paused
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: delegation
  code: '0x667dd7ecf414c5d6edd76f243d40856aa638ff44'
  is: delegation
  bytes: 23
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the account that used permit holds a delegation, not real code
  for:
  - evidence-2
  - what
- id: permit-log
  logs: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000667dd7ecf414c5d6edd76f243d40856aa638ff44'
  - '0x000000000000000000000000c92e8bdf79f0507f65a392b0ab4667716bfe0110'
  from: 26438136
  to: 26438136
  count: 1
  has: ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
  says: this token granted that account's allowance in that block
  for:
  - evidence-2
- id: permit-tx
  tx: '0x64f32c783674176dd1714d850e2f0a5886053966b6b3aa109502eeca6be8f310'
  to: '0x9008D19f58AAbD9eD0D60971565AA8510560ab41'
  ok: true
  says: the transaction that carried the permit succeeded
  for:
  - evidence-2
- id: project
  source: '0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e'
  file: contracts/USDM.sol
  line: 14
  has: '@title Mountain Protocol USD Contract'
  says: the verified source names Mountain Protocol
  for:
  - project
- id: project-repo
  ref: https://github.com/mountainprotocol/tokens/blob/2f0e2f08362fc44360357627b390d21b42031265/README.md
  says: Mountain Protocol's own repository for this token names the team
  for:
  - project
- id: eip-7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still returns an address that holds only a delegation indicator
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59d9356e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDM (Mountain Protocol), verified. Its EIP-2612 permit recovers the holder with ECDSA only and compares
    the result with the owner named in the call; no ERC-1271 selector and no code test. A holder whose account takes
    real code loses the gasless approval, while a direct approve from that account still works, so nothing is locked:
    PQ-19, INFORMATIONAL. The 1.28M figure is totalSupply at the block, not what this address holds (it holds nothing);
    the evidence permit sits inside a CoW settlement and emitted the matching Approval, and that holder''s account
    carries a 23-byte delegation, which the change still recovers. Refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the recovered address to equal the owner (USDM.sol:733, 735), the runtime has neither ERC-1271 selector, and approve from the account stays open (USDM.sol:553-554), so only a holder's own migration loses the gasless approval."
  claims: "c7e2cf8dac5e84939422b6fd3610864ae2801edfee353c44adcc6a9fe5a9f6b1"
related: []
---

## What happens

USDM is an ERC-20 with 1.28 million tokens issued; permit approves a spender by ECDSA signature. The recovered address must equal the owner named in the call; the code never asks the owner's account. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [The permit function](https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call; no contract signature is asked.
- [This transaction](https://etherscan.io/tx/0x64f32c783674176dd1714d850e2f0a5886053966b6b3aa109502eeca6be8f310) grants an allowance through this token's permit for an account that holds an EIP-7702 delegation.
- [approve](https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code) sets an allowance from the caller's own account, so the direct way stays open.

## Reviewer notes

### Mechanism

permit (contracts/USDM.sol lines 718-740) checks the deadline, builds the EIP-712 digest with the owner's current nonce, recovers the signer with ECDSAUpgradeable.recover (line 733, which calls ecrecover at ECDSAUpgradeable.sol line 139) and reverts unless the signer equals the owner argument (lines 735-737); it then sets the allowance. The source has no ERC-1271 branch and no other signature check, and neither isValidSignature selector is in the runtime code. approve (lines 553-559) sets the same allowance from _msgSender(), so the act does not need a signature. Under the change a recovery returns no address when the recovered account's raw code is neither empty nor a 23-byte delegation indicator, so permit fails for that owner while a delegated account still recovers. The proxy's EIP-1967 slot holds 0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e, where the source is verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code test: neither isValidSignature selector is in the implementation's runtime code and the source has no such branch, so a signer with real code is not asked another way.
- Ruled out: A signature another party holds and acts on later: permit checks and uses the signature in the same call, setting the allowance in that transaction, so nothing is re-checked on chain afterwards.
- Ruled out: A fixed gas amount: the recovery is a plain Solidity call to the precompile through ECDSAUpgradeable.recover, which forwards all gas; the study's scan records no constant gas for this code, so the higher price of a recovery fails nothing here by itself.
- Ruled out: A closed path: permit is reachable at this address (a call with an expired deadline reverts with the contract's own deadline error), a real transaction at block 26,438,136 set an allowance through it, and the token is not paused at the block.
- Ruled out: An unused copy: this address is in use, 863 blocks before the pinned block, so the card is about it alone even though another address runs the same code.
- Ruled out: The account seen using permit holds a 23-byte EIP-7702 delegation, which the change still recovers, so it is not an example of a loss; only real code loses the path.
- Ruled out: A direct call that a holder with real code cannot make: approve is a public function with no code test on the caller, and a call from a contract address returns true; an account that can make a call from itself still grants an allowance.
- Ruled out: Another signed function left out: no function in the source recovers a signature except permit and the ECDSA library it calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
