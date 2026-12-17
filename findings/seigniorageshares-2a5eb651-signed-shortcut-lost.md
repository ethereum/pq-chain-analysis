---
id: seigniorageshares-2a5eb651-signed-shortcut-lost
format: 2
title: SeigniorageShares accounts that take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops, for a holder whose account takes real code; the direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  name: SeigniorageShares
  code: verified
  code_url: https://etherscan.io/address/0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call delegate directly before moving their account to real code; delegateBySig then stops.
evidence_level: source
checks:
- id: code
  code: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  is: contract
  bytes: 10784
  says: the address holds 10,784 bytes of contract code at the block
  for:
  - notes
- id: not-proxy
  storage: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the address is not a proxy: its EIP-1967 implementation slot is zero'
  for:
  - notes
- id: bysig-sel
  selector: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the delegateBySig function
  for:
  - evidence-1
  - what
- id: delegate-sel
  selector: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: delegate(address)
  says: the code has the direct delegate function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-permit
  selector: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no EIP-2612 permit function
  for:
  - notes
- id: no-1271
  bytecode: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: bysig-def
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  line: 795
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  line: 831
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  line: 835
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  lines:
  - 782
  - 784
  has: function delegate(address delegatee) external { return _delegate(msg.sender, delegatee); }
  says: delegate delegates the caller's own votes directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-fn
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  lines:
  - 576
  - 578
  has: function initialize(address owner_) public initializer
  says: initialize is public and guarded only by the initializer modifier
  for:
  - what
- id: init-mint
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  lines:
  - 580
  - 586
  has: _shareBalances[owner_].balance = _totalSupply;
  says: initialize sets the initial supply and credits it to the owner argument
  for:
  - what
- id: init-guard
  source: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  file: SeigniorageShares.sol
  line: 126
  has: require(initializing || isConstructor() || !initialized, "Contract instance has already been initialized");
  says: the initializer modifier allows only the first call
  for:
  - notes
- id: init-slot
  storage: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  slot: '0x0'
  is: 0
  says: 'the Initializable flag in slot 0 is zero: initialize never ran here'
  for:
  - evidence-3
  - what
- id: init-open
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: initialize(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  is: ''
  says: initialize succeeds from an ordinary caller at the block
  for:
  - evidence-3
  - what
- id: name-empty
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: name()(string)
  is: ''
  says: the token name is empty at this address
  for:
  - evidence-3
  - what
- id: symbol-empty
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: symbol()(string)
  is: ''
  says: the token symbol is empty at this address
  for:
  - evidence-3
  - what
- id: supply-zero
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply is zero at this address
  for:
  - evidence-3
  - what
- id: owner-zero
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the owner is the zero address: initialize never ran'
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  is: 0
  says: this address holds no ETH at the block
  for:
  - notes
- id: delegate-direct
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: delegate(address)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000aa'
  is: ''
  says: a direct delegate call succeeds from an ordinary caller at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-ok
  call: '0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 0
  - 2000000000
  - 27
  - '0xc5d2bd8e07a25f75381a4ab039e310c289d4386b1aca1a2907fc2a1bc3a136c6'
  - '0x22f4b45ae4c39cb2fa0339a00dca10de917ad5f1f9429dd1ea55827633d415e7'
  from: '0x00000000000000000000000000000000000000cc'
  is: ''
  says: delegateBySig with a valid ECDSA signature succeeds at the block
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2a5eb651, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SeigniorageShares at 0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0: uninitialized at the block (Initializable
    slot 0 zero, owner zero, name/symbol empty, totalSupply 0, no ETH); initialize(address) is public and only guarded
    by the initializer modifier, so it succeeds from any caller. delegateBySig recovers the signer with ecrecover
    (line 831) and delegates that signer''s votes (line 835); delegate(address) delegates msg.sender directly (lines
    782-784). No ERC-1271 selector or permit exists, and ecrecover forwards all gas. A holder whose account takes
    real code loses delegateBySig, while an EIP-7702 delegation keeps working and direct delegate still works. LOW
    -> INFORMATIONAL PQ-19, liveness. The contract is not a proxy. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ecrecover and delegates the signer's votes, direct delegate uses msg.sender, no ERC-1271 selector exists, initialize is open, and state is uninitialized with zero supply."
  claims: "6a971d42196f8d6d22fe65859950f2aa7e2550065b8324a9c537ad9e569ed8c5"
related: []
---

## What happens

Uninitialized SeigniorageShares: empty name and symbol, zero supply, and anyone can call initialize() to set it up. Holders delegate votes by ECDSA-signed delegateBySig or a direct delegate call; an account that takes real code loses only the signed path, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0#code) recovers the signer with ECDSA and delegates the signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0#code) delegates the caller's own votes directly with no signature.
- [token](https://etherscan.io/address/0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0#readContract) is uninitialized with zero supply; initialize() succeeds from any sender at the block.

## Reviewer notes

### Mechanism

delegateBySig (SeigniorageShares.sol lines 795-835) builds an EIP-712 digest from the domain (name(), chain id 1, this address) and the Delegation struct, recovers the signer with ecrecover at line 831, requires a nonzero signer, its nonce and an unexpired expiry, and calls _delegate(signatory, delegatee) at line 835. delegate (lines 782-784) calls _delegate(msg.sender, delegatee) directly; _delegate (lines 897-907) records _delegates[delegator] and moves the delegator's balance checkpoints. The code never calls the signer's account: neither ERC-1271 selector is in the runtime code. At block 26,438,999 the token is uninitialized: Initializable's flag in slot 0 is zero, name and symbol are empty, owner() is zero and totalSupply() is 0, while initialize(address) (lines 576-589) succeeds from an ordinary caller and sets the caller as owner with the initial share supply; a valid delegateBySig and a direct delegate call both succeed at the block. The address is not a proxy (EIP-1967 implementation slot zero), holds no ETH, and the study's table records no proxy, clone or other copy running its code. Under EIP-8151 ecrecover returns nothing for an account with real code, so delegateBySig reverts for that signer; an EIP-7702 delegation still recovers, and the direct delegate call stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither isValidSignature selector is in the bytecode, and delegateBySig never calls the signer's account
- Ruled out: another signed function left off: ecrecover appears only in delegateBySig at line 831 of the source, and the code has no permit selector
- Ruled out: a fixed-gas recovery: delegateBySig calls the ecrecover builtin directly with all gas, and no gas operand is fixed
- Ruled out: a closed or dormant path: initialize(address) succeeds from any caller at the block, so anyone can set the token up and become a holder
- Ruled out: use through a proxy or copy: the EIP-1967 implementation slot is zero and the study's table records no proxy, clone or other copy running this code
- Ruled out: value at this address: it holds no ETH and no priced tokens at the block

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
