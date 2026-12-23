---
id: contract-88d674c4-fixed-signer
format: 2
title: Signatures for this contract stop if its fixed key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key holder moves that account to real code; the key is fixed in the code and cannot
  be rotated.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x88d674c4d7beae85496aaa4bf69526529a0f0b17#code
  copies: 2
  family: 23bf780cfcf8915093d368068b3ea470
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before the trusted key moves to real code, empty this contract by direct call and deploy a replacement that
  trusts another key.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: isValidSignature(bytes32,bytes)
  says: the contract has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: sig-cmp
  bytecode: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e20169116145f14611f235760207f1626ba7e
  says: isValidSignature compares the recovered address with the constant key and returns the ERC-1271 magic value
    only when they match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  has: 6020915060805f91600435815282805260015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: junk
  call: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: a signature that recovers another address is refused
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - justification
  - what
- id: no-upgrade2
  selector: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - justification
  - what
- id: key-eoa
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: the trusted key's account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: key-nonce
  nonce: '0x315b47a8c3780434b153667588db4ca628526e20'
  min: 21000
  says: the key's account has sent more than 21,000 transactions
  for:
  - evidence-3
- id: rescue-gate
  bytecode: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e2016330361059e575f80808047335af1
  says: rescueEther requires the caller to be the key and sends the whole ETH balance to it with all gas
  for:
  - action
  - evidence-2
  - whose
- id: gates
  bytecode: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e2016330361059e57
  says: functions check that the direct caller is the constant key
  for:
  - action
  - evidence-2
  - what
  - whose
- id: sel-rescue
  selector: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: rescueEther()
  says: the contract has rescueEther
  for:
  - evidence-2
- id: sel-transfer
  selector: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: transfer(address,address,uint256)
  says: the contract has a token transfer function
  for:
  - evidence-2
  - whose
- id: sel-approve
  selector: '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  fn: approve(address,address)
  says: the contract has a token approval function
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  is: 0
  says: the contract holds no WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  is: 0
  says: the contract holds no USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88d674c4d7beae85496aaa4bf69526529a0f0b17'
  is: 0
  says: the contract holds no USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-88d674c4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only
    when ecrecover (all gas, no ERC-1271 fallback) returns one key fixed in code (0x315b...6e20, no code, 21,740
    txs); the refuter confirmed the recovery is reached by a gas comparison of read-only calls. No proxy, no upgrade,
    no storage write, so moved from signer-upgrade-only to fixed-signer, PQ-17, re-rated MEDIUM to INFORMATIONAL
    (a migration notice); the key holders keep their direct owner-only calls. Refuter agreed; no correction by the
    reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only when ecrecover (all gas, no ERC-1271 fallback) returns one key fixed in code (0x315b...6e20, no code,..."
  claims: "0a7d522f864fd3742c0b5d3b3e15899f1a535baeb6089db43917572c013830c6"
related: []
---

## What happens

It accepts a signature as its own only when ECDSA recovers one key fixed in its code; nothing can replace it. If that key's account takes real code, they stop counting; an EIP-7702 delegation keeps working. It holds no ETH, WETH, USDC or USDT: the signed path is idle until the key holder funds it.

## Evidence

- [Its isValidSignature](https://etherscan.io/address/0x88d674c4d7beae85496aaa4bf69526529a0f0b17#code) recovers the signer with ECDSA and answers valid only for key 0x315b47a8…6e20, a constant.
- [Its withdrawal functions](https://etherscan.io/address/0x88d674c4d7beae85496aaa4bf69526529a0f0b17#code) answer direct calls from that same key, which still work after the key takes real code.
- [The key](https://etherscan.io/address/0x315b47a8c3780434b153667588db4ca628526e20) is an account without code that has sent more than 21,000 transactions.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. isValidSignature(bytes32,bytes) (0x1626ba7e) takes a 65- or 64-byte signature, rejects a high s, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), masks the result and compares it with PUSH32 0x315b47a8c3780434b153667588db4ca628526e20; equal returns 0x1626ba7e, else 0xffffffff. The key is a constant in the runtime code: the contract has no DELEGATECALL, no SSTORE and no upgrade selector, so neither a setter nor an upgrade can change it. Twelve functions (rescueEther, transfer(address,address,uint256), approve(address,address), unwrapTo, the arbitraryCalls family and others) require CALLER to equal the same constant; rescueEther sends the whole ETH balance to the caller with all gas. Under EIP-8151 the recovery returns nothing once that key's account holds real code, so isValidSignature answers invalid for everything, while the direct calls by the key keep working.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 or code-size branch for a signer with code: the only comparison after the recovery is with the constant.
- Ruled out: A way to replace the key: no SSTORE, no DELEGATECALL, no upgradeTo or upgradeToAndCall selector; the tool reads it as not upgradeable.
- Ruled out: Locked funds if the key migrates unprepared: rescueEther and transfer are direct calls by the key, rescueEther forwards all gas, and the contract holds nothing priced.
- Ruled out: A direct-call alternative to the signed act: no function lets the key approve a message for the contract on chain; the direct functions move funds instead.

### Questions

- Who holds key 0x315b47a8c3780434b153667588db4ca628526e20? The explorer label points to 1inch, but nothing on chain read here names the team.
- Has any protocol checked this contract's isValidSignature recently? The dossier has no activity data and logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
