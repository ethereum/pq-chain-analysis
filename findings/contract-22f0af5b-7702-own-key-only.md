---
id: contract-22f0af5b-7702-own-key-only
format: 2
title: Account logic whose signed batch accepts only the account's own key
status: candidate
severity: INFORMATIONAL
justification: Its signed batch accepts only the account's own key; a migration notice for that key's holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  code: bytecode
  code_url: https://etherscan.io/address/0x22f0af5bb8f54dd61d1808616033103af4b0178b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before the account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  is: contract
  bytes: 4462
  says: the address holds 4,462 bytes of code
  for:
  - evidence-3
- id: selsigned
  selector: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the code has a signed batch entry
  for:
  - what
- id: selself
  selector: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  fn: execute((address,uint256,bytes)[])
  says: the code has an unsigned batch entry
  for:
  - what
- id: no1271
  selector: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: selfcmp
  bytecode: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  has: '0x3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: the recovered address is masked and compared with the address the code runs at
  for:
  - justification
  - what
- id: selfgate
  bytecode: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  has: '0x3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614'
  says: the unsigned batch compares the caller with the address the code runs at
  for:
  - evidence-2
  - what
- id: onlyself
  call: '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: Only self
  says: an empty unsigned batch from another address reverts with 'Only self'
  for:
  - evidence-2
  - what
- id: ok
  call: '0x972aa2794a56b9a76b370729587c58dea4a0cfd2'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419e158b26fccc8a0ce83f32e7884215afe6c3760ab5cd99d0ae5d8222542e04be05e8cddbaf0b5f187f778dd5f7b992feb2b637413db26dace8563ae03618ea721b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x972aa2794a56b9a76b370729587c58dea4a0cfd2':
      code: '0xef010022f0af5bb8f54dd61d1808616033103af4b0178b'
  is: ''
  says: a test account given the delegation to this logic runs an empty batch signed by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x972aa2794a56b9a76b370729587c58dea4a0cfd2'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f6d260ef419110f6165713d3fff0f12f734f5fa87258d6026cd1b5a04293b4ca3c3680ba045e62d98788c24b7d72c3cdd52eddf41e5498c65e37720bfd278fbf1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x972aa2794a56b9a76b370729587c58dea4a0cfd2':
      code: '0xef010022f0af5bb8f54dd61d1808616033103af4b0178b'
  reverts_with: Invalid signature
  says: the same batch signed for the same digest by another key reverts with 'Invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22f0af5bb8f54dd61d1808616033103af4b0178b'
  is: '0'
  says: the logic's address holds no ETH
  for:
  - evidence-3
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-22f0af5b, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 account logic: the signed batch runs only when the signature recovers to
    the account running the code (built signatures on a test account), the unsigned batch reverts ''Only self''
    for others, no ERC-1271. INFORMATIONAL PQ-20 migration notice on the logic, as on the SDADelegate card; candidate
    (bytecode), delegating accounts open. The author first proposed removal; the refuter was unsure because no delegating
    account can be shown, so it was redrafted as this card, which the same refuter agreed with.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node re-runs show the signed batch runs only for the delegating account's own key (ok/bad), the unsigned batch reverts 'Only self', no 1271 selector, no ETH."
  claims: "e32dc16f82a8811518f8b54e496ef5b73700fa429ddc5b4ba339502477a47767"
related: []
---

## What happens

This unverified logic for EIP-7702 accounts runs a signed batch only when the signature recovers to the account itself. Its unsigned batch runs only when the account calls itself, and it has no ERC-1271 answer. This logic's own address holds no ETH.

## Evidence

- On a test account delegating to [the logic](https://etherscan.io/address/0x22f0af5bb8f54dd61d1808616033103af4b0178b#code), a batch signed by the account's own key runs; another key's reverts with "Invalid signature".
- Its [unsigned batch](https://etherscan.io/address/0x22f0af5bb8f54dd61d1808616033103af4b0178b#code) reverts with "Only self" for any other caller, and the code has no ERC-1271 selector.
- The [logic's address](https://etherscan.io/address/0x22f0af5bb8f54dd61d1808616033103af4b0178b) holds 4,462 bytes of code and no ETH.

## Reviewer notes

### Mechanism

Read from the bytecode (unverified). The dispatcher has three entries: execute((address,uint256,bytes)[],bytes) 0x6171d1c9, execute((address,uint256,bytes)[]) 0x3f707e6b and nonce() 0xaffed0e0. The signed entry hashes abi.encode(calls), then hashes chainid, the nonce in slot 0 and that hash packed, applies the Ethereum signed-message prefix, recovers a 65-byte signature by STATICCALL to the precompile with all remaining gas, and reverts 'Invalid signature' unless the masked result equals address(this); it then increments the nonce, runs the calls and emits BatchExecuted. The unsigned entry reverts 'Only self' unless the caller is address(this). No stored key, owner or ERC-1271 path stands beside the account's own key. The calls ok and bad give a test account with no code, nonce or storage at the block the delegation to this logic by state override and send an empty batch signed for that digest: the account's own key runs, another key reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the code has no isValidSignature selector (0x1626ba7e absent); the recovered address is compared only with address(this).
- Ruled out: gas: the only STATICCALL is the recovery, given all remaining gas (5afa); nothing fails at activation for an account that delegates to this logic.
- Ruled out: setter: the code has no function that sets a key or an owner; its only storage write is the nonce increment.
- Ruled out: rechecked-later: the signature is checked in the same call that runs the batch; nobody holds it to check later.
- Ruled out: proxies: the study's runs table lists no proxy, clone or EIP-7702 account running this code at the block (run_by_7702 = 0); that table is a lead, not proof.
- Ruled out: reading: judged from a disassembly, with a decompiler's reading used only as a lead (not added under code/); each behaviour is backed by a bytecode, selector or call check.
- Ruled out: old rating LOW: a loss needing the account to take real code is a migration notice, INFORMATIONAL.

### Questions

- Does any account delegate to this logic by EIP-7702 at block 26,438,999? None is named here; listing them needs the code-diff logs (XATU canonical_execution_code_diffs with to_value 0xef0100 followed by this address), and each such account would be its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
