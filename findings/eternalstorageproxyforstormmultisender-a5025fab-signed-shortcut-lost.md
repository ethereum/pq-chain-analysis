---
id: eternalstorageproxyforstormmultisender-a5025fab-signed-shortcut-lost
format: 2
title: Signed multisends stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed send, and it can still send directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  name: EternalStorageProxyForStormMultisender
  label: 'Multisender.app: Old Contract'
  code: bytecode
  code_url: https://etherscan.io/address/0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f#code
  proxy_of: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  copies: 2
  family: 0fdd42c8e2f30ca12a88a9e263ad4063
  upgradeable: 'yes'
  admin: '0x3a32d0ec50f7de3a3820978daf0254a9d5217fb9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that signed sends stop once their accounts take real code, and to call multisendToken from
  their own account.
evidence_level: bytecode
checks:
- id: s-deleg
  source: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  file: EternalStorageProxyForStormMultisender.sol
  line: 78
  has: let result := delegatecall(gas, _impl, add(data, 0x20), mload(data), 0, 0)
  says: the proxy's fallback delegatecalls every call to its implementation
  for:
  - evidence-2
  - proxy_of
  - what
- id: s-impl
  source: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  file: EternalStorageProxyForStormMultisender.sol
  line: 113
  has: address internal _implementation;
  says: the implementation address is a plain state variable, in slot 2 after the owner and the version
  for:
  - evidence-2
  - proxy_of
- id: s-upgrade
  source: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  file: EternalStorageProxyForStormMultisender.sol
  line: 225
  has: function upgradeTo(string version, address implementation) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - evidence-2
  - upgradeable
- id: s-owner
  source: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  file: EternalStorageProxyForStormMultisender.sol
  line: 198
  has: require(msg.sender == proxyOwner());
  says: only the proxy owner passes onlyProxyOwner
  for:
  - evidence-2
  - upgradeable
- id: r-slot2
  storage: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  slot: '0x2'
  is: '0x000000000000000000000000bc88d462e493793d9e5b61c0088ba22f5618b816'
  says: the proxy runs the code at 0xbc88…b816 at the block
  for:
  - evidence-2
  - proxy_of
  - what
- id: r-code-impl
  code: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  is: contract
  bytes: 16282
  says: the implementation has code at the block
  for:
  - evidence-2
- id: r-powner
  call: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  fn: proxyOwner()(address)
  is: '0x8e81a5e7b59938069c367d3cf0304b80b0d22374'
  says: the proxy owner, who can upgrade the proxy, at the block
  for:
  - evidence-2
  - upgradeable
- id: r-powner-code
  code: '0x8e81a5e7b59938069c367d3cf0304b80b0d22374'
  is: contract
  says: the proxy owner is a 171-byte contract that forwards calls to another contract
  bytes: 171
  for:
  - evidence-2
- id: r-chainid
  storage: '0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f'
  slot: '0xf9ed6b8c75dff863de567e95969ecedd9fa0191151c0581cee5f86afbddaccf9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: uintStorage[keccak('chainId')], the chain id in the signed domain, is 1
  for:
  - what
- id: sel-signed
  selector: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  fn: multisendTokenWithSignature(address,(address,uint256)[],uint256,address,bytes,uint256)
  says: the implementation has the signed multisend
  for:
  - what
- id: sel-direct
  selector: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  fn: multisendToken(address,(address,uint256)[],uint256,address)
  says: the implementation has the direct multisend
  for:
  - action
  - justification
  - what
- id: d-signed
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 8063b23a10881461057257
  says: the dispatcher sends multisendTokenWithSignature (0xb23a1088) to 0x572, which runs the signed path at 0x1dc6
  for:
  - what
- id: d-direct
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 80638e031cb61461055f57
  says: the dispatcher sends multisendToken (0x8e031cb6) to 0x55f, which runs the direct path at 0x1c1f
  for:
  - what
- id: b-recover
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 6001818360f81c
  says: the recovery helper pushes the precompile address 1 and takes v from the signature's 65th byte
  for:
  - evidence-1
  - justification
  - what
- id: b-recover-call
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 5b6020604051602081039080840390855afa15
  says: the recovery is a STATICCALL that forwards all gas
  for:
  - evidence-1
  - what
- id: b-binds-sender
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: '3385611512'
  says: the signed message hashes msg.sender with the deadline
  for:
  - what
- id: b-expiry
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: '600042831015611357'
  says: a deadline before block.timestamp yields no signer
  for:
  - what
- id: b-reason
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 746865207369676e617475726520697320696e76616c6964206f722068617320
  says: the revert text 'the signature is invalid or has expired' is in the code
  for:
  - what
- id: b-signed-fee
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 5b611e588187612a9756
  says: the signed path charges the fee of the recovered signer
  for:
  - what
- id: b-signed-pull
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 611e678c84308c612890
  says: the signed path pulls the tokens from the recovered signer to the contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: b-direct-fee
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 611c2b3383612a97
  says: the direct path charges the fee of msg.sender
  for:
  - what
- id: b-direct-pull
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 611c3b88333088612890
  says: the direct path pulls the tokens from msg.sender to the contract
  for:
  - action
  - justification
  - what
- id: b-no1271
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the code
  for:
  - evidence-1
  - what
- id: b-no1271-legacy
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - evidence-1
  - what
- id: d-signed-2
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 8063b9ee10151461
  says: the dispatcher has the second signed selector 0xb9ee1015
  for:
  - what
- id: d-direct-2
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 8063fb5fe1c21461
  says: the dispatcher has the second direct selector 0xfb5fe1c2
  for:
  - what
- id: no-paused
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 5c975abb
  absent: true
  says: the code has no paused() selector
  for:
  - what
- id: no-pause
  bytecode: '0xbc88d462e493793d9e5b61c0088ba22f5618b816'
  has: 8456cb59
  absent: true
  says: the code has no pause() selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5025fab, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): Signed multisends stop for holders
    whose accounts take real code; multisendToken stays; live (slot 2 points at the code, chain id 1). The refuter
    agreed; after its answer (kept as refute-before-edit.json) a card check asked for the second twin selectors
    and the no-pause claim, now backed by bytecode checks; the second card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief's checks pass: slot 2 points at 0xbc88\u2026b816, whose dispatcher, STATICCALL ecrecover, signer-vs-CALLER pull/fee opcodes, no 1271 and no pause match the card; proxy source shows upgradeTo"
  claims: "1bd98f8c7ce51e50b0030cecad0e22be923367853617536757a3bf02b2212139"
related: []
---

## What happens

This multisender, live at the block, lets another account send a holder's tokens to many recipients when the holder signs an ECDSA permission. If the holder's account takes real code, that permission stops working; an EIP-7702 delegation still works, and the holder can still send directly.

## Evidence

- The [implementation](https://etherscan.io/address/0xbc88d462e493793d9e5b61c0088ba22f5618b816#code) recovers the signer with ecrecover, pulls the tokens from it and makes no ERC-1271 call.
- The [proxy](https://etherscan.io/address/0xa5025faba6e70b84f74e9b1113e5f7f4e7f4859f#code) delegates every call to that code; its proxy owner, a contract, can replace it with upgradeTo.

## Reviewer notes

### Mechanism

The proxy's fallback delegatecalls the address in slot 2 (_implementation), 0xbc88…b816, unverified. Its dispatcher sends 0xb23a1088 multisendTokenWithSignature(address,(address,uint256)[],uint256,address,bytes,uint256) to 0x1dc6 and 0xb9ee1015 (same arguments, name unknown) to 0x1f3f. Both call 0x1345: it returns zero when the deadline argument is before block.timestamp, else hashes (typehash, msg.sender, deadline) under an EIP-712 domain and recovers the signer at 0x21e8 (ecrecover through STATICCALL with all gas). A zero result reverts 'the signature is invalid or has expired'. The recovered signer then sets the fee tier (0x2a97 charges currentFee(signer), paid in msg.value) and is the account the tokens are pulled from (0x2890(token, signer, …)). The direct twins 0x8e031cb6 multisendToken (0x1c1f) and 0xfb5fe1c2 (0x25e8) do the same with msg.sender in both places. The signed path is live at the block (slot 2 points here, the stored chain id is 1): the proxy points at this code, the code has no pause() or paused() selector, and the guards read on the path are per call (deadline, signature, non-empty list, fee, allowance).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile forwards GAS (all gas).
- Ruled out: PQ-17: the recovered address is not compared with a stored key; it is the holder whose tokens move, and the same holder can send directly.
- Ruled out: PQ-16: nothing is held for the holder here; the direct multisendToken stays open to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
