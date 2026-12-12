---
id: dealcoin-591625be-signed-shortcut-lost
format: 2
title: DealCoin holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: The permit stops working for an account with real code; a direct approve sets the allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x591625be924b98accab7e2c8af698c858aa2608d'
  name: DealCoin
  code: bytecode
  code_url: https://etherscan.io/address/0x591625be924b98accab7e2c8af698c858aa2608d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 98
impact: liveness
action: Tell holders to approve directly before moving an account to real code; an EIP-7702 delegation keeps the
  permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code carries permit's selector 0xd505accf
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code carries no ERC-1271 check, so a signing contract is never asked
  for:
  - action
  - evidence-1
  - what
- id: recovery-call
  bytecode: '0x591625be924b98accab7e2c8af698c858aa2608d'
  has: '0x6040830152606082015282805260015afa'
  says: the code stores the four words and staticcalls address 1, the recovery precompile
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000bEEF'
  - 1000000
  - 9999999999
  - 28
  - '0xcc14b45936cbe6223ebc1b6e23a4a1a38011f44a296cddd68af59c82ba8e5961'
  - '0x110eda059ad8f83eb75673eac7a4f1570820d969cf25c0d70bbcff7be4b2da4f'
  is: 0x
  says: a permit signed by a new key for that key's own address is accepted
  for:
  - evidence-2
  - justification
  - what
- id: permit-other
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1000000
  - 9999999999
  - 28
  - '0xcc14b45936cbe6223ebc1b6e23a4a1a38011f44a296cddd68af59c82ba8e5961'
  - '0x110eda059ad8f83eb75673eac7a4f1570820d969cf25c0d70bbcff7be4b2da4f'
  reverts_with: '0x4b800e46'
  says: the same signature with another holder reverts with the invalid-signer error
  for:
  - justification
  - what
- id: approve-direct
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a direct approve from the holder's own account returns true, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: paused()(bool)
  is: false
  says: the token's pause flag is off
  for:
  - what
- id: domain
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x98480b52d422adbc63b8f674146f7858fe66e95fabcc0cfc8edafe2008c17662'
  says: the permit domain separator is set for this token on this chain
  for:
  - what
- id: name
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: name()(string)
  is: DealCoin
  says: the token answers its name on chain as DealCoin
  for:
  - name
  - what
- id: supply
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: totalSupply()(uint256)
  is: '56525051985718757177718673741'
  says: the token has a supply out among its holders
  for:
  - what
  - whose
- id: holds-none
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x591625be924b98accab7e2c8af698c858aa2608d'
  is: 0
  says: the token holds none of its own supply
  for:
  - whose
- id: pause-override
  call: '0x591625be924b98accab7e2c8af698c858aa2608d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000bEEF'
  - 1000000
  - 9999999999
  - 28
  - '0xcc14b45936cbe6223ebc1b6e23a4a1a38011f44a296cddd68af59c82ba8e5961'
  - '0x110eda059ad8f83eb75673eac7a4f1570820d969cf25c0d70bbcff7be4b2da4f'
  override:
    '0x591625be924b98accab7e2c8af698c858aa2608d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the pause flag set, the same permit still succeeds, so pausing does not close it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-591625be, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DealCoin (unverified, bytecode evidence): permit recovers with ecrecover and reverts unless the
    result is the owner named in the call, with no ERC-1271 selector and the recovery given all gas, beside a direct
    approve that stays open. A holder loses only the gasless way, and only by moving its own account to real code:
    re-rated LOW to INFORMATIONAL (migration notice, PQ-19), a candidate on bytecode. Live at the block (a fresh
    permit succeeds, and the pause flag does not block it). Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xd505accf builds the permit digest and reverts ERC2612InvalidSigner unless the recovery equals the owner argument; a valid permit succeeds at the block, approve works, no 1271, recovery given all gas"
  claims: "2b4b3f92888054c9586102ecfde71b48234683af2960108a9db950eb4117d274"
related: []
---

## What happens

DealCoin is an ERC-20 token. A holder sets an allowance with an off-chain permit; the token recovers the signer and requires it to be the holder named in the call. The permit is live, and a direct approve sets the same allowance. A holder whose account takes real code loses only the signed way.

## Evidence

- [DealCoin's code](https://etherscan.io/address/0x591625be924b98accab7e2c8af698c858aa2608d#code) has permit and no ERC-1271 check; the permit recovers the signer with the recovery precompile.
- [approve](https://etherscan.io/address/0x591625be924b98accab7e2c8af698c858aa2608d#writeContract) sets the same allowance from the holder's own account, with no signature.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline against the block time, takes the holder's nonce from the mapping at slot 7, builds the EIP-2612 struct hash with the standard permit type hash, prefixes the domain separator (the token answers eip712Domain: name DealCoin, version 1, chain 1, itself), and recovers the signer with a staticcall to the precompile at address 1, the only external call in the runtime code. When the recovered address differs from the holder argument it reverts with the invalid-signer error naming both; otherwise it jumps to the internal approval routine, which writes the allowance and logs Approval. That routine does not read the pause flag at slot 8, and neither does approve, so pausing the token stops neither. No other function in the dispatcher reaches the recovery routine.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the runtime code has no isValidSignature selector (check no-1271), and the only external call I read in its disassembly is the staticcall to the recovery precompile (check recovery-call).
- Ruled out: not a proxy and not upgradeable: the code has no delegatecall opcode and no upgrade selector, and the EIP-1967 slots are empty (the tool's upgradeable read, which the verifier re-runs).
- Ruled out: live, not dormant or closed: paused() is false, the domain separator is set, a permit signed by a new key is accepted, and the same permit still succeeds with the pause flag set by state override, so pausing does not close it (checks not-paused, domain, permit-ok, pause-override).
- Ruled out: the direct act needs no signature: approve returns true from a caller that signed nothing (check approve-direct).
- Ruled out: the code is unverified and no decompiler output was used: every statement here comes from the runtime bytecode and calls at the block.
- Ruled out: no replay to cite: the dossier's family lists no replays, so nothing rests on a fork replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
