---
id: stakingcampaignmanager-dcb4c00d-signed-shortcut-lost
format: 2
title: Staking manager's signed relay stops for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; that signer then loses the relayed path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  name: StakingCampaignManager
  code: verified
  code_url: https://etherscan.io/address/0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb4cd836a25828d39d925959e11c38f21af0a7d4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop signing for this relay from any account before it takes real code, or move it to an EIP-7702 delegation,
  which still recovers.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: EIP712MetaTransaction.sol
  line: 110
  has: return signer == ecrecover(
  says: verify compares the named user with the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: EIP712MetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - what
- id: msgsender
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: EIP712MetaTransaction.sol
  line: 81
  has: if (msg.sender == address(this))
  says: msgSender reads the appended user only when the contract calls itself; otherwise it returns msg.sender
  for:
  - what
- id: deposit-fwd
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: StakingCampaignManager.sol
  lines:
  - 112
  - 114
  has: campaignContract.deposit(_amount, msgSender());
  says: the deposit the relay runs passes the resolved sender to the campaign as the staking user
  for:
  - what
- id: claim-fwd
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: StakingCampaignManager.sol
  lines:
  - 117
  - 119
  has: campaignContract.claim(_seq, msgSender());
  says: the claim the relay runs passes the resolved sender to the campaign as the staking user
  for:
  - what
- id: no-1271
  bytecode: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: domain
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: StakingCampaignManager.sol
  line: 11
  has: string private constant DOMAIN_NAME = "morpheuslabs.io";
  says: the EIP-712 domain name the signatures are hashed under
  for:
  - notes
- id: auth
  call: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  fn: _authorizationEnabled()(bool)
  is: false
  says: the deposit authorization flag is false at the block
  for:
  - notes
- id: campaigns
  call: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  fn: getCampaignAddressBlockNumListCount()(uint256)
  is: 3
  says: the manager's campaign list holds three entries at the block
  for:
  - evidence-2
  - what
- id: list-1
  call: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  fn: getCampaignAddressBlockNumAtIndex(uint256)(address,uint256)
  args:
  - 0
  is:
  - '0xb13f36d645429c25c766830871f751db6e851b8b'
  - 21791832
  says: the list's first entry, a campaign created in block 21,791,832
  for:
  - evidence-2
  - what
- id: list-2
  call: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  fn: getCampaignAddressBlockNumAtIndex(uint256)(address,uint256)
  args:
  - 1
  is:
  - '0x2687e16042d3c7d8e42a0f0490e8e9afd0da5a22'
  - 21792024
  says: the list's second entry, a campaign created in block 21,792,024
  for:
  - evidence-2
  - what
- id: list-3
  call: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  fn: getCampaignAddressBlockNumAtIndex(uint256)(address,uint256)
  args:
  - 2
  is:
  - '0xdc1fa85982c961a5d80d7cc6dcac0f2576c87ff5'
  - 21792061
  says: the list's third entry, a campaign created in block 21,792,061
  for:
  - evidence-2
  - what
- id: expired-1
  call: '0xb13f36d645429c25c766830871f751db6e851b8b'
  fn: expiredTime()(uint256)
  is: 1746673523
  says: the first campaign's staking window ends 1746673523, 2025-05-08, before the block
  for:
  - evidence-2
  - what
- id: expired-2
  call: '0x2687e16042d3c7d8e42a0f0490e8e9afd0da5a22'
  fn: expiredTime()(uint256)
  is: 1746675827
  says: the second campaign's staking window ends 1746675827, 2025-05-08, before the block
  for:
  - evidence-2
  - what
- id: expired-3
  call: '0xdc1fa85982c961a5d80d7cc6dcac0f2576c87ff5'
  fn: expiredTime()(uint256)
  is: 1746676271
  says: the third campaign's staking window ends 1746676271, 2025-05-08, before the block
  for:
  - evidence-2
  - what
- id: staking-closed
  source: '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  file: StakingCampaign.sol
  line: 92
  has: require(block.timestamp < expiredTime, "Campaign is over");
  says: a campaign's deposit reverts once its staking window ends
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76'
  is: 0
  says: the manager holds no ETH at the block
  for:
  - notes
- id: token
  call: '0xc9eb61ffb66d5815d643bbb8195e17c49687ae1e'
  fn: symbol()(string)
  is: MIND
  says: the token all three campaigns stake carries the symbol MIND
  for:
  - notes
- id: owner-eoa
  code: '0xfb4cd836a25828d39d925959e11c38f21af0a7d4'
  is: empty
  says: the manager's owner is an account without code at the block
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
- who: r-dcb4c00d-2, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakingCampaignManager meta-transaction relay: verify compares the named user with ecrecover over
    the EIP-712 digest (domain morpheuslabs.io) with no ERC-1271 branch, so a signer whose account takes real code
    stops recovering and the relay reverts, while direct deposit and claim keep working; nothing locks, INFORMATIONAL
    PQ-19 migration notice. All three campaigns closed staking 2025-05-08; holds nothing; card stays a candidate
    because no project is established (open question recorded). Card verified after two agreeing refuters.'
- who: "reader-139"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. The relay path is fully sourced: verify compares the named user with ecrecover over the EIP-712 digest (line 110), the contract calls itself with the user appended, and msgSender resolves that address only for self-calls, so the signed shortcut and the direct deposit/claim are as described. The ERC-1271 selector is absent from the 13,463-byte runtime, and the sole ecrecover in the source is in verify. The three campaigns and their 2025-05-08 expiry timestamps read back at the block, and StakingCampaign.sol line 92 shows deposits revert once a window ends, which grounds the dormancy sentence. Severity INFORMATIONAL with impact liveness fits the migration-notice rubric; the loser is the signer itself. Wording is neutral, with no access claims or setup calls. The open question about the project is honest and keeps the card a candidate, which is the right status; it does not make any claim false."
  claims: "8148b8aeb59996d069774a19f2f7d8f2914fcf7221c39035b44fe83364444215"
related: []
---

## What happens

The manager relays a user's signed call: it recovers their EIP-712 signature with ECDSA and runs the function as that user. A signer whose account takes real code stops recovering, so the relay refuses its signatures; a 7702 delegation keeps working. Its three campaigns closed staking on 2025-05-08.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76#code) verifies the named user against ecrecover of an EIP-712 digest before running the signed call.
- [Its campaign list](https://etherscan.io/address/0xdcb4c00d9306339e4c0b4eba4a3058bf6830bb76#code) holds three campaigns whose staking windows ended on 2025-05-08.

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's stored nonce, the named user and the call data, requires verify() to return true, raises the nonce and calls the contract itself with the user's address appended to the call data. verify (lines 102-116) requires the named user to be nonzero and compares it with ecrecover over the EIP-712 digest (domain name morpheuslabs.io, version 1); there is no ERC-1271 branch, and this is the only ecrecover in the manager's source. msgSender (lines 80-96) returns the appended address when the caller is the contract itself, and msg.sender otherwise. deposit (StakingCampaignManager.sol, lines 111-115) checks that resolved sender against the owner and an authorization mapping behind a flag that is false at the block, then calls the named campaign's deposit with that sender as the staking user; claim (lines 117-120) calls the named campaign's claim with that sender as the staking user. deployCampaign, claimRemainingReward and the authorization setters gate on the same resolved sender through onlyAdmin. Under the change, ecrecover stops returning an address for a signer whose account holds real code, so verify is false and executeMetaTransaction reverts with 'Signer and signature do not match'; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify() compares only ecrecover's result with the named user (lines 102-116), and the final ERC-1271 selector is absent from the 13,463-byte runtime code.
- Ruled out: a closed path: executeMetaTransaction has no pause, window or cap; its only guard is the per-user nonce, and the campaign list still holds its three entries.
- Ruled out: a fixed gas amount or a sender gas limit: the recovery is a plain ecrecover call in Solidity 0.8 that forwards all remaining gas, and the dossier records no replay for this address.
- Ruled out: an unused implementation: the address is not a proxy or clone, and its campaign list holds three campaigns it created in blocks 21,791,832 to 21,792,061.
- Ruled out: the campaigns themselves: separate addresses with their own state; this card covers only the manager.
- Ruled out: value at this address: 0 ETH at the block and a tool value read of $0; the staked tokens sit in the campaign contracts, not here.

### Questions

- The verified source names no team: the EIP-712 domain is morpheuslabs.io and the campaigns stake a token whose symbol is MIND; the project that operates this manager is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
