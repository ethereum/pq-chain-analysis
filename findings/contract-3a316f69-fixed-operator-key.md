---
id: contract-3a316f69-fixed-operator-key
format: 2
title: 'Bridge releases here need one operator key fixed in the code'
status: confirmed
severity: INFORMATIONAL
justification: 'Recipients can submit releases signed by a key fixed in the code, but they cannot make that key vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay out every pending release and move the funds to a contract with a replaceable key before the operator account takes real code.'
evidence_level: onchain
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ran the real release from its recipient, a stranger and with another key at the block; the Etherscan source agrees: OPERATOR is immutable and the recipient may submit. Deposits come from users, not the operator."
  claims: "842a50dc3d13d302262790a53361c6b60c59927707ca677fd4edcb7d37bda92a"
related: []
unfixed: third-party
checks:
- id: operator
  call: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  fn: OPERATOR()(address)
  is: '0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3'
  says: the contract names one operator key
  for:
  - what
  - evidence-2
  - notes
- id: operator-in-code
  bytecode: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  has: 39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3
  says: the operator is an address written into the code, which has no function that replaces it
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: released
  tx: '0x3f4082ac072e2127a51bd6bcfa1f9a0a8340a67e1d02f56c5165ac1603ed269b'
  to: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  ok: true
  says: a release paid out on the operator's signature
  for:
  - what
  - evidence-1
  - notes
- id: recipient-submits
  call: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  data: '0xf9e7fe7470999814a7210b9f38a4fe5ced2ed51ed990346f0abc69fd924372e0fb70ae770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000003a1e3191d54f8d39c91123b5657380da1798392c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e08310898da14af992ef7ed96189af22a28cdb825f160a157062ce204cb1c25f743204f97c0cea15f95dedf0f545be833c55da1ff74d01942d6675f50e3b0c731b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x3a1e3191d54f8d39c91123b5657380da1798392c'
  override:
    '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b':
      stateDiff:
        '0x0579174425f875c36b63b30e4ed5a12c73bcfdee7a03b1e319d56bc933f8b331': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with that release marked unprocessed, its recipient submits it and it pays
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stranger-refused
  call: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  data: '0xf9e7fe7470999814a7210b9f38a4fe5ced2ed51ed990346f0abc69fd924372e0fb70ae770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000003a1e3191d54f8d39c91123b5657380da1798392c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e08310898da14af992ef7ed96189af22a28cdb825f160a157062ce204cb1c25f743204f97c0cea15f95dedf0f545be833c55da1ff74d01942d6675f50e3b0c731b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: RECIPIENT_MISMATCH
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b':
      stateDiff:
        '0x0579174425f875c36b63b30e4ed5a12c73bcfdee7a03b1e319d56bc933f8b331': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an account that is neither the recipient nor the operator cannot submit it
  for:
  - notes
- id: other-key
  call: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  data: '0xf9e7fe7470999814a7210b9f38a4fe5ced2ed51ed990346f0abc69fd924372e0fb70ae770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000003a1e3191d54f8d39c91123b5657380da1798392c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041aa6ec9282d0ac6f25ea13d98bd606e628de0b40bca44931dfffddbc435e39edb2952e162777fdb66be49ffda1c09ef2e1b9fb7fa6bb86cf28558910e5231b4941c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_OPERATOR_SIG
  from: '0x3a1e3191d54f8d39c91123b5657380da1798392c'
  override:
    '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b':
      stateDiff:
        '0x0579174425f875c36b63b30e4ed5a12c73bcfdee7a03b1e319d56bc933f8b331': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same release signed by another key is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-1271
  bytecode: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  has: 1626ba7e
  absent: true
  says: the code never asks the operator for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: deposits
  call: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  fn: depositCount()(uint256)
  is: 7
  says: seven deposits were made
  for:
  - whose
  - notes
- id: deposit-only
  call: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  data: 0x
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: USE_DEPOSIT_FUNCTION
  says: ETH can come in only as a recorded deposit
  for:
  - whose
  - notes
- id: user-deposit
  tx: '0xd849535b6d861c929b2c3db2ac1681a34fb611e8161bbf8b82354ea95ead56f7'
  to: '0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b'
  ok: true
  says: an account that is not the operator deposited the ETH that the release above paid back
  for:
  - whose
  - notes
---

## What happens

This bridge releases ETH or tokens to a recipient on a message signed by one operator key written into its code, and the recipient may submit it. If the operator's account takes real code, every release a recipient submits fails: it cannot make the operator vouch, and no key can replace it.

## Evidence

- [A release](https://etherscan.io/tx/0x3f4082ac072e2127a51bd6bcfa1f9a0a8340a67e1d02f56c5165ac1603ed269b) paid out on the operator's signature; run again from its recipient it pays, and with another key's signature it is refused.
- The [contract](https://etherscan.io/address/0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b#code) keeps its [operator key](https://etherscan.io/address/0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3) in its code and has no function that replaces it.

## Reviewer notes

### Mechanism

0xf9e7fe74 takes a burn id, a token (zero for ETH), an amount, a recipient and a signature. It refuses a processed burn id ("BURN_ALREADY_PROCESSED"), takes the call only from the recipient or the operator ("RECIPIENT_MISMATCH"), recovers the signer of the release and requires the operator 0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3, an address in the code ("INVALID_OPERATOR_SIG"). It then marks the burn processed and pays the recipient. 0x49bdc2b8 takes ERC-20 deposits; markValidated is the operator's own call and moves nothing. No function writes the operator, and the code has no proxy slot and no DELEGATECALL.

### Checks

- eth_getCode at block 26,680,000: 10,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Etherscan has verified source for this address (contract Vault, src/Vault.sol); Sourcify and Routescan do not, so the header keeps the code as bytecode. The source agrees with the calls: claimWithdrawal takes the call from the recipient or the operator, and OPERATOR is immutable
- value at block 26,680,000: 0.00 ETH + 1 priced token = $2
- The calls at the block run the real release of the transaction above, with its burn id marked unprocessed by override (slot keccak(id, 2) of the processed map).
- The other-key call signs the same digest with a throwaway key: the contract refuses it.
- Ruled out: an ERC-1271 path, a setter for the operator, an upgrade.
- Who sends: all four releases so far were sent by the operator, though recipients may send them. The money is the depositors' own, so the operator's habit does not cover them.
- Whose money: all seven deposits came from two accounts, neither of them the operator; no other function takes money in.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4769 (second reading of #4709's set-aside rows): set aside as "the operator sends its own signature", but the recipient may submit the signed release, and the key is fixed. Filed.
- 2026-12-23: #4797: confirmed by another agent. Read against the source on Etherscan; `whose` settled from the deposits.
