---
id: contract-7bbe8ce7-signed-shortcut-lost
format: 2
title: vrdatest token holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit and delegateBySig, but can still approve and delegate
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  code: bytecode
  code_url: https://etherscan.io/address/0x7bbe8ce7d095189d147e2f02db8c2b39b819576c#code
  copies: 3
  family: 02e3ba4bac390e45dbe3e55e094932db
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly; their permit signatures
  stop counting.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bbae037abba310a637fbcdcc0c455120235148f34c3ea19c375e62d70cdfac1a07da7af4544f9871800d1d05a25d55987250fff0fb93f6b06513e52298849b1fd'
  is: 0x
  says: permit accepts an approval signed with ECDSA by the owner's key (a test key, nonce 0)
  for:
  - justification
  - what
- id: permit-bad
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bbae037abba310a637fbcdcc0c455120235148f34c3ea19c375e62d70cdfac1a07da7af4544f9871800d1d05a25d55987250fff0fb93f6b06513e52298849b1fd'
  reverts_with: '0x4b800e46000000000000000000000000560a8a4428244d8dec7804cc52742ba21f50eb470000000000000000000000000000000000000000000000000000000000000002'
  says: permit recovers the signer and reverts with ERC2612InvalidSigner when it is not the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-ok
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ccc4a59c0c09fe28ac07a9fc1e85e56a206eca48dabd34fbbae758e6ccac6bfeb3fc5cbf0a4cd1c9f1343e6ab6760c7a1a1f6cac1a94106af5e8669df04549a3f'
  is: 0x
  says: delegateBySig accepts a delegation signed with ECDSA by the delegator's key
  for:
  - what
- id: deleg-bad
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ccc4a59c0c09fe28ac07a9fc1e85e56a206eca48dabd34fbbae758e6ccac6bfeb3fc5cbf0a4cd1c9f1343e6ab6760c7a1a1f6cac1a94106af5e8669df04549a3f'
  reverts_with: '0x752d88c000000000000000000000000006997fe194c354a51cd08ae09450bf96dd63a0a40000000000000000000000000000000000000000000000000000000000000000'
  says: delegateBySig acts for whatever address the signature recovers, checked against that address's nonce
  for:
  - what
- id: ecrecover
  bytecode: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a holder can approve a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a holder can delegate its votes by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tokname
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  fn: name()(string)
  is: vrdatest
  says: the token's name is vrdatest
  for:
  - what
- id: toksym
  call: '0x7bbe8ce7d095189d147e2f02db8c2b39b819576c'
  fn: symbol()(string)
  is: VRDA
  says: the token's symbol is VRDA
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bbe8ce7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate. Refuter agreed; afterwards I added name() and symbol() checks.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by simulated calls and bytecode checks: permit and delegateBySig accept a test key's ECDSA signature and act for the recovered signer, a wrong signer is refused, the recovery forwards all gas, no ERC-1271 call exists, direct approve and delegate succeed, and name and symbol read vrdatest and VRDA. It stays a candidate on unverified code."
  claims: "f157d69a8c14cc38afee360dfa9dcdc46a665c2215dd157aa2652db8d869d5bb"
related: []
---

## What happens

The vrdatest (VRDA) token accepts a holder's ECDSA signature for an approval (permit) or a vote delegation (delegateBySig), with no other signature check. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and direct approve and delegate stay open.

## Evidence

- [The token's code](https://etherscan.io/address/0x7bbe8ce7d095189d147e2f02db8c2b39b819576c#code) rejects a permit whose recovered signer is not the owner, and has no ERC-1271 call.
- [The token's code](https://etherscan.io/address/0x7bbe8ce7d095189d147e2f02db8c2b39b819576c#code) accepts approve and delegate sent directly from the holder's own account.

## Reviewer notes

### Mechanism

Unverified code with OpenZeppelin ERC20Permit and ERC20Votes behaviour (its revert data is ERC2612InvalidSigner and InvalidAccountNonce). permit hashes the EIP-712 Permit struct with the stored domain separator, recovers the signer through the ecrecover precompile (a STATICCALL to address 1 with all remaining gas) and reverts with ERC2612InvalidSigner when it differs from the owner. delegateBySig recovers the delegator the same way and checks its nonce. A permit signed with a test key succeeds at the block; the same signature with another owner reverts with ERC2612InvalidSigner naming the recovered address. The selector of ERC-1271 isValidSignature is absent from the code, so a signer with real code has no second path. approve and delegate act for msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS, all remaining gas, so nothing breaks by itself under the change.
- Ruled out: an ERC-1271 path for signers with code: the 0x1626ba7e selector is absent from the runtime code.
- Ruled out: the address not being in use: the token has a supply of about 1e29 units, its creator account holds 5.4e26 and the dossier counts 2 calls in the 90 days to the block; the two other addresses running this code are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
