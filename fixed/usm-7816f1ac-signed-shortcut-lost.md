---
id: usm-7816f1ac-signed-shortcut-lost
format: 2
title: 'USM test token: holders moving to real code lose signed approvals and delegation'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code, and that holder can still approve or delegate by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  name: USM
  code: verified
  code_url: https://etherscan.io/address/0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 189
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to use approve and addDelegate by direct call instead of
  signatures.
evidence_level: source
checks:
- id: ecdsa-permit
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: erc20permit/contracts/ERC20Permit.sol
  lines:
  - 71
  - 77
  has: 'address signer = ecrecover(hash, v, r, s); require( signer != address(0) && signer == owner, "ERC20Permit:
    invalid signature" ); _approve(owner, spender, amount);'
  says: permit sets an allowance only when ecrecover returns the owner named
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-delegate
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/Delegable.sol
  lines:
  - 78
  - 84
  has: 'address signer = ecrecover(digest, v, r, s); require( signer != address(0) && signer == user, ''Delegable:
    Invalid signature'' ); _addDelegate(user, delegate);'
  says: addDelegateBySignature adds a delegate only when ecrecover returns the user named
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: acc-erc20/contracts/ERC20.sol
  lines:
  - 32
  - 34
  has: function approve(address spender, uint wad) public virtual override returns (bool) { return _approve(msg.sender,
    spender, wad);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adddelegate
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/Delegable.sol
  lines:
  - 43
  - 45
  has: function addDelegate(address delegate) public { _addDelegate(msg.sender, delegate);
  says: addDelegate adds a delegate for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - what
- id: name
  call: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  fn: name()(string)
  is: Minimalist USD v1.0 - Test 5
  says: the token names itself a Minimalist USD test deployment
  for:
  - what
- id: pool
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  is: '104805820073628332'
  says: the contract holds 0.1048 ETH
  for:
  - what
  - whose
- id: burn-pays
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/USM.sol
  lines:
  - 219
  - 221
  has: _burn(from, usmToBurn); _storeState(ls); to.sendValue(ethOut);
  says: burning USM pays ETH out of the pool
  for:
  - what
  - whose
- id: defund-pays
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/USM.sol
  lines:
  - 278
  - 280
  has: fum.burn(from, fumToBurn); _storeState(ls); to.sendValue(ethOut);
  says: defunding FUM pays ETH out of the pool
  for:
  - what
  - whose
- id: last-op
  call: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  fn: storedState()(uint32,uint32,uint80,uint32,uint80)
  is:
  - 0
  - 1633579210
  - 3526279088344
  - 1633579294
  - 999371523
  says: the last stored state change was at timestamp 1633579294, 2021-10-07
  for:
  - what
- id: last-op-time
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/USM.sol
  line: 431
  has: ls.bidAskAdjustmentTimestamp = block.timestamp;
  says: the stored timestamp is the block time of the operation that stored it
  for:
  - what
- id: store-calls
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/USM.sol
  line: 197
  has: _storeState(ls);
  says: mint stores the state; burn, fund and defund do the same at lines 220, 251 and 279
  for:
  - what
- id: no-proxy
  storage: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - notes
- id: no-upgrade
  selector: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-owner
  selector: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-pause
  selector: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: fum-addr
  call: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  fn: fum()(address)
  is: '0x1d87cbd8df28729ac12f5afd0464eb54c2870f95'
  says: the FUM token this contract deployed is a separate address
  for:
  - notes
- id: fum-permit
  source: '0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6'
  file: contracts/FUM.sol
  line: 16
  has: contract FUM is ERC20Permit, OptOutable {
  says: FUM carries its own permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7816f1ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USM test token (''Minimalist USD v1.0 - Test 5''): permit and addDelegateBySignature accept only
    an ECDSA signature recovering the named holder; approve and addDelegate work by direct call. Idle since Oct
    2021; holds 0.1048 ETH that USM and FUM redeem from. INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and addDelegateBySignature need ecrecover == holder (ERC20Permit.sol:71-77, Delegable.sol:78-84), approve and addDelegate act for msg.sender, no 1271; all checks ok"
  claims: "edbbe92636343df5a5be066a462210113576282cd427596b04c562f211dc99a0"
related: []
---

## What happens

This Minimalist USD test deployment holds 0.105 ETH for its holders; its last mint, burn, fund or defund was on 7 October 2021. Holders approve spenders or add delegates by ECDSA signature or by direct call. Accounts that take real code lose the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit and addDelegateBySignature](https://etherscan.io/address/0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6#code) accept a signature only when ecrecover returns the holder named.
- [approve and addDelegate](https://etherscan.io/address/0x7816f1ac2a8b8a2ead4bf5fe0b946a343c3282d6#code) do the same for the caller, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 49-78) builds an EIP-712 digest, recovers it with ecrecover and requires signer == owner before _approve(owner, spender, amount). addDelegateBySignature (Delegable, lines 58-85) does the same for a Signature(user, delegate, nonce, deadline) digest and requires signer == user before _addDelegate. A delegate can burn the holder's USM or defund its FUM for ETH sent anywhere (onlyHolderOrDelegate, onlyHolderOrDelegateOrFum). The direct paths are approve (ERC20, lines 32-34) and addDelegate (Delegable, lines 43-45), which act for msg.sender. Under EIP-8151 ecrecover returns nothing for an account with real code, so its signatures stop counting; it can still call approve and addDelegate. State at block 26,438,999: name 'Minimalist USD v1.0 - Test 5', 80.84 USMTest supply, 0.1048 ETH pool; storedState's bidAskAdjustmentTimestamp is 1633579294 (2021-10-07), set from block.timestamp by loadState and stored by _storeState, which each of mint, burn, fund and defund calls. Deposits (mint, fund) closed at 1634169600 (2021-10-14) in code; burn and defund have no time limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and both recoveries compare ecrecover's result with the named holder only.
- Ruled out: a gas amount fixed in the code: both recoveries are plain Solidity 0.8 ecrecover calls (the scan finds no constant gas); no replay of this address exists.
- Ruled out: a closed path: permit and addDelegateBySignature check only a deadline and a nonce; there is no pause, owner or upgrade path in the source, and the contract is not a proxy.
- Ruled out: the FUM token at 0x1d87cbd8df28729ac12f5afd0464eb54c2870f95, which this contract deployed, has its own permit; it is a separate address and not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
