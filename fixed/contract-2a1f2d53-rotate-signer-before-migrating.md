---
id: contract-2a1f2d53-rotate-signer-before-migrating
format: 2
title: Token payouts stop if the operator key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the operator's account takes real code, and the live owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a1f2d53ea762b598a6a1c87c638a964358977a9#code
  copies: 1
  admin: '0x01bf1d7c5e192313c26414e134584275f46271cf'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new operator with addOperators and remove the old key with removeOperators before that account takes
  real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x8063cf503460146102ce57'
  says: the dispatcher routes selector 0xcf503460 to the payout function
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x60019260a0808401939192601f1981019281900390910190855afa'
  says: the code calls address 1 (ecrecover) with all remaining gas
  for:
  - evidence-2
  - what
- id: opcheck
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x5b600160a060020a03811660009081526002602052604090205490915060ff161515610a2257600080fd'
  says: the recovered address is looked up in the mapping at slot 2 and the call reverts when its flag is zero
  for:
  - evidence-2
  - what
- id: op-set
  call: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  data: '0x9a307391000000000000000000000000c1e66dd70975cb432e55ba6361bc8d6187a5c216'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the address 0xc1e6...5c216, recovered in the 2020 payouts, is a flagged operator at the block
  for:
  - evidence-2
  - what
- id: op-count
  storage: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  slot: '0x1'
  is: 1
  says: the operators array holds one entry
  for:
  - what
- id: op-eoa
  code: '0xc1e66dd70975cb432e55ba6361bc8d6187a5c216'
  is: empty
  says: the operator is a plain account at the block
  for:
  - what
- id: add-jump
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x61088c94505050505056'
  says: addOperators (selector 0xa07aea1c) ends by jumping to offset 0x88c
  for:
  - action
  - evidence-3
  - justification
- id: add-owner
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x5b600054600160a060020a031633146108a357600080fd5b'
  says: the function at 0x88c first requires the caller to equal the owner in slot 0
  for:
  - action
  - evidence-3
  - justification
- id: rem-jump
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x610a3794505050505056'
  says: removeOperators (selector 0xd365a377) ends by jumping to offset 0xa37
  for:
  - action
  - evidence-3
  - justification
- id: rem-owner
  bytecode: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  has: '0x5b600054600160a060020a03163314610a4e57600080fd5b'
  says: the function at 0xa37 first requires the caller to equal the owner in slot 0
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  fn: admin()(address)
  is: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  says: the owner read from slot 0 is this account
  for:
  - action
  - evidence-3
  - justification
- id: owner-live
  nonce: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  min: 1
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  is: empty
  says: the owner is a plain account at the block
  for:
  - justification
- id: tx-2020
  tx: '0x5b0df175d77415707fd7c7f158d5d98cb2e9eccb55990f221195116a4210d384'
  to: '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  ok: true
  says: a 2020 call to this contract succeeded
  for:
  - evidence-1
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  is: 800000000000000000
  says: the contract holds 0.8 DAI
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a1f2d53ea762b598a6a1c87c638a964358977a9'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2a1f2d53, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says funds not established; they are the owner''s reward pool (only owner can
    withdrawToken), so operator; dormancy: the card never states that the contract is dormant (two claims ever,
    both in early 2020, 0 calls in 90 days); a dormant notice must say so'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token payouts stop if the operator key''s account takes real code. Pays out tokens to the address
    in a request when a stored operator key signed it. Its one operator''s signature stops counting if that account
    takes real code; an EIP-7702 delegation keeps working. The contract holds 0.80 DAI and no ETH. Add a new operator
    with addOperators and remove the old key with removeOperators before that account takes INFORMATIONAL PQ-17
    (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a failing
    part: whose: the card says funds not established; they are the owner''s reward pool (only owner can withdrawToken),
    so operator; dormancy: the card never states that the contract is dormant (two claims ever, both in early 2020,
    0 calls in 90 days); a dormant notice must say so.'
related: []
---

## What happens

Pays out tokens to the address in a request when a stored operator key signed it. Its one operator's signature stops counting if that account takes real code; an EIP-7702 delegation keeps working. The contract holds 0.80 DAI and no ETH.

## Evidence

- [A 2020 transaction](https://etherscan.io/tx/0x5b0df175d77415707fd7c7f158d5d98cb2e9eccb55990f221195116a4210d384) called the signed payout function and succeeded.
- [The bytecode](https://etherscan.io/address/0x2a1f2d53ea762b598a6a1c87c638a964358977a9#code) recovers the signature with ecrecover and requires a stored operator.
- [The owner](https://etherscan.io/address/0x01bf1d7c5e192313c26414e134584275f46271cf) can add and remove operators with addOperators and removeOperators.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. The function with selector 0xcf503460 takes a recipient, three numbers and a signature, hashes them, recovers the signer with the ecrecover precompile (all gas forwarded, no fixed amount) and reverts unless the recovered address is flagged in the operators mapping (slot 2). It then transfers a token to the recipient. addOperators and removeOperators are onlyOwner and write that mapping and the operators array (slot 1, length 1). Owner (slot 0) is an EOA with nonce 2857. Under EIP-8151 an operator whose account has real code recovers nothing, the flag lookup fails on address zero and the call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size branch: the recovery wrapper (offsets 0xe1d-0xfc7) only runs ecrecover, no call to the signer, no EXTCODESIZE on it.
- Ruled out: A fixed gas amount: the recovery STATICCALL is given GAS (all remaining gas), so no PQ-14 fault.
- Ruled out: A signature held by another party and rechecked later: the signature is checked in the same call that pays out, so not PQ-15.
- Ruled out: A direct path without a signature for payouts: none found; the only unsigned function that moves tokens is the owner's sweep to itself (selector 0x89476069).
- Ruled out: Key state: the one stored operator 0xc1e6...5c216 is an EOA with nonce 0 at the block (never sent a transaction, presumed live); the dossier shows 2 recoveries of it in March 2020 and no call to this address in the 90 days before the block.
- Ruled out: A pause closing the path: the payout path never reads the pause flag (slot 3); paused() is false anyway.

### Questions

- Who holds the operator key 0xc1e66dd70975cb432e55ba6361bc8d6187a5c216, and is the service still running? Logs would show; the dossier lists no call in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
