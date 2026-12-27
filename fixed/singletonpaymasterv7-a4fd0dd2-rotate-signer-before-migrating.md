---
id: singletonpaymasterv7-a4fd0dd2-rotate-signer-before-migrating
format: 2
title: 'SingletonPaymasterV7: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The EntryPoint deposit is 0; once anyone funds it, a signer with real code breaks sponsorships.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4fd0dd242f7e51caee98de78d93d5b717b542e3'
  name: SingletonPaymasterV7
  code: bytecode
  code_url: https://etherscan.io/address/0xa4fd0dd242f7e51caee98de78d93d5b717b542e3#code
  copies: 10
  family: a6775737d2ab5a461a76a63f0d4b5bed
  upgradeable: 'no'
  admin: '0xeb7a5de7924946082520fc2b3d953fdf12684804'
value:
  usd: 23
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use removeSigner so that another key can sign in its place.
evidence_level: bytecode
checks:
- id: recover
  source: '0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0'
  file: src/SingletonPaymasterV7.sol
  line: 115
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: _validateVerifyingMode recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa4fd0dd242f7e51caee98de78d93d5b717b542e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4fd0dd242f7e51caee98de78d93d5b717b542e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0'
  file: src/SingletonPaymasterV7.sol
  line: 117
  has: bool isSignatureValid = signers[recoveredSigner];
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0'
  file: src/base/MultiSigner.sol
  line: 45
  has: function removeSigner
  says: removeSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 533
  has: 'revert FailedOp(opIndex, "AA31 paymaster deposit too low");'
  says: The EntryPoint reverts a sponsored op when the paymaster's deposit cannot cover the prefund
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-prefund
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 412
  has: 'requiredPrefund = requiredGas * mUserOp.maxFeePerGas;'
  says: The required prefund is the gas times maxFeePerGas, so it is nonzero for every op with a nonzero fee
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: entrypoint
  call: '0xa4fd0dd242f7e51caee98de78d93d5b717b542e3'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: The paymaster's EntryPoint is the v0.7 EntryPoint
  for:
  - what
  - evidence-2
  - notes
- id: guard-before-sig
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 538
  has: 'IPaymaster(paymaster).validatePaymasterUserOp{gas: pmVerificationGasLimit}('
  says: The deposit check runs before the EntryPoint calls the paymaster's signature check
  for:
  - what
  - notes
- id: guard-state
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4fd0dd242f7e51caee98de78d93d5b717b542e3'
  is: 0
  says: The paymaster's deposit on the EntryPoint is 0 at the block, so the guard fails
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0'
  file: src/base/BasePaymaster.sol
  line: 25
  has: 'function deposit() public payable {'
  says: deposit is public and payable, so anyone can fund the paymaster's EntryPoint deposit
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xa4fd0dd242f7e51caee98de78d93d5b717b542e3'
  fn: owner()(address)
  is: '0xeb7a5de7924946082520fc2b3d953fdf12684804'
  says: The owner, who can call removeSigner and addSigner, is this account
  for:
  - evidence-2
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: withdraw-owner
  source: '0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0'
  file: src/base/BasePaymaster.sol
  lines:
  - 34
  - 34
  has: 'public onlyOwner'
  says: the paymaster's balance leaves only by the owner's withdrawTo
  for:
  - whose
- id: setter-ok
  call: "0xa4fd0dd242f7e51caee98de78d93d5b717b542e3"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0xeb7a5de7924946082520fc2b3d953fdf12684804"
  is: "0x"
  says: the owner replaces the signer by a direct call (addSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0xa4fd0dd242f7e51caee98de78d93d5b717b542e3"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
- id: name
  source: "0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0"
  file: src/SingletonPaymasterV7.sol
  line: 30
  has: "contract SingletonPaymasterV7 is "
  says: "the source verified for a contract with the same code declares SingletonPaymasterV7"
  for: [name]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000a4fd0dd242f7e51caee98de78d93d5b717b542e3"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x6000353f60005260206000f3"
  is: "0x2392f03105816c728c5d72cbc3cff2550c48fd3335a5242298926cd83c3a31a8"
  says: "this paymaster's code hash"
  for: [name, what, evidence-1, notes]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000040d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x6000353f60005260206000f3"
  is: "0x2392f03105816c728c5d72cbc3cff2550c48fd3335a5242298926cd83c3a31a8"
  says: "the verified contract's code hash is the same, so its source is this paymaster's too"
  for: [name, what, evidence-1, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EntryPoint.sol:533 reverts AA31 before validatePaymasterUserOp (538) when deposit < gas*maxFeePerGas (412); deposit 0 at block; deposit() public; removeSigner onlyOwner"
  claims: "c76c1ac6fc027715f471286fb15765feb2add39c0e5c141196cc40645f462e94"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "049e6d3dc884525bb824e9c0317923d4febbc931034c8ac1ffd1a18e3cce6d77"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the paymaster's balance leaves only by the owner's withdrawTo, so whose is operator; the recovery runs before any code of the signer, so unfixed no-vouch holds"
  claims: "c1033985662d31c5654973d16d23c50e7d241b6d58636cf93b3f8f246fce95a4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "7981c30612f48b88c15252dcf14881c5f75820864f17de0c74af97121a93739b"
related: []
---

## What happens

SingletonPaymasterV7 sponsors nothing: its deposit is 0, so the EntryPoint refuses every operation with a nonzero fee before the paymaster's check. Once funded, a signer with real code breaks sponsorships: the recovery runs before any code of the signer. removeSigner changes who may sign.

## Evidence

- [_validateVerifyingMode](https://etherscan.io/address/0x40d10dc5abdbf18cc75cef7b3ef1f1ea0f86caf0#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [deposit](https://etherscan.io/address/0xa4fd0dd242f7e51caee98de78d93d5b717b542e3#code) is public; the EntryPoint deposit is 0, so ops with a nonzero fee are refused and nothing is sponsored until someone funds it. Only the owner can call removeSigner.

## Reviewer notes

### Mechanism

_validateVerifyingMode (src/SingletonPaymasterV7.sol, line 107) recovers a signer on line 115 and tests it on line 117 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. removeSigner (src/base/MultiSigner.sol, line 45) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999. Etherscan shows its source only as a Similar Match, so the source lines are read at 0x40d1…caf0, verified and with the same code (`same-code`, `same-code-twin`); 10 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: entryPoint() is the v0.7 EntryPoint, whose _validatePaymasterPrepayment reverts AA31 (line 533) when the deposit cannot cover the prefund, before it calls validatePaymasterUserOp (line 538). The prefund is gas times maxFeePerGas (line 412) and the deposit is 0 at the block, so every op with a nonzero fee is refused before the signature check and the paymaster sponsors nothing. The path is not closed for good: deposit() (BasePaymaster.sol, line 25) is public and payable, so anyone can fund it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.
- Covered: the owner 0xeb7a…4804 replaces the signer by addSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
