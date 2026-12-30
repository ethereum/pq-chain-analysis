---
id: crate-5c29376a-claim-signer
format: 2
title: "One forged key claims the rewards owed to this sale's partners"
status: confirmed
severity: LOW
justification: "One forged key takes every partner's rewards; the admin can switch the claim signer off and pay them itself."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x5c29376a264e9244b50076650cea0cf30172c466"
  name: "Crate"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c29376a264e9244b50076650cea0cf30172c466#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 33521
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the claim signer at an unusable address, recover the money and pay the partners directly."
evidence_level: executed
checks:
- id: recover
  source: '0x5c29376a264e9244b50076650cea0cf30172c466'
  file: contracts/crate/Crate.sol
  line: 273
  has: address recoveredSigner = hash_.recover(v, r, s);
  says: claimPartner recovers a signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x5c29376a264e9244b50076650cea0cf30172c466'
  file: contracts/crate/Crate.sol
  line: 275
  has: require(recoveredSigner == _claimer, SignERR());
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - what
  - justification
- id: setter
  source: '0x5c29376a264e9244b50076650cea0cf30172c466'
  file: contracts/crate/Crate.sol
  line: 182
  has: function setClaimer
  says: setClaimer changes the signer
  for:
  - evidence-3
  - justification
  - action
- id: partner-balance
  source: "0x5c29376a264e9244b50076650cea0cf30172c466"
  file: contracts/crate/Crate.sol
  line: 286
  has: "uint256 balance = _partnerBalanceOf[partner_][token];"
  says: "a claim pays the partner's recorded balance"
  for: [evidence-1, what, whose]
- id: to-caller
  source: "0x5c29376a264e9244b50076650cea0cf30172c466"
  file: contracts/crate/Crate.sol
  line: 296
  has: "IERC20(token).safeTransfer(user_, balance);"
  says: "and sends it to the caller"
  for: [evidence-1, what]
- id: partner
  call: "0x5c29376a264e9244b50076650cea0cf30172c466"
  fn: partnerBalanceOf(address,string)(uint256)
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7", "purchase%20%EA%B3%B5%EC%8B%9D%20%EC%82%AC%EC%9D%B4%ED%8A%B8%20%EC%9D%B8%EA%B0%80%EC%9A%94"]
  is: 7235000000
  says: "the largest partner's USDT, 6 decimals"
  for: [evidence-2, whose]
- id: switch-off
  call: "0x5c29376a264e9244b50076650cea0cf30172c466"
  data: "0xcdfb5832000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x725299a972572c60e3e83d51082c3fbae1f25dd4"
  is: "0x"
  says: "the admin can point the claim signer at an address nobody has a key for"
  for: [justification, action, evidence-3]
- id: admin-exit
  call: "0x5c29376a264e9244b50076650cea0cf30172c466"
  data: "0x8980f11f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000004cae2c56a"
  from: "0x725299a972572c60e3e83d51082c3fbae1f25dd4"
  is: "0x"
  says: "the admin takes the USDT out without a signature"
  for: [justification, action, evidence-3]
- id: admin-exit-eth
  call: "0x5c29376a264e9244b50076650cea0cf30172c466"
  data: "0x0614117a"
  from: "0x725299a972572c60e3e83d51082c3fbae1f25dd4"
  is: "0x"
  says: "and the ETH"
  for: [action, evidence-3]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x5c29376a264e9244b50076650cea0cf30172c466"]
  is: 20583728490
  says: "the contract's USDT, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000184620000775f395f5f620001845f5f735c29376a264e9244b50076650cea0cf30172c4665af16200003b573d5f5f3e3d5ffd5b62000024620001fb5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff3f6c1985200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000001b57f9b1b955016bee562fc6cf2034120bc6c2da0521badd675404af6bde322aee763c58073b57e241f0bfd590b2bba75d1007c533b2366c32887823e9e275247e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000005970757263686173652532302545412542332542352545432538422539442532302545432538322541432545432539442542342545442538412542382532302545432539442542382545412542302538302545432539412539340000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x5c29376a264e9244b50076650cea0cf30172c466":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x00000000000000000000000257bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x00000000000000000000000000000000000000000000000000000001af3d56c0"
  says: "with a test key as claim signer, its signature sends a partner's rewards to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000184620000775f395f5f620001845f5f735c29376a264e9244b50076650cea0cf30172c4665af16200003b573d5f5f3e3d5ffd5b62000024620001fb5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff3f6c1985200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000001bf2f2cee27732cb0b325252c8c02e68e70411491f82d3bb775dd1e1bc2c5e9ce220c3f5f9729a9bc3edd7f30bd409d2194024b10486725c9740e46be38a359fb10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000005970757263686173652532302545412542332542352545432538422539442532302545432538322541432545432539442542342545442538412542382532302545432539442542382545412542302538302545432539412539340000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x5c29376a264e9244b50076650cea0cf30172c466":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x00000000000000000000000257bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000184620000775f395f5f620001845f5f735c29376a264e9244b50076650cea0cf30172c4665af16200003b573d5f5f3e3d5ffd5b62000024620001fb5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff3f6c1985200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000001b57f9b1b955016bee562fc6cf2034120bc6c2da0521badd675404af6bde322aee763c58073b57e241f0bfd590b2bba75d1007c533b2366c32887823e9e275247e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000005970757263686173652532302545412542332542352545432538422539442532302545432538322541432545432539442542342545442538412542382532302545432539442542382545412542302538302545432539412539340000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: off-then-out
  call: "0x725299a972572c60e3e83d51082c3fbae1f25dd4"
  data: "0x00000000"
  override:
    "0x725299a972572c60e3e83d51082c3fbae1f25dd4":
      code: "0x62000024620000dd5f395f5f620000245f5f735c29376a264e9244b50076650cea0cf30172c4665af162000035573d5f5f3e3d5ffd5b62000044620001015f395f5f620000445f5f735c29376a264e9244b50076650cea0cf30172c4665af16200006b573d5f5f3e3d5ffd5b62000004620001455f395f5f620000045f5f735c29376a264e9244b50076650cea0cf30172c4665af1620000a1573d5f5f3e3d5ffd5b62000024620001495f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af1620000d8573d5f5f3e3d5ffd5b60205ff3cdfb5832000000000000000000000000000000000000000000000000000000000000dead8980f11f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000004cae2c56a0614117a70a08231000000000000000000000000725299a972572c60e3e83d51082c3fbae1f25dd4"
  is: "0x00000000000000000000000000000000000000000000000000000004cae2c56a"
  says: "after the admin switches the claim signer off, it still takes the USDT and the ETH out"
  for: [justification, action, notes]
- id: admin-live
  nonce: "0x725299a972572c60e3e83d51082c3fbae1f25dd4"
  min: 349
  says: "the admin is a live account, 349 transactions sent"
  for: [notes, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: claimPartner (Crate.sol 273-296) pays the caller; the admin (no code) switches the claimer off and recovers the ETH and tokens (off-then-out)"
  claims: "4c1af1dee7e934baffab1c56dc24db8762ae29cd4d95ddb2f87cfe4fb92909ef"
related: [crate-5c29376a-rotate-signer-before-migrating]
---

## What happens

This contract holds the rewards of a token sale's partners. It pays a partner's balance to whoever brings a claim that one key signed with ECDSA. A quantum attacker who recovers that key claims every partner's ETH, USDC and USDT.

## Evidence

- [claimPartner](https://etherscan.io/address/0x5c29376a264e9244b50076650cea0cf30172c466#code) pays the named partner's balance to the caller once the recovered address equals the stored claim signer.
- In a simulation, a test key as claim signer takes one partner's 7,235 USDT out of [the contract](https://etherscan.io/address/0x5c29376a264e9244b50076650cea0cf30172c466); another key is refused.
- The [admin](https://etherscan.io/address/0x725299a972572c60e3e83d51082c3fbae1f25dd4) can replace the claim signer and take the ETH and tokens out without a signature.

## Reviewer notes

### Mechanism

claimPartner (Crate.sol 267) hashes the tokens, the partner's name, the caller and a deadline, recovers the signer (273) and compares it with _claimer (275). It then sends the partner's recorded balances to the caller, so a forger names itself and repeats this for each partner.

The 490 partners' recorded balances add up to the contract's holdings: 6.75 ETH, 2,323 USDC and 20,583 USDT. setClaimer (182), recoverETH (303) and recoverERC20 (310) need only the admin role: one operator's setting, LOW.

### Checks

- eth_getCode at block 26,732,540: 11,516 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x5c29376a264e9244b50076650cea0cf30172c466: verified, name Crate
- value at block 26,732,540: 6.76 ETH + 4 priced tokens = $33,521

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds.
