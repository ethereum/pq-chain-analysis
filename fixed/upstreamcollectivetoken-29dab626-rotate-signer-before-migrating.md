---
id: upstreamcollectivetoken-29dab626-rotate-signer-before-migrating
format: 2
title: Collective stops signing for a member whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a member moves to real code, and the owner can add another key for that member
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29dab626335bbf4bfdb823683d47085588b99b11'
  name: UpstreamCollectiveToken
  code: verified
  code_url: https://etherscan.io/address/0xa0fe9320f96f89e4119c9144f122b377feb250b9#code
  proxy_of: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  copies: 8
  family: 94b00bf16f6ff9ed35866f9c6fe01a14
  upgradeable: 'yes'
  admin: '0xa5836689cb1d1fbfa027259bf19a58e01472b409'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a member's new ECDSA key with addMember before that member's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  line: 357
  has: address recoveredAddress = Utils.recoverSigner(_msgHash, _signature, 0);
  says: isValidSignature recovers the signer of the hash from one signature
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  line: 358
  has: require(members[recoveredAddress], "Invalid signer");
  says: the recovered address must be a stored member
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/Utils.sol
  line: 26
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: the recovery is ECDSA through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: addmember
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 147
  - 155
  has: members[targetMember] = true;
  says: addMember stores a new member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  line: 149
  has: onlyOwner
  says: only the owner can call addMember
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removemember
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 157
  - 165
  has: delete members[targetMember];
  says: removeMember (onlyOwner) deletes a member
  for:
  - evidence-2
- id: gate
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  line: 178
  has: if (!members[_msgSender()] && gateDeposits) {
  says: while deposits are gated, only members can deposit and so enroll
  for:
  - what
- id: gate-on
  call: '0x29dab626335bbf4bfdb823683d47085588b99b11'
  fn: gateDeposits()(bool)
  is: true
  says: deposits are gated at the block
  for:
  - what
- id: supply
  call: '0x29dab626335bbf4bfdb823683d47085588b99b11'
  fn: totalSupply()(uint256)
  is: 0
  says: the collective's token has no supply at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29dab626335bbf4bfdb823683d47085588b99b11'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0x29dab626335bbf4bfdb823683d47085588b99b11'
  fn: owner()(address)
  is: '0x70f935af31c74f8774cd7b41b52472050ec1bbf2'
  says: the owner is a Safe
  for:
  - evidence-2
  - what
- id: safe-nonce
  call: '0x70f935af31c74f8774cd7b41b52472050ec1bbf2'
  fn: nonce()(uint256)
  is: 0
  says: the owner Safe has executed no transaction
  for:
  - what
- id: safe-threshold
  call: '0x70f935af31c74f8774cd7b41b52472050ec1bbf2'
  fn: getThreshold()(uint256)
  is: 1
  says: one Safe owner suffices
  for:
  - evidence-2
- id: safe-owners
  call: '0x70f935af31c74f8774cd7b41b52472050ec1bbf2'
  fn: getOwners()(address[])
  is:
  - '0xeadb10137e4d7eb2d1c7612b6f9cbd5958abb10b'
  - '0xa494876207ae80d8669dd347fe11fadae31c48e7'
  - '0x36392a7242cab77d7a5cb00a6a177ae5edeef01b'
  - '0xc57b2900f3ab9b9bd4ffcdb8174cd7665d0da8bc'
  says: the Safe has four owners
  for:
  - evidence-2
- id: withdraw-share
  source: '0xa0fe9320f96f89e4119c9144f122b377feb250b9'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 247
  - 250
  has: uint256 withdrawableEtherAmount = (tokenAmount * treasuryBalance) /
  says: members withdraw their share of the treasury, which is their deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29dab626, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17, dormant; member set empty, the owner Safe can add members.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (lines 356-358) accepts only an ECDSA-recovered stored member; onlyOwner addMember (147-155) replaces keys; gateDeposits true, supply 0, Safe nonce 0 back dormant"
  claims: "9db24432cad77be7956bc4058a0b530d42cb6218553dbdb0736c60186118887f"
related: []
---

## What happens

This collective's token answers ERC-1271 checks for itself when a member signs with ECDSA; a member whose account takes real code stops counting, but an EIP-7702 delegation works. The path is dormant: deposits are gated, supply is zero, and the owner Safe, which adds members, made no transaction.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xa0fe9320f96f89e4119c9144f122b377feb250b9#code) recovers one ECDSA signature and requires the signer to be a stored member.
- [addMember and removeMember](https://etherscan.io/address/0xa0fe9320f96f89e4119c9144f122b377feb250b9#code) let the owner, a 1-of-4 Safe, change the member set.

## Reviewer notes

### Mechanism

The proxy runs UpstreamCollectiveToken. isValidSignature (lines 350-360) requires a 65-byte signature, recovers it with Utils.recoverSigner (Utils.sol line 26, the ecrecover builtin with all remaining gas) and returns the ERC-1271 magic value only when members[recovered] is true. Members are added by the owner (addMember, lines 147-155, onlyOwner), removed by the owner (removeMember), or enrolled by deposit (line 198) once past the gate at line 178, which admits non-members only when gateDeposits is false; toggleGateDeposits (line 117) is onlyOwner. At the block gateDeposits is true, totalSupply is 0, the contract holds 0 ETH, and the owner is Safe 0x70f935af (1.3.0, threshold 1, four owners) whose Safe nonce is 0. Under EIP-8151 a member account with real code no longer recovers, so its signature for the collective is refused; the owner can add another key of that member.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for members with code: isValidSignature only recovers ECDSA (lines 356-358).
- Ruled out: a fixed gas amount: recovery uses the ecrecover builtin, which forwards all remaining gas.
- Ruled out: the ERC-20 permit of holders is a separate signed-shortcut notice; the token has no supply at the block.
- Ruled out: Safe modules: getModulesPaginated on the owner Safe returns none at the block.
- Ruled out: Etherscan leads up to block 26438999: one transaction (the creation, block 14823936), no ERC-20, ERC-721 or ERC-1155 transfers, and logs only from the creation transaction (no MemberAdded); the card makes no claim that the contract holds no tokens.
- Ruled out: the proxy admin 0xa5836689 (a ProxyAdmin) can upgrade the code; the replaceable member set is the fix named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
