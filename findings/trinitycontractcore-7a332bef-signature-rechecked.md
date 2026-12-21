---
id: trinitycontractcore-7a332bef-signature-rechecked
format: 2
title: State channel partner loses its dispute if the closer moves to real code
status: confirmed
severity: CRITICAL
justification: A closer moving to real code blocks the other partner's newer-state dispute and the old split stands;
  no upgrade path.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  name: TrinityContractCore
  code: verified
  code_url: https://etherscan.io/address/0x7a332bef593d6bd6b9d314959295239c46d5c127#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf49eb7004653f91a8124790fee8faf94b99053a6'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Deploy a replacement that checks partners with real code through ERC-1271; this contract cannot be upgraded.
evidence_level: source
checks:
- id: ecrecover
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  line: 179
  has: addr=ecrecover(datahash,v,r,s);
  says: the signature check recovers the signer with ecrecover and tries no other signature scheme
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  lines:
  - 127
  - 132
  has: if ((recoverA == addressA && recoverB == addressB) || (recoverA == addressB && recoverB == addressA)){
  says: both recovered addresses must equal the two partners named in the call, in either order
  for:
  - action
  - evidence-1
  - what
- id: close
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  line: 408
  has: require(verifyTransaction(channelId, nonce, founder, founderBalance, partner, partnerBalance, closerSignature,
    partnerSignature) == true, "verify signature");
  says: closeChannel re-checks both partners' signatures on the submitted state before closing
  for:
  - evidence-2
  - what
- id: update
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  line: 476
  has: require(verifyTransaction(channelId, nonce, partnerA, updateBalanceA, partnerB, updateBalanceB, signedStringA,
    signedStringB) == true, "verify signature");
  says: updateTransaction re-checks both partners' signatures on the newer state
  for:
  - evidence-2
  - justification
  - what
- id: settler
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  lines:
  - 483
  - 484
  has: require(msg.sender == trinityDataContract.getChannelClosingSettler(channelId), "check settler");
  says: only the channel settler named by the data contract may call updateTransaction
  for:
  - evidence-2
- id: newer
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  lines:
  - 507
  - 525
  has: else if (nonce == (closingNonce + 1)){
  says: a newer state replaces the closing split, and a nonce more than one higher gives the closer nothing
  for:
  - what
- id: settle
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  lines:
  - 548
  - 574
  has: require(expectedSettleBlock < block.number, "check settle time");
  says: after the timeout the closer alone calls settleTransaction, which sends the stored closing split with no
    signature check
  for:
  - evidence-3
  - justification
  - what
- id: data
  call: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  fn: trinityDataContract()(address)
  is: '0xf8ac6d07e825338720bc7d3ee119b3c88560faf5'
  says: the contract reads and stores its channel data in the data contract at 0xf8ac6d07e825338720bc7d3ee119b3c88560faf5
  for:
  - evidence-3
- id: data-sel
  selector: '0xf8ac6d07e825338720bc7d3ee119b3c88560faf5'
  fn: closingSettle(bytes32,address,uint256,address,uint256)
  says: the data contract's runtime code has the closingSettle function this contract calls
  for:
  - evidence-3
- id: no-impl
  storage: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the contract has no upgrade implementation
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  fn: upgradeTo(address)
  absent: true
  says: the contract's runtime code has no upgradeTo function
  for:
  - action
  - justification
- id: pause
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  lines:
  - 54
  - 56
  has: paused = true;
  says: the owner can pause the contract, which stops the channel functions without changing the signature check
  for:
  - notes
- id: setdata
  source: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  file: TrinityContractCore.sol
  lines:
  - 224
  - 226
  has: trinityDataContract = trinityData(_dataContract);
  says: the owner's setDataContract changes the data contract address, not the signature check
  for:
  - notes
- id: not-paused
  call: '0x7a332bef593d6bd6b9d314959295239c46d5c127'
  fn: updateDeposit(bytes32,uint256,address,uint256,address,uint256,bytes,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0x
  - 0x
  reverts_with: check channel status
  says: updateDeposit with dummy arguments reaches its channel-status check, so the contract is not paused
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns the address when the recovered account holds an EIP-7702 delegation
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a332bef, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: kept: TrinityContractCore (verified source, no proxy or upgrade): verifyTransaction recovers both
    partners'' ECDSA signatures from a state and requires them to match the two named partners; closeChannel re-checks
    both signatures on the submitted state and updateTransaction re-checks both on a newer state. A closer whose
    account takes real code makes its signature recover to nothing, so the other partner cannot submit a newer state
    and the stored old split settles after the timeout; no owner or upgrade path. CRITICAL PQ-15, funds-loss. Fix:
    deploy a replacement that asks partners with real code through ERC-1271. Refuter agreed; confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyTransaction re-checks both partners' ecrecover signatures on the newer state (lines 127-132, 179, 476), the settler gate and timeout-only settle hold, and the contract is unpaused with no upgrade path, so a closer taking real code voids the dispute as claimed."
  claims: "1b3766f2262934369f37d1e73b1fc7e9cca02ee1318a168bcee895f3e80756e0"
related: []
---

## What happens

Channel partners sign balance states off chain with ECDSA; this contract re-checks both signatures on chain with ecrecover. A closer with real code has its signature recover to no address, so the other partner cannot submit a newer state; the old split stands. An EIP-7702 delegation still recovers.

## Evidence

- verifyTransaction recovers both signatures with ecrecover and requires them to match the two named partners ([source](https://etherscan.io/address/0x7a332bef593d6bd6b9d314959295239c46d5c127#code), lines 127-132, 179).
- closeChannel re-checks both signatures on the submitted state; updateTransaction requires the channel settler and re-checks both signatures on the newer state ([source](https://etherscan.io/address/0x7a332bef593d6bd6b9d314959295239c46d5c127#code), lines 408, 476, 484).
- settleTransaction sends the stored closing split to the data contract after the timeout, with no signature check ([source](https://etherscan.io/address/0x7a332bef593d6bd6b9d314959295239c46d5c127#code), lines 548-574).

## Reviewer notes

### Mechanism

TrinityContractCore is the entry contract of a two-party state channel. verifyTransaction (lines 114-133) recovers each signature with ecrecover (line 179) and requires the recovered addresses to equal the two named partners in either order (line 129). closeChannel (lines 395-447) re-checks both signatures on a state (line 408) and passes the caller to the data contract as the closer (lines 421-441). In CLOSING, updateTransaction (lines 465-491) re-checks both signatures on a newer state (line 476), requires the settler the data contract names (line 484), and applies the newer split through verifyUpdateTransaction (lines 507-534). settleTransaction (lines 548-575) requires the channel closer (line 559) and the timeout (line 561), then calls closingSettle with the stored closing split (lines 565-570), with no signature check. Under EIP-8151 ecrecover returns no address for a partner with real code, so the closer's signature on the newer state fails, verifyTransaction returns false, updateTransaction reverts, and the closer settles on the old split. An EIP-7702 delegation still recovers. The data contract holds the channel data. The owner can pause (lines 54-56) and setDataContract (lines 224-226); the EIP-1967 implementation slot is empty and there is no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another signature scheme for a partner with real code: verifyTransaction calls ecrecover and compares the recovered address with the named partner (lines 127-132, 179); the source has no isValidSignature call.
- Ruled out: A direct call that changes a closing split without both signatures: updateTransaction requires verifyTransaction (line 476) and the settler (line 484); settleTransaction requires the closer (line 559) and uses the stored split (lines 565-570). The other external functions call verifyTransaction or verifyTimelock, or are restricted to the closer or the timelock withdrawer.
- Ruled out: A signer that can take back the newer state without migrating: the closer cannot settle until expectedSettleBlock passes (line 561), while updateTransaction is open in CLOSING (line 481); no function cancels a newer state.
- Ruled out: An update path: the EIP-1967 implementation slot is empty and the contract has no upgrade function; the owner's pause (lines 54-56) and setDataContract (lines 224-226) do not change verifyTransaction, and pausing stops settleTransaction too (line 548 has whenNotPaused).
- Ruled out: Pause state: updateDeposit with dummy arguments reaches its 'check channel status' revert (check not-paused), so the pause check passes at the block.
- Ruled out: The data contract's source is not verified; its closingSettle selector is present and trinityDataContract() returns it (checks data-sel, data).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
