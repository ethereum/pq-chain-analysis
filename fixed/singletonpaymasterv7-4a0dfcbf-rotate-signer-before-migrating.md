---
id: singletonpaymasterv7-4a0dfcbf-rotate-signer-before-migrating
format: 2
title: 'SingletonPaymasterV7: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Its EntryPoint deposit is 0; once funded, a signer whose account takes real code stops sponsoring.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  name: SingletonPaymasterV7
  code: verified
  code_url: https://etherscan.io/address/0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e865577fdf12fb8215580d424c48f944ad408e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, add another key with addSigner and remove the old one with
  removeSigner.
evidence_level: source
checks:
- id: recover
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/SingletonPaymasterV7.sol
  line: 137
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: _validateVerifyingMode recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/SingletonPaymasterV7.sol
  line: 139
  has: bool isSignatureValid = signers[recoveredSigner];
  says: the recovered address must be on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: recover-erc20
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/SingletonPaymasterV7.sol
  line: 165
  has: address recoveredSigner = ECDSA.recover(hash, cfg.signature);
  says: _validateERC20Mode recovers a signer with ECDSA
  for:
  - what
- id: match-erc20
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/SingletonPaymasterV7.sol
  line: 167
  has: bool isSignatureValid = signers[recoveredSigner];
  says: ERC-20 mode also requires a listed signer
  for:
  - what
- id: no-1271
  bytecode: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: remove
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/base/MultiSigner.sol
  lines:
  - 45
  - 48
  has: function removeSigner(address _signer) public onlyOwner {
  says: the owner can take a key off the signer list
  for:
  - action
  - evidence-2
  - what
- id: add
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/base/MultiSigner.sol
  lines:
  - 50
  - 53
  has: function addSigner(address _signer) public onlyOwner {
  says: the owner can put a key on the signer list
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  fn: owner()(address)
  is: '0x8e865577fdf12fb8215580d424c48f944ad408e7'
  says: the owner, who can call addSigner and removeSigner, is this account
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0x8e865577fdf12fb8215580d424c48f944ad408e7'
  is: 5
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
- id: owner-not-signer
  call: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  fn: signers(address)(bool)
  args:
  - '0x8e865577fdf12fb8215580d424c48f944ad408e7'
  is: false
  says: the owner itself is not on the signer list
  for:
  - notes
- id: entrypoint
  call: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  fn: entryPoint()(address)
  is: '0x7e868b7b745123b4448004960482b7fc19433775'
  says: the paymaster's EntryPoint is this contract
  for:
  - what
- id: guard-state
  call: '0x7e868b7b745123b4448004960482b7fc19433775'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  is: 0
  says: the paymaster's deposit on its EntryPoint is 0 at the block
  for:
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x7e868b7b745123b4448004960482b7fc19433775'
  file: contracts/core/EntryPoint.sol
  line: 548
  has: revert FailedOp(opIndex, "AA31 paymaster deposit too low");
  says: the EntryPoint refuses a sponsored op when the paymaster deposit is below the prefund
  for:
  - what
- id: guard-prefund
  source: '0x7e868b7b745123b4448004960482b7fc19433775'
  file: contracts/core/EntryPoint.sol
  line: 427
  has: requiredPrefund = requiredGas * mUserOp.maxFeePerGas;
  says: the prefund is gas times maxFeePerGas, nonzero for any op with a nonzero fee
  for:
  - what
- id: guard-before-sig
  source: '0x7e868b7b745123b4448004960482b7fc19433775'
  file: contracts/core/EntryPoint.sol
  line: 553
  has: 'IPaymaster(paymaster).validatePaymasterUserOp{gas: pmVerificationGasLimit}('
  says: the deposit check runs before the paymaster's signature check
  for:
  - what
- id: guard-setter
  source: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  file: src/base/BasePaymaster.sol
  line: 25
  has: function deposit() public payable {
  says: deposit is public and payable, so anyone can fund the EntryPoint deposit
  for:
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x8e865577fdf12fb8215580d424c48f944ad408e7'
  is: []
  says: the owner can add a signer with a direct call
  for:
  - notes
- id: signer-remove-owner
  call: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x8e865577fdf12fb8215580d424c48f944ad408e7'
  is: []
  says: the owner can remove a signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4a0dfcbf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pimlico SingletonPaymasterV7: both modes need an ECDSA signature from a listed signer (two deployment
    signers still listed, code-less); owner (live, 7702-delegated) can rotate with addSigner/removeSigner; EntryPoint
    deposit 0, anyone can fund, so dormant not closed. Migration notice, INFORMATIONAL (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Settled by source and node: ECDSA.recover then signers[] at SingletonPaymasterV7.sol:137-139,165-167, no 1271 selector, onlyOwner add/removeSigner, owner live; deposit 0 so dormant."
  claims: "b2d7c27e376efd2d29f5dfba09efe72b3542c35d4cc9f70cb8155211a3c8c309"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "d38a16a7fc15eff32b2323232018eadd9148b68bb6b9680c9716deddf921714e"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: addSigner/removeSigner are onlyOwner (MultiSigner.sol 45-53), live owner succeeds, stranger refused (3 new checks ok); no $ figure; unfixed removed correctly"
  claims: "b723347563f9ffefee50104ea76980249ee3fb3d9683d1e1b3a2ae16c7cb3e68"
related: []
---

## What happens

This paymaster sponsors operations only when a key on its signer list signs them with ECDSA; its deposit is 0, so it sponsors nothing until funded. Then a signer with real code breaks sponsorships: the recovery runs before any code of the signer. The owner can change the list.

## Evidence

- [_validateVerifyingMode](https://etherscan.io/address/0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8#code) recovers the signature with ECDSA and accepts only an address on its signer list.
- [deposit](https://etherscan.io/address/0x4a0dfcbf1cc8385f530a183f23706fc9ee58f2b8#code) is public; the EntryPoint deposit is 0, so nothing is sponsored until someone funds it. Only the owner can call addSigner and removeSigner.

## Reviewer notes

### Mechanism

_validateVerifyingMode (src/SingletonPaymasterV7.sol, line 137) and _validateERC20Mode (line 165) recover a signer with ECDSA and test it against the signers mapping (lines 139 and 167); a failed match returns a signature failure to the EntryPoint. Neither isValidSignature selector is in the runtime code. addSigner and removeSigner (src/base/MultiSigner.sol, lines 45-53) are onlyOwner. Under EIP-8151 the recovery returns no address for a signer with real code, so its signatures are refused; a delegated account still recovers. The EntryPoint this paymaster uses (entryPoint(), immutable) is 0x7e868b7b745123b4448004960482b7fc19433775, a verified EntryPoint whose _validatePaymasterPrepayment reverts AA31 (line 548) when the paymaster deposit is below the prefund (gas times maxFeePerGas, line 427), before it calls validatePaymasterUserOp (line 553). The deposit is 0 at the block, so the signed path is dormant; deposit() (BasePaymaster.sol line 25) is public and payable, so anyone can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and SignatureCheckerLib is imported but never called.
- Ruled out: the owner as a signer: signers(owner) is false at the block.
- Ruled out: a dead owner: the owner is an EOA with an EIP-7702 delegation and nonce 5, so it can still call addSigner and removeSigner.
- Ruled out: a closed path: the EntryPoint deposit is 0, but deposit() is public, so the path is dormant, not closed.
- Ruled out: a sponsorship without the signer: both modes (verifying and ERC-20) require a listed signer; any other mode reverts.

### Questions

- Which addresses are on the signer list at the block? The constructor sets the first signers without an event, and later changes are only in SignerAdded and SignerRemoved logs; the deployment (by the owner at its nonce 2) and those logs need reading.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census session's ruling on #5704 (AGENTS.md ruling 1 of 2026-12-23): a live owner replaces signers by a direct call behind onlyOwner; unfixed no-vouch removed.
