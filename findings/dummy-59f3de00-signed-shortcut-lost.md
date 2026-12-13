---
id: dummy-59f3de00-signed-shortcut-lost
format: 2
title: Dummy token's permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit is lost for a holder who moves to real code; a direct approve call still sets allowances.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  name: Dummy
  code: decompiled
  code_url: code/0x5319a6eb5fed562c7ea24e8938d2b8f9a53c3ac18a3e0530013c8aa5186bb268.sol
  copies: 2
  family: fc128e6c24cb523b80fb87b0258bbd04
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: use a direct approve call instead of permit before moving an account to real code; an EIP-7702
  delegation keeps permit.'
evidence_level: bytecode
checks:
- id: name
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: name()(string)
  is: Dummy
  says: the token's name on chain is Dummy
  for:
  - name
  - what
- id: permit-ok
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b91890b9a84ff82b9f230a74401beeca22349e89332252c73aff10c0a993fbe4e157df2136ef5106f2424499e14dbc378c436fce2993c6f122655fc309f27ae8d'
  is: 0x
  says: a permit signed by the owner's key for its own address (throwaway key 1, version 1 domain) is accepted at
    the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c53479a0df483b73eb27ddca18b05d23b577bb3970ecdac8bd0e9f30fabb192002fe06fd0d5129c35ac9fd0594bdd0e0a8db225c20bc440a82750c9d75cfad55c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that does not recover to the named owner is refused
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  has: 6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  has: 6320c13b0b
  absent: true
  says: the code never pushes the legacy ERC-1271 selector
  for:
  - what
- id: approve
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a direct approve from the holder's own account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: paused()(bool)
  is: 'true'
  says: the token is paused at the block
  for:
  - what
- id: transfer-paused
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: 'TORN: paused'
  says: a transfer reverts while paused
  for:
  - what
- id: gov-allowed
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: allowedTransferee(address)(bool)
  args:
  - '0xe813EF48DcE01716fbEA528791D485a1A7122C52'
  is: 'true'
  says: the governance contract is an allowed transferee
  for:
  - what
- id: transfer-to-gov
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xe813EF48DcE01716fbEA528791D485a1A7122C52'
  - '0'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a holder's transfer to an allowed transferee succeeds while paused
  for:
  - what
- id: transfer-from-gov
  call: '0x59f3de00df56c152cfd81524396539335b38a5b6'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0xe813EF48DcE01716fbEA528791D485a1A7122C52'
  is: 'true'
  says: a transfer from an allowed transferee succeeds while paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59f3de00, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: transfers are not wholly paused; transfers to or from allowed transferees (the governance
    contract is one) still succeed. The card should say ''Transfers are paused except to or from addresses its governance
    allows.'' (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This unverified copy of the TORN token, named Dummy,
    accepts a permit only when the ECDSA signer is the owner (shown by a simulated signed permit at the block),
    with no ERC-1271 path, while a direct approve sets allowances; it breaks only if a holder moves its own account
    to code, so the old LOW becomes an INFORMATIONAL migration notice. The refuter objected that the card called
    transfers paused when allowed transferees still move tokens; I added its checks (governance 0xe813...2c52 is
    an allowed transferee, transfers to and from it succeed at the block) and corrected the sentence to say so.
    It stays a candidate: the evidence is bytecode only, and who deployed it and who holds the supply are open.
    Its governance is not Tornado Cash''s, so it is judged like any other copy.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit beside approve fits PQ-19: all checks ok \u2014 permit recovers via ecrecover with no 1271 selector and direct approve succeeds at block 26438999"
  claims: "0460a0efee6ca385a81d70500147349e7736f7d37042755ca7226f810b10a1fb"
related: []
---

## What happens

This unverified token, named Dummy, sets an allowance by a permit the owner signs or by a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Transfers are paused, except to or from addresses its governance allows.

## Evidence

- [permit](https://etherscan.io/address/0x59f3de00df56c152cfd81524396539335b38a5b6#code) recovers the signer with ecrecover, accepts a valid owner signature at the block, and has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x59f3de00df56c152cfd81524396539335b38a5b6#code) called from the holder's own account sets an allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, a build of the TORN token (ERC20Permit) with name Dummy, symbol DummyNorn, a governance address 0xe813ef48dce01716fbea528791d485a1a7122c52 fixed in the code, and transfers paused. permit (0xd505accf) checks the deadline, builds the EIP-712 digest over Permit(owner, spender, value, nonce, deadline) with domain name Dummy, version 1, chain 1 and this address, recovers it with the ecrecover precompile (all gas forwarded) and reverts with 'ERC20Permit: invalid signature' unless the result equals owner, then approves. A simulated permit at the block, signed by a throwaway key for its own address, returns without error; the same call with a wrong domain reverts with that message. approve (0x095ea7b3) sets the allowance for msg.sender directly. Pausing gates transfer and transferFrom ('TORN: paused') unless the sender is an allowed transferee, but not permit or approve. The pause does not stop every transfer: the governance contract 0xe813...2c52 is an allowed transferee, and at the block transfers to it and from it succeed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is pushed anywhere in the code.
- Ruled out: a gas fault: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: the family's replays: both are transactions to the real TORN token 0x77777feddddffc19ff86db637967013e6c6a116c, not to this address, so they say nothing about it and are not cited.
- Ruled out: a path closed for good: the pause does not gate permit or approve, and the governance address in the code is a contract that could unpause; the card states the pause.

### Questions

- Who deployed this Dummy copy of the TORN token? Its governance (0xe813ef48dce01716fbea528791d485a1a7122c52, a proxy that is its own admin) is not Tornado Cash's governance (0x5efda50f22d34f262c29268506c5fa42cb56a1ce, read from the real TORN token). If it is Tornado Cash's own deployment, the registry's scope rule removes it.
- Who holds the supply of 10,000,000 tokens? Only Transfer logs show it, so whose money it is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
