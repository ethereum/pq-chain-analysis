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
action: Upgrade the proxy to code with a new signer list before any listed signer moves its account to real code.
evidence_level: source
checks:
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
related: []
---

## What happens

This proxy writes two daily rewards values into a validator ticket pricer. Each value needs signatures from 2 of 5 signer addresses written in its code. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Below 2, updates stop until the proxy is upgraded.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x26dc62470d4fa7f9cbcd597f9862345a2b3515aa#code) accepts five signer addresses fixed in the code; two must sign each value.
- [The proxy's admin contract](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573#code) can upgrade it, and a 2-of-3 Safe owns that admin.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, line 93) reads the signed data packages appended to calldata. For each package RedstoneConsumerBase (lines 235-239) recovers the signer with ecrecover (SignatureLib line 25) and passes it to getAuthorisedSignerIndex, which in PriceFeedsAdapterWithoutRoundsPrimaryProd (lines 15-21) matches five constant addresses and reverts for any other. Lines 314-316 revert when fewer than getUniqueSignersThreshold (2, line 9) distinct signers sign a feed. The implementation has no setter for the signers; the list changes only when the proxy's admin (ProxyAdmin 0x8223..., upgrade selector 0x99a88ec4), owned by a 2-of-3 Safe, points the proxy at new code. The accepted values go to setDailyRewardsAndPostMintPrice on 0x9830ad1b... (line 75).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: the recovery path (RedstoneConsumerBase lines 235-239, SignatureLib line 25) has none.
- Ruled out: signers already with code: all five listed signers have empty code at the block.
- Ruled out: a direct call that sets the values without signatures: the implementation has no owner function; requireAuthorisedUpdater only restricts who sends the update, the signatures are still required.
- Ruled out: the replay of 0x18d57868cb17e39c5d3c378db65cfbb9f7843fe5cf51f1d88574acbe5e9ecb27 reverts under EIP-8151 alone, with no signer code (sender gas limit 136,971, 133,629 used today); it is marked tight, a separate sender gas limit issue for this contract, not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
