---
id: pointsclaim-d88966da-rotate-signer-before-migrating
format: 2
title: Points claims stop if the signer key moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code, and the same key can install a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  name: PointsClaim
  code: bytecode
  code_url: https://etherscan.io/address/0xd88966dac1529aba370be0bea9e4dcd3e5a6219c#code
  proxy_of: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  copies: 1
  upgradeable: 'yes'
  admin: '0x53c3409882cb31bb3e0f60914279e9b9b80b8160'
value:
  usd: 7
  basis: held
activity: {}
impact: liveness
action: Install a new signer with the admin setter (selector 0x088f1d6a) before moving the signer account to real
  code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a4e31ce0088965545dc9edfc654a0872d91abb84'
  says: the proxy runs the implementation at 0xa4e31ce0
  for:
  - evidence-1
- id: name
  call: '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  fn: NAME()(string)
  is: PointsClaim
  says: the contract names itself PointsClaim on chain
  for:
  - name
  - what
- id: signer
  call: '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  fn: singer()(address)
  is: '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  says: the stored signer key
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: token
  call: '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token paid out is USDT
  for:
  - what
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  is: '7000000'
  says: the contract holds 7 USDT
  for:
  - what
- id: recover
  bytecode: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  has: 600161070a8b8b8b8b6107d2565b6040805160008152602081018083529290925260ff851690820152606081018690526080810185905260a0016020604051602081039080840390855afa
  says: the claim path builds the digest and calls the ecrecover precompile (address 1) with all gas
  for:
  - what
- id: compare
  bytecode: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  has: 855afa158015610758573d6000803e3d6000fd5b5050604051601f1901516001549092506001600160a01b03808416911614
  says: the recovered address is compared with storage slot 1, the signer
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: claim-selector
  selector: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  fn: claim(address,uint256,uint256,uint256,bytes)
  says: the implementation has claim(address,uint256,uint256,uint256,bytes)
  for:
  - evidence-1
- id: transfer
  bytecode: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  has: 600054610992906001600160a01b03168686610b3256
  says: after a valid claim, the token in slot 0 is transferred to the user named in the claim
  for:
  - what
- id: setter-selector
  bytecode: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  has: 63088f1d6a14
  says: the implementation has the setter with selector 0x088f1d6a
  for:
  - action
- id: admin-check
  bytecode: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  has: 5b600061034f816109fa565b
  says: the setter first checks that the caller holds role 0, DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: setter
  bytecode: '0xa4e31ce0088965545dc9edfc654a0872d91abb84'
  has: 5b50600080546001600160a01b039384166001600160a01b0319918216179091556001805492909316911617905556
  says: the setter writes the new token to slot 0 and the new signer to slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  call: '0xd88966dac1529aba370be0bea9e4dcd3e5a6219c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  is: 'true'
  says: the signer account holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: proxy-owner
  call: '0x53c3409882cb31bb3e0f60914279e9b9b80b8160'
  fn: owner()(address)
  is: '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  says: the signer account owns the proxy admin that can upgrade the proxy
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d88966da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A PointsClaim proxy (unverified implementation 0xa4e31ce0): USDT claims pay only when ecrecover
    equals the stored signer (slot 1), no ERC-1271 path; the signer, a live EOA that also holds DEFAULT_ADMIN_ROLE,
    can install a new signer through setter 0x088f1d6a: migration notice, INFORMATIONAL (PQ-17), down from the study''s
    LOW. Holds 7 USDT. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show ecrecover compared with slot 1 (singer), no 1271; selector 0x088f1d6a jumps to 0x344, which checks role 0 then writes slots 0/1; signer EOA holds role 0"
  claims: "074812ab0cb33d8a8f9c40ed97753664c9dcb170dd5ca064306f9559a3b72177"
related: []
---

## What happens

This PointsClaim contract pays USDT to the user named in a claim when the claim carries an ECDSA signature from one stored signer key. It holds 7 USDT. If the signer's account takes real code, no claim passes until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- [The claim code](https://etherscan.io/address/0xa4e31ce0088965545dc9edfc654a0872d91abb84#code) recovers the signer with ecrecover and accepts only the stored signer, with no ERC-1271 path.
- [The signer](https://etherscan.io/address/0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410) is a plain account that holds the admin role, which can replace the signer, and owns the proxy admin.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is unverified; judged from its bytecode. claim (selector 0xcf503460: user, three numbers, signature) checks the signature is 65 bytes, builds an EIP-712 digest of the user and the three numbers, calls the ecrecover precompile forwarding all gas, and requires the result to equal storage slot 1 (singer()) and be non-zero, else reverts 'invalid signature'. It then requires claimed[user][id] to be zero ('Already claimed'), records the amount, adds it to total[id], and transfers the token in slot 0 (token(), USDT) to the user with SafeERC20. The function with selector 0x088f1d6a (address, address) first checks DEFAULT_ADMIN_ROLE (role 0) for the caller, rejects zero addresses ('token is zero address', 'singer is zero address') and writes slot 0 and slot 1. The signer address holds role 0 and owns the ProxyAdmin, so the key that signs claims can also replace itself, by a direct call, and upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector 0x1626ba7e and compares the recovered address with slot 1 only.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile forwards GAS.
- Ruled out: a rated finding for vouchers already handed to users: the signer key holds the admin role and can replace the signer, which voids outstanding vouchers, without migrating.
- Ruled out: an unused address: the proxy is initialized (signer, token and domain separator set) and holds 7 USDT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
