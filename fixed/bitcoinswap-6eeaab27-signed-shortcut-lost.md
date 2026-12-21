---
id: bitcoinswap-6eeaab27-signed-shortcut-lost
format: 2
title: BTCSWAP delegators lose signed delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A delegator loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  name: BitcoinSwap
  code: verified
  code_url: https://etherscan.io/address/0x6eeaab2701772c1b363ff40fbe5436732482c4b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe75a42735826f34f6b4cc7ee1629013f75146fc7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell delegators that signed delegation stops once their account takes real code; a direct delegate call
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  file: BitcoinSwap.sol
  line: 909
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse-zero
  source: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  file: BitcoinSwap.sol
  line: 910
  has: 'require(signatory != address(0), "BTCSWAP::delegateBySig: invalid signature");'
  says: a zero recovery is refused, which is what a real-code account returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  file: BitcoinSwap.sol
  lines:
  - 860
  - 862
  has: return _delegate(msg.sender, delegatee);
  says: delegate hands the caller's votes to the delegatee with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  file: BitcoinSwap.sol
  lines:
  - 911
  - 912
  has: nonce == nonces[signatory]++
  says: the signed delegation is guarded by a per-signer nonce and an expiry
  for:
  - notes
- id: mint
  source: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  file: BitcoinSwap.sol
  lines:
  - 803
  - 806
  has: function mint(address _to, uint256 _amount) public onlyOwner
  says: minting is restricted to the owner
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  fn: symbol()(string)
  is: BTCSWAP
  says: the token's symbol is BTCSWAP
  for:
  - what
- id: supply
  call: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is 0 at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  fn: owner()(address)
  is: '0xe75a42735826f34f6b4cc7ee1629013f75146fc7'
  says: the owner at the block is 0xe75a42735826f34f6b4cc7ee1629013f75146fc7
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xe75a42735826f34f6b4cc7ee1629013f75146fc7'
  is: empty
  says: the owner address has no deployed code, so it is a plain account
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xe75a42735826f34f6b4cc7ee1629013f75146fc7'
  min: 1
  says: the owner account has sent transactions
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  fn: delegate(address)
  says: the code has the direct delegate function
  for:
  - action
  - what
- id: bysig-fn
  selector: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegation function
  for:
  - what
- id: gas
  bytecode: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call site forwards all remaining gas, not a fixed amount
  for:
  - notes
- id: no-proxy
  storage: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x6eeaab2701772c1b363ff40fbe5436732482c4b8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6eeaab27, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BitcoinSwap (BTCSWAP) at 0x6eeaab27 is a directly deployed token (not a proxy, no upgrade selector):
    delegateBySig recovers the delegator with ecrecover and rejects a zero recovery, with no ERC-1271 selector,
    beside direct delegate that reaches the same internal path with msg.sender. A holder whose account takes real
    code loses signed delegation only; direct delegate stays and an EIP-7702 delegation keeps it. At the block totalSupply
    is 0; the owner is a live account (nonce 35) that can mint. Migration notice PQ-19 INFORMATIONAL, liveness;
    refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and refuses zero recovery, no ERC-1271, beside direct delegate; supply 0 at the block and the owner can mint."
  claims: "7e1265ff855d53cab05aba7f85d6b16b5b2cab3b7d2da6c18051bf89c3d33c3a"
related: []
---

## What happens

An account delegates BTCSWAP votes through a signed delegation or a direct call. A delegator whose account takes real code loses the signed path; an EIP-7702 delegation keeps working, and a direct delegate call still works. At the block the token has no supply; the owner can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6eeaab2701772c1b363ff40fbe5436732482c4b8#code) recovers the delegator with ecrecover and refuses a zero recovery; delegate needs no signature.
- The [deployed code](https://etherscan.io/address/0x6eeaab2701772c1b363ff40fbe5436732482c4b8#code) holds neither ERC-1271 isValidSignature selector.
- At the block [totalSupply](https://etherscan.io/address/0x6eeaab2701772c1b363ff40fbe5436732482c4b8#readContract) reads 0, and the owner can mint.

## Reviewer notes

### Mechanism

delegateBySig (BitcoinSwap.sol 873-914) builds the EIP-712 digest of (delegatee, nonce, expiry) with the contract's domain separator, recovers the signatory with ecrecover (909), requires the recovered address non-zero (910), the per-signer nonce (911) and the expiry (912), then calls _delegate(signatory, delegatee) (913). delegate (860-862) does the same act from msg.sender without a signature. _delegate (975-985) records the delegate and moves the delegator's balance through _moveDelegates; with zero supply it moves no votes but still records the delegate. ecrecover is called from Solidity 0.6.12 with all remaining gas, and the runtime code's only staticcall is that precompile call; neither ERC-1271 selector is present and the source has no other recovery. mint (803-806) is onlyOwner; owner() is 0xe75a42735826f34f6b4cc7ee1629013f75146fc7, a plain account with nonce 35, and totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size branch for delegators with real code: neither isValidSignature selector is in the runtime code, and delegateBySig is the source's only recovery.
- Ruled out: Not-affected because unused: totalSupply is 0 at the block, but the owner can mint and delegateBySig needs no supply, so the signed path is live; the card states the zero supply.
- Ruled out: A gas amount fixed in the code: ecrecover is called from Solidity with all remaining gas and the bytecode's only staticcall forwards GAS; the dossier lists no replay, so nothing fails with nobody migrating.
- Ruled out: A signature another party already holds and the contract checks later: the delegation is executed in the same call that recovers it, so this stays a notice.
- Ruled out: A stored signer or operator key: none; the recovered address is the delegator itself and no function stores or replaces a signer.
- Ruled out: A proxy or another copy: the scaffold found no proxy or upgrade function and the dossier lists no copies; this address runs its own code alone.
- Ruled out: A second signed function: delegateBySig is the only recovery in the source; the direct call delegate is the signature-free twin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
