---
id: contract-2af7fbb1-fixed-signer
format: 2
title: Digital-will contract stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the fixed signer must keep an account without real code; if it migrates, the
  signed path reverts.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  code: bytecode
  code_url: https://etherscan.io/address/0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x550773f298fded56a51814871b7c142a17769166'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a new signer, before the signer
  migrates.
evidence_level: bytecode
checks:
- id: code
  code: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  is: contract
  bytes: 11734
  says: the contract code is present
  for:
  - notes
- id: constant
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 7355c8972df5453bf474a09bba0e6f5789c8ed61a7
  says: the runtime code embeds signer 0x55c8972d as a PUSH20 constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatcher
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 6392d8dc6114
  says: the dispatcher accepts selector 0x92d8dc61
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 60015afa15
  says: the code calls the ecrecover precompile with all gas and checks its success
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery helper enforces the secp256k1 half-order bound on s
  for:
  - evidence-1
  - what
- id: revert-string
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 496e76616c6964206170706c69636174696f6e207369676e6174757265
  says: the signed path's mismatch revert is Invalid application signature
  for:
  - evidence-2
- id: inheritor
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 496e68657269746f72
  says: the EIP-712 domain name is Inheritor
  for:
  - what
- id: testator
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 4e6f7420617574686f72697a65643a205465737461746f722072657175697265
  says: the code names a testator role
  for:
  - what
- id: beneficiary
  bytecode: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  has: 496e76616c69642062656e6566696369617279
  says: the code names a beneficiary role
  for:
  - what
- id: getter
  call: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  data: '0x907b30bf'
  is: '0x00000000000000000000000055c8972df5453bf474a09bba0e6f5789c8ed61a7'
  says: getter 0x907b30bf returns the fixed signer 0x55c8972d
  for:
  - evidence-2
  - what
- id: badsig
  call: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  data: '0x92d8dc61000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000033333333333333333333333333333333333333330000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000000568656c6c6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a60a6906512e182138437a161eebd743f725438c71210b926fcd721b9a7c4bfa151b0de4e4103d8b44f1539c214dc5b85a2c217c93d3f3c69dd7f9d0a93ac3061c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid application signature
  says: a testator call with a signature recovering to another address reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notestator
  call: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  data: '0x92d8dc61000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000033333333333333333333333333333333333333330000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000000568656c6c6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a60a6906512e182138437a161eebd743f725438c71210b926fcd721b9a7c4bfa151b0de4e4103d8b44f1539c214dc5b85a2c217c93d3f3c69dd7f9d0a93ac3061c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9999999999999999999999999999999999999999'
  reverts_with: 'Not authorized: Testator required'
  says: a caller that is not the testator is refused
  for:
  - action
  - what
- id: paused
  call: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  fn: contractPaused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: signer-code
  code: '0x55c8972df5453bf474a09bba0e6f5789c8ed61a7'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x55c8972df5453bf474a09bba0e6f5789c8ed61a7'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-setter
  selector: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-upgrade
  selector: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-upgrade2
  selector: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - action
  - evidence-3
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: inheritance-getter
  selector: '0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6'
  fn: getBeneficiaryInheritances(address)
  says: the contract exposes getBeneficiaryInheritances(address)
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2af7fbb1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Digital-will contract: selector 0x92d8dc61 recovers the application signature with ECDSA.tryRecover
    and requires the PUSH20 constant 0x55c8972d (an account with no code and nonce 0; getter 0x907b30bf returns
    it); no setter, upgrade, ERC-1271 or proxy exists. A testator call with another key reverts Invalid application
    signature and a caller that is not the testator reverts Not authorized: Testator required. The signer is fixed
    and callers submit its signature, so they cannot make it vouch (unfixed third-party, INFORMATIONAL as a migration
    notice, impact liveness). The refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selector 0x92d8dc61 recovers the application signer with ECDSA and requires the PUSH20 constant 0x55c8972d (no code, nonce 0; no setter, upgrade, ERC-1271 or proxy); callers submit the signature and cannot make the signer vouch (third-party)."
  claims: "b164d1680a943c9f05629a0fc19dac8d1a3bef610eceebed8ac0b1b7f193bd35"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer is a constant in the code; a signature from another key is refused with the contract's own signature error; no setter, no proxy, not paused."
  claims: "116a3575fca27e4823b03aec214d9a44371534d824d91df58c6d3ae6f11ee9e6"
related: []
---

## What happens

Testators register inheritances from an application signed by the fixed address 0x55c8972d embedded in its code, recovered with ECDSA. If that account takes real code, recovery returns nothing and this call reverts; an EIP-7702 delegation still works, and users cannot make the signer vouch.

## Evidence

- The [contract](https://etherscan.io/address/0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6#code) embeds signer 0x55c8972d as a PUSH20 constant and recovers the application signer with ecrecover in selector 0x92d8dc61.
- The [contract](https://etherscan.io/address/0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6#code) returns 0x55c8972d from getter 0x907b30bf and rejects a signature that recovers to another address with Invalid application signature.
- The signer account has no code and has sent no transaction at the block; the [contract](https://etherscan.io/address/0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6#code) has no upgradeTo, setSigner or ERC-1271 selector.

## Reviewer notes

### Mechanism

The runtime code (11,734 bytes) dispatches selector 0x92d8dc61 to a handler that decodes an application struct (an id, four addresses, uint fields, an expiry and a bytes field) and a signature bytes argument. It builds an EIP-712 digest from the application fields and the testator's nonce, pushes the PUSH20 constant 0x55c8972df5453bf474a09bba0e6f5789c8ed61a7, recovers the signer with ECDSA (the helper checks the 65-byte signature and s <= n/2, then STATICCALLs precompile 0x01 with GAS), masks the recovered address, subtracts the constant, and jumps to the revert string 'Invalid application signature' when the difference is nonzero (code offsets 0xd3c-0xd85). On a match it marks the digest used, increments the testator's nonce, stores the inheritance record under its id, appends the id to the testator's and beneficiary's lists, updates the check-in interval and timestamp, and emits an event. The comparison uses the PUSH20 immediate in code (also returned by getter 0x907b30bf), not a storage slot. The signer account 0x55c8972d has no code and nonce 0 at the block; the contract is not paused (contractPaused() false) and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector; the signed handler calls ecrecover directly and compares with the constant.
- Ruled out: A signer setter or upgrade: the signer is a PUSH20 immediate; setSigner, upgradeTo and upgradeToAndCall selectors are absent, the EIP-1967 implementation slot is zero, and the tool's facts say no proxy and not upgradeable.
- Ruled out: A closed path: contractPaused() is false and storage slot 0x02 (reentrancy lock) is 1 at the block; the signed selector is in the dispatcher.
- Ruled out: A fixed-gas recovery: the ecrecover STATICCALL uses GAS, so it forwards all remaining gas and does not give the precompile a fixed amount.
- Ruled out: A sender-gas-limit issue: the scan and use tables are empty and no failing transaction is cited; the card does not rest on one.
- Ruled out: The old sample transaction: no transaction hash or replay record is given, so it is not re-read or cited; the old note's EntryPoint execution-phase detail is not verified, and the third-party reason rests on the caller gate and the fixed signer.
- Ruled out: Other cards in the registry name the same signer constant for other addresses; this card is only for 0x2af7fbb1b9837f981b8627e8528b3aa46d2658c6 and its checks re-run here.
- Ruled out: The contract holds no ETH at the block; no claim is made about other tokens because no token list is available.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
