---
id: contract-f434908d-signed-shortcut-lost
format: 2
title: Token permit and signed vote delegation stop for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and direct approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  code: bytecode
  code_url: https://etherscan.io/address/0xf434908dcf8206691bb99cae9232d4833ec257d4#code
  proxy_of: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that once their account runs real code, they must approve and delegate by direct call, not
  by signature.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000099472f5962fc3552416e1941045fe6678fcf7d2c'
  says: the proxy's EIP-1967 implementation slot names 0x99472f59 at the block
  for:
  - evidence-2
  - what
- id: proxy-src
  source: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  file: ERC1967Proxy.sol
  line: 688
  has: return ERC1967Upgrade._getImplementation();
  says: the proxy runs the code named in its implementation slot
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  fn: totalSupply()(uint256)
  args: []
  is: 5000000000000000000000000000
  says: 'the token has holders: its supply through the proxy is above zero'
  for:
  - what
- id: sel-permit
  selector: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: permit-deadline
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 5b8342111561188a5760405162461bcd60e51b815260206004820152601d60248201527f4552433230506572
  says: 'permit starts by reverting with ''ERC20Permit: expired deadline'' when the block time is past the deadline'
  for:
  - what
- id: permit-cmp
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 896001600160a01b0316816001600160a01b0316146119875760405162461bcd60e51b815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e61747572650000
  says: 'permit compares the recovered address with the owner argument and reverts with ''ERC20Permit: invalid signature''
    otherwise'
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature recovery is a staticcall to the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: dbs-nonce
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 5b611831818861230656
  says: after the nonce check, delegateBySig runs the internal delegate for the recovered delegator
  for:
  - what
- id: no-1271
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 5b600033610a57818585611ad456
  says: approve runs the same internal approve as permit, for msg.sender
  for:
  - action
- id: delegate-direct
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 5b610c1d338261230656
  says: delegate runs the same internal delegate as delegateBySig, for msg.sender
  for:
  - action
- id: approve-call
  call: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a plain account can approve by direct call at the block
  for:
  - action
  - justification
  - what
- id: delegate-call
  call: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a plain account can delegate by direct call at the block
  for:
  - action
  - justification
  - what
- id: upgrader-gate
  bytecode: '0x99472f5962fc3552416e1941045fe6678fcf7d2c'
  has: 7f189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3610b3d81611e2e
  says: upgradeTo and upgradeToAndCall check that msg.sender holds UPGRADER_ROLE
  for:
  - evidence-2
- id: upgrader-holds
  call: '0xf434908dcf8206691bb99cae9232d4833ec257d4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x3454155d04c59ef21eba785c663cfa7f5963003a'
  is: true
  says: 0x3454155d holds the upgrader role at the block
  for:
  - evidence-2
- id: upgrader-eoa
  code: '0x3454155d04c59ef21eba785c663cfa7f5963003a'
  is: empty
  says: the upgrader is a plain key account that can send transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f434908d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode evidence): this token proxy''s
    permit and delegateBySig recover the holder with ECDSA only, beside direct approve and delegate, which succeed
    from a plain address. Live: the proxy runs 0x99472f59 and has a supply. The implementation has no verified source,
    so the card stays a candidate. The refuter agreed.'
- who: "reader-137"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node-confirmed checks settle it: impl slot names 0x99472f59, supply > 0, permit/delegateBySig ECDSA-only (no 1271 bytes), direct approve and delegate succeed at the block."
  claims: "fef3d3857bddd71d26e9e2d13187d4e826143efa8d1404efb587690c72f76f59"
related: []
---

## What happens

This token lets holders approve a spender (permit) or delegate votes by ECDSA signature, checked against the holder. Both are live: its proxy runs this code and it has a supply. A holder whose account takes real code loses both; an EIP-7702 delegation still works, as do direct approve and delegate.

## Evidence

- [permit](https://etherscan.io/address/0x99472f5962fc3552416e1941045fe6678fcf7d2c#code) recovers the signer with ECDSA and reverts unless it is the owner; the code asks no ERC-1271 wallet.
- [The proxy](https://etherscan.io/address/0xf434908dcf8206691bb99cae9232d4833ec257d4#code) runs this code; upgrades need the upgrader role, held by 0x3454155d04c59ef21eba785c663cfa7f5963003a.

## Reviewer notes

### Mechanism

The proxy delegates to the implementation named in its EIP-1967 slot; the implementation has no verified source and was read from its runtime bytecode. permit (0xd505accf) checks the deadline against the block time, builds the EIP-712 hash with the owner's nonce (consumed), recovers the signer through the ecrecover precompile with all remaining gas, reverts with 'ERC20Permit: invalid signature' unless it equals the owner, then runs the same internal approve as approve(). delegateBySig (0xc3cda520) checks the expiry, recovers the delegator, requires the nonce to match and runs the same internal delegate as delegate(), which uses msg.sender. Upgrades (upgradeTo, upgradeToAndCall) call the role check with UPGRADER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither 0x1626ba7e nor its shifted form 0x0b135d3f is in the runtime.
- Ruled out: A fixed gas amount on the recovery: the staticcall to the precompile passes GAS.
- Ruled out: Not in use: the proxy's implementation slot names this code and the proxy has a supply; the implementation address itself was removed earlier as locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
