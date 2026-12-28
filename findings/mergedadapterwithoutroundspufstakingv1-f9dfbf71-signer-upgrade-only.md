---
id: mergedadapterwithoutroundspufstakingv1-f9dfbf71-signer-upgrade-only
format: 2
title: Price adapter stops updating if its fixed signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; the proxy's admin can upgrade to a new signer
  list.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9dfbf71f2d9c8a4e565e1346aeb2c3e1dc765de'
  name: MergedAdapterWithoutRoundsPufStakingV1
  code: verified
  code_url: https://etherscan.io/address/0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa#code
  proxy_of: '0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7941
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code with a new signer list before any listed signer moves its account to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: push
  source: '0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa'
  file: contracts/ethereumPufStaking/MergedAdapterWithoutRoundsPufStakingV1.sol
  line: 75
  has: validatorTickerPricer.setDailyRewardsAndPostMintPrice(ele,cle);
  says: the accepted values are written into the validator ticket pricer
  for:
  - what
- id: recover
  source: '0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 235
  - 239
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: each data package's signer is recovered with ECDSA and looked up in the authorised list
  for:
  - justification
  - what
- id: signers
  source: '0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/PriceFeedsAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 15
  - 21
  has: revert SignerNotAuthorised(signerAddress);
  says: five constant signer addresses are accepted, any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xf9dfbf71f2d9c8a4e565e1346aeb2c3e1dc765de'
  fn: getUniqueSignersThreshold()(uint8)
  is: '2'
  says: two distinct signers are required
  for:
  - evidence-1
  - what
- id: enforce
  source: '0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 314
  - 316
  has: revert InsufficientNumberOfUniqueSigners(
  says: a feed with fewer distinct signers than the threshold reverts
  for:
  - evidence-1
  - what
- id: adminslot
  storage: '0xf9dfbf71f2d9c8a4e565e1346aeb2c3e1dc765de'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the proxy's EIP-1967 admin is the ProxyAdmin contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  selector: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: upgrade(address,address)
  says: the admin contract has the upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paowner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906F3a09BCc1b7cd3b0C8626724299618dF4472'
  says: the admin contract's owner is a Safe
  for:
  - action
  - evidence-2
  - justification
- id: safethr
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs 2 signatures
  for:
  - evidence-2
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: listed signer 0 has no code
  for:
  - notes
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: listed signer 1 has no code
  for:
  - notes
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: listed signer 2 has no code
  for:
  - notes
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: listed signer 3 has no code
  for:
  - notes
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: listed signer 4 has no code
  for:
  - notes
- id: open-submit
  source: '0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa'
  file: 'contracts/ethereumPufStaking/MergedAdapterWithoutRoundsPufStakingV1.sol'
  lines:
  - 52
  - 55
  has: 'We allow anyone to publish the new price if 40 seconds have passed since the latest update'
  says: 'requireAuthorisedUpdater lets any sender update 40 seconds after the last update'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9dfbf71, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Puffer staking adapter (RedStone-style) behind a proxy: each value update needs 2 of 5 signers written
    into the implementation. Moved from fixed-signer to signer-upgrade-only (PQ-17), INFORMATIONAL from LOW: the
    signer list changes only by upgrade, through ProxyAdmin 0x8223..f573 owned by a 2-of-3 Safe. A tight sender-gas
    replay found by the author is a row of its own (sender-gas-limits|0xf9dfbf71, added). Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updates need 2 of 5 signers fixed in the implementation; ProxyAdmin owned by a 2-of-3 Safe can upgrade"
  claims: "7eda8ff76b65a5b1e62810b389edd4d928c63ef4811ecc901d24dd0173f0e1d8"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are constants (PrimaryProd.sol:15-21), 2 must sign; anyone updates after 40 s (MergedAdapter...sol:52-55); only the ProxyAdmin, owned by a 2-of-n Safe, upgrades"
  claims: "19632835c75d901f1ae9140d0e969a783308765e1f1c85f54b765c2a486d5d49"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-5 constant signers, all codeless; only the Safe-owned ProxyAdmin upgrades (checked); sole reader is a keeper writing daily numbers for a ticket pricer, no users' money; INFORMATIONAL holds"
  claims: "60043638fbc89899b5c3ae7fb1329545fe71ed9c9be8f6ce9b651a951d475f84"
related: []
---

## What happens

This proxy writes two daily rewards values into a validator ticket pricer; anyone may update 40 s after the last. Each needs 2 of 5 signers fixed in its code. A signer with real code cannot vouch there: its code does not run in that transaction. Only an upgrade replaces them; below 2, updates stop.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa#code) accepts five signer addresses fixed in the code; two must sign each value.
- [The proxy's admin contract](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573#code) can upgrade it, and a Safe with threshold 2 owns that admin.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, line 93) reads the signed data packages appended to calldata. For each package RedstoneConsumerBase (lines 235-239) recovers the signer with ecrecover (SignatureLib line 25) and passes it to getAuthorisedSignerIndex, which in PriceFeedsAdapterWithoutRoundsPrimaryProd (lines 15-21) matches five constant addresses and reverts for any other. Lines 314-316 revert when fewer than getUniqueSignersThreshold (2, line 9) distinct signers sign a feed. The implementation has no setter for the signers; the list changes only when the proxy's admin (ProxyAdmin 0x8223..., upgrade selector 0x99a88ec4), owned by a Safe with threshold 2, points the proxy at new code. The accepted values go to setDailyRewardsAndPostMintPrice on 0x9830ad1b... (line 75). Amended text: updateDataFeedsValues takes any sender 40 s after the last update (open-submit); a signer's code never runs there to vouch, and only an upgrade by the ProxyAdmin (signers, adminslot, upgrade) replaces the five signers.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): a keeper, 0xcd6bfda4; it writes daily numbers for a ticket pricer and holds no users' money. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: the recovery path (RedstoneConsumerBase lines 235-239, SignatureLib line 25) has none.
- Ruled out: signers already with code: all five listed signers have empty code at the block.
- Ruled out: a direct call that sets the values without signatures: the implementation has no owner function; requireAuthorisedUpdater only restricts who sends an update within 40 seconds of the last, and the signatures are still required.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
