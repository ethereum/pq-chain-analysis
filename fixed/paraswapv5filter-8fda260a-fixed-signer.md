---
id: paraswapv5filter-8fda260a-fixed-signer
format: 2
title: Argent's Paraswap filter stops if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed key's account takes real code; Argent's registry owner can install a new
  filter first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  name: ParaswapV5Filter
  project: argent
  code: verified
  code_url: https://etherscan.io/address/0x8fda260a177b9b5cb405745957a3ab6736795de9#code
  copies: 2
  family: 46ba5735ffda4abe39a46619c6bc2884
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 113
impact: liveness
action: Point Paraswap's entry in the Argent dapp registry to a filter with a new key before the signing key's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  file: ParaswapV5Filter.sol
  line: 47
  has: return ecrecover(_signedHash, v, r, s) == _account;
  says: the signature is recovered with ECDSA and compared with the given account
  for:
  - evidence-1
  - justification
  - what
- id: call-signer
  source: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  file: ParaswapV5Filter.sol
  line: 29
  has: return validateSignature(signedHash, signature, masterSigner);
  says: isValid compares the recovered address with masterSigner
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  file: ParaswapV5Filter.sol
  lines:
  - 5
  - 9
  has: address private immutable masterSigner; constructor(address _masterSigner) { masterSigner = _masterSigner;
    }
  says: masterSigner is an immutable set only in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: signer-const
  bytecode: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  has: 297a5131249cef7d887e6c23d170de6cf3dc7346
  says: the deployed code holds the signer 0x297a...7346
  for:
  - evidence-1
  - what
- id: wallet-hash
  source: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  file: ParaswapV5Filter.sol
  line: 33
  has: keccak256(abi.encodePacked(_wallet, _deadline, _swapData));
  says: the signed message names the wallet that makes the swap
  for:
  - whose
- id: deadline
  source: '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  file: ParaswapV5Filter.sol
  lines:
  - 24
  - 26
  has: if (deadline < block.number) { return false; }
  says: each signature carries its own deadline block; no global window
  for:
  - what
- id: signer-eoa
  code: '0x297a5131249cef7d887e6c23d170de6cf3dc7346'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x297a5131249cef7d887e6c23d170de6cf3dc7346'
  is: 1080
  says: the signing key's account has sent 1,080 transactions
  for:
  - what
- id: reg-entry
  call: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  fn: getAuthorisation(uint8,address)(address,uint64)
  args:
  - 0
  - '0xdef171fe48cf0115b1d80b88dc8eab59176fee57'
  is:
  - '0x8fda260a177b9b5cb405745957a3ab6736795de9'
  - 1652091132
  says: Argent's registry 0 authorises Paraswap's Augustus V5 through this filter, valid since 2022-05-09
  for:
  - evidence-2
  - what
- id: reg-pending
  call: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  fn: pendingFilterUpdates(uint8,address)(bytes32)
  args:
  - 0
  - '0xdef171fe48cf0115b1d80b88dc8eab59176fee57'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no filter change is pending for Paraswap
  for:
  - what
- id: reg-isvalid
  source: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  file: DappRegistry.sol
  lines:
  - 91
  - 95
  has: if(filter == address(0) || IFilter(filter).isValid(_wallet, _spender, _to, _data)) {
  says: the registry authorises a dapp call only when its filter's isValid returns true
  for:
  - evidence-2
  - what
  - whose
- id: reg-update
  source: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  file: DappRegistry.sol
  lines:
  - 247
  - 251
  has: function requestFilterUpdate(uint8 _registryId, address _dapp, address _filter) external onlyOwner(_registryId)
    {
  says: the registry owner can request a new filter for a dapp
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reg-confirm
  source: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  file: DappRegistry.sol
  lines:
  - 260
  - 265
  has: 'require(validAfter <= block.timestamp, "DR: too early to confirm auth"); authorisations[_registryId][_dapp]
    = bytes32(newAuth);'
  says: the requested filter is installed once its timelock has passed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reg-timelock
  call: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  fn: timelockPeriod()(uint64)
  is: 604800
  says: the timelock is 604,800 seconds, 7 days
  for:
  - evidence-2
  - what
- id: reg-owner
  call: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  fn: registryOwners(uint8)(address)
  args:
  - 0
  is: '0x6c1e7867bd0e78c8a7eac3b2bfe09c1e22205785'
  says: the owner of registry 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reg-owner-eoa
  nonce: '0x6c1e7867bd0e78c8a7eac3b2bfe09c1e22205785'
  is: 111
  says: the registry owner is an account that has sent 111 transactions
  for:
  - action
  - justification
- id: module-registry
  bytecode: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  has: 3d31d91003f9327623caec2e326b6bc681bc3167
  says: ArgentModule's code holds the registry's address as its authoriser
  for:
  - what
- id: argent
  source: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  file: DappRegistry.sol
  line: 58
  has: // set the owner of the Argent Registry (registryId = 0)
  says: registry 0 is the Argent Registry
  for:
  - action
  - project
  - what
- id: argent-reg
  source: '0x3d31d91003f9327623caec2e326b6bc681bc3167'
  file: DappRegistry.sol
  line: 1
  has: Argent Labs Ltd.
  says: the registry that uses this filter is Argent Labs' code
  for:
  - project
- id: tm-auth
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  line: 82
  has: (isWhitelisted(_wallet, spender) || authoriser.isAuthorised(_wallet, spender, _transactions[i].to, _transactions[i].data)),
  says: multiCall asks the registry unless the spender is a trusted contact of the wallet
  for:
  - evidence-3
- id: tm-whitelist
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  line: 161
  has: function addToWhitelist(address _wallet, address _target) external onlyWalletOwnerOrSelf(_wallet)
  says: the wallet owner can add a trusted contact
  for:
  - evidence-3
- id: tm-guardians
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  lines:
  - 113
  - 123
  has: return multiCallWithApproval(_wallet, _transactions);
  says: multiCallWithGuardians runs calls without asking the registry
  for:
  - evidence-3
- id: tm-guardian-sigs
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  lines:
  - 102
  - 109
  has: uint numberOfSignaturesRequired = majorityGuardians + 1;
  says: a guardian-approved call needs the owner and a majority of guardians
  for:
  - evidence-3
- id: tm-session
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  lines:
  - 95
  - 105
  has: return multiCallWithApproval(_wallet, _transactions);
  says: multiCallWithSession runs calls without asking the registry
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fda260a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Argent''s ParaswapV5Filter 0x8fda260a trusts one signing key built into
    its code (0x297a...7346, no code at the block), so Argent wallets'' Paraswap calls through the registry stop
    if that key''s account takes real code; the registry owner can point Paraswap to a new filter after a 7-day
    timelock, and users can still add Paraswap as a trusted contact or use a guardian-approved or session call:
    PQ-17, INFORMATIONAL. The filter is live; no filter or timelock change is pending. The refuter agreed with no
    objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValid compares ecrecover with immutable masterSigner (ParaswapV5Filter.sol:29,47); registry 0 maps Augustus V5 to it, none pending, signer has no code: path live"
  claims: "286de295d06e691de7e5bab3979ec529105fbd254c772f4b7fcf0ec8cf2e15ae"
related: []
---

## What happens

Argent's dapp registry lets wallets call Paraswap when this filter finds a signature from one key fixed in its code. If that key's account takes real code, every such call is refused; an EIP-7702 delegation still works. The path is live; the registry owner can switch filters after 7 days.

## Evidence

- [isValid](https://etherscan.io/address/0x8fda260a177b9b5cb405745957a3ab6736795de9#code) recovers the signature with ECDSA and compares it with masterSigner, an immutable set only at deployment.
- [The registry](https://etherscan.io/address/0x3d31d91003f9327623caec2e326b6bc681bc3167#code) maps Paraswap to this filter; its owner can request another filter and confirm it after 7 days.
- [ArgentModule](https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code) skips the registry for trusted contacts, guardian-approved calls and session calls.

## Reviewer notes

### Mechanism

ArgentModule.multiCall (TransactionManager.sol 68-86), a relayed call the wallet owner signs, requires each inner call's spender to be a trusted contact of the wallet or authorised by the authoriser, the DappRegistry 0x3d31...3167 whose address the module's code holds. DappRegistry.isAuthorised (lines 84-102) reads authorisations[0][spender]; for Paraswap's Augustus V5 0xdef1...ee57 it holds this filter, valid since 1652091132 (2022-05-09), with no pending update. ParaswapV5Filter.isValid (lines 11-30) splits the call data into swap data, a deadline block and a 65-byte signature, returns false past the deadline, and compares ecrecover of the prefixed hash of (wallet, deadline, swap data) with masterSigner (line 47), an immutable set in the constructor (line 8); the filter has no other function and no admin. The signer 0x297a...7346 has no code and nonce 1080 at the block. Under EIP-8151, if that account takes real code, ecrecover returns nothing for it, isValid returns false and multiCall reverts with 'TM: call not authorised'. The registry owner 0x6c1e...5785 (an EOA, nonce 111) can requestFilterUpdate and, after the 604,800-second timelock, anyone can confirmFilterUpdate (lines 247-268), or the owner can removeDapp. Who holds the signing key is not established.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature (lines 37-48) only calls ecrecover.
- Ruled out: a setter for masterSigner: the filter has only isValid and a constructor (lines 1-49), and the scaffold reads it as not upgradeable.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; no replay in the study's record fails for this code.
- Ruled out: a closed path: the registry entry for Paraswap is set and in force at the block, nothing is pending, and the key's account has no code.
- Ruled out: the other copy of this code (the family counts 2 addresses) is not this card; its state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
