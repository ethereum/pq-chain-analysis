---
id: zombiedelegator-d55bd2c1-signed-shortcut-lost
format: 2
title: ZOMBIE holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  name: ZOMBIEDelegator
  code: verified
  code_url: https://etherscan.io/address/0x6660aae60f329071a89c1e6acb61f16e99c2a321#code
  proxy_of: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf5bc663bca33af81e2fb8f72d24cad0d14665871'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: impl
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: implementation()(address)
  is: '0x6660Aae60f329071a89C1e6AcB61f16e99c2A321'
  says: the delegator's stored implementation is the verified token code this card cites
  for:
  - evidence-3
  - proxy_of
  - what
- id: forward
  source: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  file: ZOMBIEDelegator.sol
  lines:
  - 756
  - 758
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: the delegator's own code delegatecalls the implementation it stores, so the token's state lives in the delegator
  for:
  - evidence-3
  - what
- id: sigfwd
  source: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  file: ZOMBIEDelegator.sol
  lines:
  - 669
  - 681
  has: delegateAndReturn();
  says: the signed delegation enters the delegator and is forwarded to the implementation
  for:
  - evidence-3
- id: setimpl
  source: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  file: ZOMBIEDelegator.sol
  lines:
  - 422
  - 423
  has: 'require(msg.sender == gov, "YAMDelegator::_setImplementation: Caller must be gov");'
  says: the governor can replace the implementation the delegator runs
  for:
  - upgradeable
- id: name
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: name()(string)
  is: ZOMBIE.FINANCE
  says: the token's name is ZOMBIE.FINANCE
  for:
  - what
- id: symbol
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: symbol()(string)
  is: ZOMBIE
  says: the token's symbol is ZOMBIE
  for:
  - notes
- id: decimals
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: decimals()(uint8)
  is: 18
  says: 18 decimals, so the supply is 154,234.9 ZOMBIE
  for:
  - notes
- id: supply
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: totalSupply()(uint256)
  is: '154234907767829593490180'
  says: 'the token has a 154234907767829593490180 base-unit supply at this address: it is in use here'
  for:
  - what
- id: gov
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: gov()(address)
  is: '0xF5bC663Bca33af81E2fb8f72D24Cad0D14665871'
  says: the delegator's governor at the block
  for:
  - admin
  - upgradeable
- id: gov-code
  code: '0xf5bc663bca33af81e2fb8f72d24cad0d14665871'
  is: empty
  says: the governor is an externally owned account, not a contract
  for:
  - notes
- id: sigfn
  selector: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed delegation
  for:
  - what
- id: directfn
  selector: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  fn: delegate(address)
  says: the deployed code has the direct delegation
  for:
  - evidence-2
  - what
- id: sigpath
  source: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  file: ZOMBIEDelegate.sol
  lines:
  - 411
  - 415
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed delegation recovers the signer with plain ecrecover and delegates that address's own weight;
    no check of the signer's code
  for:
  - evidence-1
  - justification
  - what
- id: sigzero
  source: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  file: ZOMBIEDelegate.sol
  lines:
  - 412
  - 414
  has: require(signatory != address(0)
  says: the only requirements are a non-zero recovery, the signer's stored nonce count and an unexpired expiry
  for:
  - what
- id: direct
  source: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  file: ZOMBIEDelegate.sol
  lines:
  - 362
  - 364
  has: return _delegate(msg.sender, delegatee);
  says: a direct call delegates the caller's own weight without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: movedelegates
  source: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  file: ZOMBIEDelegate.sol
  lines:
  - 477
  - 487
  has: _delegates[delegator] = delegatee;
  says: the delegation records the delegate and moves the delegator's balance as its voting weight
  for:
  - notes
- id: no1271
  bytecode: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy bytes-magic isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271third
  bytecode: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  has: 0b135d3f
  absent: true
  says: the code holds no third known isValidSignature selector
  for:
  - evidence-1
- id: sig-works
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6bf087461c5f87d1ff4687e76f75c8ba3d6d49b1'
  - 0
  - 9999999999
  - 28
  - '0xc1f0eafea634a707cb78b1ed0ecc7849d8fe8167d22dad5a2473e1db5051591b'
  - '0x3df7cd69515228f2abd4cc6132a54c3ae35fa6665903dcb29b0b79023cd4ae67'
  is: null
  says: 'a fresh valid signature succeeds at the block: the signed path is live'
  for:
  - what
- id: sig-invalid
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6bf087461c5f87d1ff4687e76f75c8ba3d6d49b1'
  - 0
  - 9999999999
  - 0
  - '0xc1f0eafea634a707cb78b1ed0ecc7849d8fe8167d22dad5a2473e1db5051591b'
  - '0x3df7cd69515228f2abd4cc6132a54c3ae35fa6665903dcb29b0b79023cd4ae67'
  reverts_with: 'YAM::delegateBySig: invalid signature'
  says: a malformed signature recovers the zero address and reverts; this is the revert a signer whose account holds
    real code would hit
  for:
  - what
- id: impl-own-supply
  call: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation copy holds no supply of its own; only the delegator is in use
  for:
  - what
- id: impl-own-gov
  call: '0x6660aae60f329071a89c1e6acb61f16e99c2a321'
  fn: gov()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation copy has no governor of its own
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  is: 0
  says: the delegator holds no ETH at the block
  for:
  - notes
- id: own-token
  call: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  is: 0
  says: the delegator holds none of its own token
  for:
  - notes
- id: noeth
  source: '0xd55bd2c12b30075b325bc35aef0b46363b3818f8'
  file: ZOMBIEDelegator.sol
  lines:
  - 774
  - 774
  has: require(msg.value == 0
  says: the fallback refuses ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d55bd2c1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZOMBIE.FINANCE: the YAM-style ZOMBIEDelegator holds the token''s state (154,234.9 ZOMBIE at 18 decimals)
    and forwards every call it does not handle to the implementation address it stores (0x6660aae6, removed earlier
    as an unused implementation; the delegator''s own storage names it, backed by implementation() and source lines).
    Its delegateBySig (ZOMBIEDelegator.sol 669-681) delegatecalls the implementation''s delegateBySig, which recovers
    the delegator with plain ecrecover (ZOMBIEDelegate.sol 411-415) and moves the recovered address''s own weight;
    the direct delegate (683-688) is ungated and no ERC-1271 selector is in the code. A live delegateBySig with
    a fresh valid signature succeeds at the block and a malformed one reverts ''YAM::delegateBySig: invalid signature''.
    A holder whose account takes real code loses only the signed delegation. The gov 0xf5bc663b (a live EOA) can
    replace the implementation: upgradeable yes. A migration notice: PQ-19, INFORMATIONAL, liveness. Fix: tell holders
    that signed delegation stops once their account takes real code and a direct delegate call keeps working. Refuter
    agreed on every part (both delegation paths re-verified live); no corrections.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the delegator stores the implementation address in its own storage and delegatecalls it, delegateBySig recovers the delegator with plain ecrecover and moves the recovered address's own weight (no comparison with msg.sender), the direct delegate is ungated, and a live signed call succeeds at the block while a malformed one reverts the message a code-account signer would hit."
  claims: "82b0564fdc43d06ac4cc4de6f884d3cceb5d22d55cd64587e0ba5597bd4106e1"
related: []
---

## What happens

The ZOMBIE token runs behind this delegator, which holds the token's state and delegates calls to the implementation it stores. A holder sets its delegate by signing delegateBySig or by a direct call; an account that takes real code loses the signed way, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6660aae60f329071a89c1e6acb61f16e99c2a321#code) recovers the signer with ecrecover and delegates the recovered address's own weight; nothing asks the signer's account.
- [delegate](https://etherscan.io/address/0x6660aae60f329071a89c1e6acb61f16e99c2a321#code) sets the caller's own delegate without a signature.
- [ZOMBIEDelegator](https://etherscan.io/address/0xd55bd2c12b30075b325bc35aef0b46363b3818f8#code) holds the token's state and forwards its calls to the implementation address it stores.

## Reviewer notes

### Mechanism

Every call the delegator does not handle itself is forwarded: its delegateBySig (ZOMBIEDelegator.sol, lines 669-681) and delegate (683-688) run delegateAndReturn (lines 756-757), a delegatecall on the implementation address read from the delegator's own storage, so the token's state (name ZOMBIE.FINANCE, 154,234.9 ZOMBIE at 18 decimals, its governor and nonces) lives in the delegator, and the implementation copy holds none (its own supply and governor are zero). The governor, an externally owned account, sets that address with _setImplementation (lines 422-423). The implementation's delegateBySig (ZOMBIEDelegate.sol, lines 375-416) builds the EIP-712 digest over the domain (token name, chain id, the delegator's address) and the delegation struct, recovers the signatory with ecrecover (line 411), requires it non-zero (412), that the nonce equals the signer's stored count (413) and that expiry has not passed (414), then delegates the signatory's weight: _delegate (lines 477-487) records the delegate and moves the delegator's balance as voting weight. delegate (lines 362-364) does the same for the caller with no signature. Under EIP-8151 the recovery returns nothing for an account that holds real code (an EIP-7702 delegation still recovers), the signatory is zero and the require at line 412 reverts 'YAM::delegateBySig: invalid signature'; a direct delegate keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: none of the three known isValidSignature selectors is in the deployed code, and the signed function has no branch that asks the signer's account.
- Ruled out: another signed function: ecrecover appears once in the implementation's source (line 411); there is no permit, and the delegator forwards without reading any signature.
- Ruled out: a fixed recovery gas amount: the recovery is a plain ecrecover call with the call's own gas (line 411); no gas constant stands beside it.
- Ruled out: an unused implementation: the implementation copy's own supply and governor are zero, so only this delegator holds the token's state and is in use.
- Ruled out: a closed or broken signed path: a delegateBySig call with a fresh valid signature succeeds at the block, and a malformed one reverts 'YAM::delegateBySig: invalid signature', the revert a signer whose account holds real code would hit.
- Ruled out: a signature another party holds and the contract checks later: the signature is recovered and acted on in the same call (lines 411-415), so nothing is re-checked on chain.
- Ruled out: holdings: the delegator holds no ETH (its fallback refuses value, line 774) and none of its own token; nothing else was read into it.
- Ruled out: a replay or trace lead: the dossier lists none for this row (its scan and use sections are empty).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
