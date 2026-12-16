---
id: visa-101eaab7-rotate-signer-before-migrating
format: 2
title: Staking and claims stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  name: VISA
  code: verified
  code_url: https://etherscan.io/address/0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner, using a key without code, before the current signer's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  line: 1314
  has: signedAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered from the prefixed digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: stakecmp
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  lines:
  - 1045
  - 1058
  has: Invalid signer address
  says: stake requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - what
- id: rewardcmp
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  lines:
  - 1122
  - 1133
  has: 'claimReward: Invalid signer address'
  says: claimReward requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - what
- id: claimcmp
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  lines:
  - 1192
  - 1203
  has: 'claim: Invalid signer address'
  says: claim requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  lines:
  - 953
  - 957
  has: function updateSigner(address newSigner) external onlyOwner {
  says: the owner replaces the stored signer with updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nocode
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  line: 955
  has: require(!address(newSigner).isContract()
  says: updateSigner refuses a new signer whose account has any code
  for:
  - action
- id: signer
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: signer()(address)
  is: '0xd5b948af5d044d143cc81bc9ddddc8d3048fa67d'
  says: the stored signer key at the block
  for:
  - notes
- id: signercode
  code: '0xd5b948af5d044d143cc81bc9ddddc8d3048fa67d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xd5b948af5d044d143cc81bc9ddddc8d3048fa67d'
  is: 0
  says: the signer's account has sent no transaction, so it is presumed live
  for:
  - notes
- id: msigtxs
  call: '0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444'
  fn: transactionCount()(uint256)
  is: 8
  says: the owner multisig has recorded 8 transactions
  for:
  - notes
- id: owner
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: owner()(address)
  is: '0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444'
  says: the owner that can call updateSigner
  for:
  - evidence-2
  - what
- id: required
  call: '0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444'
  fn: required()(uint256)
  is: 2
  says: the owner is a multisig wallet that needs 2 confirmations
  for:
  - evidence-2
  - what
- id: ownercall
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  data: '0xa7ecd37e00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444'
  is: 0x
  says: updateSigner called from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: attempt
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: stake(uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - 1
  - 0
  - 0
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signer address
  says: a stake signed by another key reverts with Invalid signer address
  for:
  - evidence-1
  - what
- id: paused
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: vac
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: vac()(address)
  is: '0x4dae69d9f8ae321058b19e21a2445cbcd93b2f2f'
  says: the token staked here
  for:
  - what
- id: vacsym
  call: '0x4dae69d9f8ae321058b19e21a2445cbcd93b2f2f'
  fn: symbol()(string)
  is: VAC
  says: the staked token's symbol is VAC
  for:
  - what
- id: vacbal
  call: '0x4dae69d9f8ae321058b19e21a2445cbcd93b2f2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  is: 77562203600000000010000
  says: the contract holds 77,562.2036 VAC at the block
  for:
  - notes
- id: stakes
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: totalVISAs()(uint256)
  is: 55
  says: 55 stakes have been made here
  for:
  - notes
- id: usdt
  call: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  fn: usdt()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: rewards are paid in USDT
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  is: 0
  says: the contract holds no USDT at the block
  for:
  - what
- id: usdt-req
  source: '0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f'
  file: VISA.sol
  line: 1144
  has: usdt.balanceOf(address(this)) >= amount,
  says: claimReward requires the contract to hold the USDT it pays
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-101eaab7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VISA staking: stake, claimReward and claim each need an ECDSA signature of one stored signer (no
    code, no ERC-1271); the owner, a 2-of-3 multisig, can replace it with updateSigner (simulated call succeeds).
    Migration notice, PQ-17, INFORMATIONAL (re-rated from the study''s LOW by the author); holds only unpriced VAC,
    so whose stays empty. Refuter agreed. Corrections by the reader after verify_card rejections: dropped two unbacked
    sentences about failing calls, and added checks that claimReward pays in USDT and the contract holds none, so
    that path is dormant while stake and claim are live.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake, claimReward, claim require ecrecover == signer (VISA.sol 1045-1203, 1314); owner multisig's updateSigner eth_call succeeds; not paused; USDT balance 0 makes claimReward dormant"
  claims: "10325b653a951f90bb404985e3f79c57fd620bae8c000245abc863f8ef79937e"
related: []
---

## What happens

Staking VAC, claiming rewards and claiming a stake back each need an ECDSA signature from one stored signer key. Stake and claim are live; claimReward is dormant until USDT is sent in. If the key's account takes real code, all three revert until the owner, a multisig, sets a new signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x101eaab78395a0a87be2e2eb3ad68f8a113fef5f#code) recovers the signer with ecrecover; stake, claimReward and claim revert unless it is the stored signer.
- The [owner](https://etherscan.io/address/0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444), a multisig wallet needing 2 confirmations, can replace the key with updateSigner.

## Reviewer notes

### Mechanism

stake (lines 1030-1104), claimReward (1106-1168) and claim (1170-1219) each build a hash over the caller, the amounts, the caller's nonce and a deadline, and _validateSignature (1305-1315) marks the prefixed digest as used and returns ecrecover's result, which must equal the stored signer. None of the three has a pause modifier. At block 26,438,999 the signer is 0xd5b9...a67d, an account with no code and nonce 0 (presumed live); the contract is not paused, holds 77,562.2036 VAC, and records 55 stakes (totalVISAs). updateSigner (953-957, onlyOwner) replaces the signer. The owner 0x1bda...d444 is a multisig wallet (required() 2) that has recorded 8 transactions (transactionCount); an eth_call of updateSigner from it succeeds. The owner can also move any token out with withdraw (994-999) without a signature. claimReward pays in USDT and requires the contract to hold it (line 1144); it holds none at the block, so that path is dormant until USDT is sent in.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validateSignature (1305-1315) uses ecrecover only.
- Ruled out: an unset key: signer() is a nonzero account without code at the block.
- Ruled out: a dead setter: the owner is a live multisig and an eth_call of updateSigner from it succeeds.
- Ruled out: something breaking with nobody migrating: ecrecover is called through Solidity with all gas forwarded, no fixed gas amount; no replays or traces exist in the dossier.
- Ruled out: use by proxies or copies: the study's tables list no proxy, delegate or copy running this code; the address itself holds the stakes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
