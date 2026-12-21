---
id: contract-3dc8db40-signed-shortcut-lost
format: 2
title: Fund contract's two-owner signed payout stops if an owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only the relayed signed payout is lost; each owner keeps direct calls that move the funds.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  code: bytecode
  code_url: https://etherscan.io/address/0x3dc8db40c2061a66c465a374823bd740840b4cec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the owners' direct calls, or move the funds out, before moving an owner's account to real code.
evidence_level: bytecode
checks:
- id: fallback-guard
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b34801561012a57600080fd5b50600360003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff166101ea57
  says: the fallback admits only callers whose whitelisted flag (slot 3) is set
  for:
  - evidence-2
  - what
- id: fallback-transfer
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b6000803560f01c9050600060029050600060018361ffff16141561021b5760023560601c905060148201915061024f565b60008361ffff16141561024e57600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1690505b5b6000806000843560901c9250600e85013560601c91506022850194508373ffffffffffffffffffffffffffffffffffffffff1663a9059cbb
  says: the fallback transfers WETH or a named token to a calldata recipient with no signature or profit check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fallback-loop
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b606091505b5050809450505b8361081757600080fd5b3073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16141561085057610858565b8194506103ad565b50505050505050505000
  says: after the transfer the fallback only requires each following call to succeed and stops when the next recipient
    is the contract itself
  for:
  - evidence-2
- id: owner2-whitelisted
  call: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  fn: whitelisted(address)(bool)
  args:
  - '0x8e23f152bd9669f2481c519f30d440c816699c7e'
  is: 'true'
  says: owner2 is a whitelisted caller at the block
  for:
  - evidence-2
- id: whitelist-guard
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b612387613b9d565b73ffffffffffffffffffffffffffffffffffffffff166123a5611f04565b73ffffffffffffffffffffffffffffffffffffffff16148061240057506123ca613b9d565b73ffffffffffffffffffffffffffffffffffffffff166123e8611de3565b73ffffffffffffffffffffffffffffffffffffffff16145b612472
  says: whitelist(address) checks only that msg.sender is owner1 or owner2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist-sets
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b6001600360008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff0219169083151502179055505056
  says: whitelist(address) sets whitelisted[addr] to true
  for:
  - evidence-2
  - what
- id: wrap-guard
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b61338f613b9d565b73ffffffffffffffffffffffffffffffffffffffff166133ad611f04565b73ffffffffffffffffffffffffffffffffffffffff16148061340857506133d2613b9d565b73ffffffffffffffffffffffffffffffffffffffff166133f0611de3565b73ffffffffffffffffffffffffffffffffffffffff16145b61347a57
  says: wrap(uint256) checks only that msg.sender is owner1 or owner2
  for:
  - action
- id: rotate-guard
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b61359a613b9d565b73ffffffffffffffffffffffffffffffffffffffff166135b8611f04565b73ffffffffffffffffffffffffffffffffffffffff16148061361357506135dd613b9d565b73ffffffffffffffffffffffffffffffffffffffff166135fb611de3565b73ffffffffffffffffffffffffffffffffffffffff16145b61368557
  says: transferOwnership requires only that msg.sender is owner1 or owner2
  for:
  - justification
  - what
- id: rotate-branch
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b613713611f04565b73ffffffffffffffffffffffffffffffffffffffff16613731613b9d565b73ffffffffffffffffffffffffffffffffffffffff16141561375b5761375681613ba5565b613765565b61376481613c69565b5b5056
  says: a caller that is owner1 replaces owner1, otherwise owner2 is replaced
  for:
  - what
- id: cmp-tok-1
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 612d36611f04565b73ffffffffffffffffffffffffffffffffffffffff16612d568285613b76565b73ffffffffffffffffffffffffffffffffffffffff1614612ddf57
  says: the signed token payout compares the first recovered signer with owner1
  for:
  - evidence-1
  - justification
  - what
- id: cmp-tok-2
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b612de7611de3565b73ffffffffffffffffffffffffffffffffffffffff16612e078284613b76565b73ffffffffffffffffffffffffffffffffffffffff1614612e9057
  says: the signed token payout compares the second recovered signer with owner2
  for:
  - evidence-1
  - justification
  - what
- id: last-payout-block
  storage: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000e2c79d'
  says: the last signed payout stored block 14,862,237 in slot 4
  for:
  - what
- id: sig1-revert
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 696e76616c696420736967310000
  says: the signed payout reverts with 'invalid sig1' when the first recovered signer is not owner1
  for:
  - evidence-1
- id: sig2-revert
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 696e76616c696420736967320000
  says: the signed payout reverts with 'invalid sig2' when the second recovered signer is not owner2
  for:
  - evidence-1
- id: signed-entry-no-caller-check
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 5b600060045486868660405160200180858152602001
  says: the signed token payout's body starts by hashing the slot-4 nonce with its arguments, with no msg.sender
    check before the signature checks
  for:
  - what
- id: ecrecover
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 60018787878760405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: signatures are recovered by the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: owner1
  call: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  fn: owner1()(address)
  is: '0x43cb3d846acd55a3e7ab4262b9e79e5625e13862'
  says: owner1 is set
  for:
  - what
- id: owner2
  call: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  fn: owner2()(address)
  is: '0x8e23f152bd9669f2481c519f30d440c816699c7e'
  says: owner2 is set
  for:
  - what
- id: cmp-eth-1
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 611fd9611f04565b73ffffffffffffffffffffffffffffffffffffffff16611ff98285613b76565b73ffffffffffffffffffffffffffffffffffffffff161461208257
  says: the ETH payout compares the first recovered signer with owner1
  for:
  - what
- id: cmp-eth-2
  bytecode: '0x3dc8db40c2061a66c465a374823bd740840b4cec'
  has: 61208a611de3565b73ffffffffffffffffffffffffffffffffffffffff166120aa8284613b76565b73ffffffffffffffffffffffffffffffffffffffff161461213357
  says: the ETH payout compares the second recovered signer with owner2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3dc8db40, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the direct twin (whitelist plus fallback, wrap, transferOwnership by msg.sender) does
    not make the row not affected. A migrated owner still loses the two-owner signed payout, which anyone can relay.
    Per patterns.md ''Choosing between patterns'' 3 this is a migration notice, PQ-19 signed-shortcut-lost (INFORMATIONAL),
    not a removal.; The card should say: the two owners'' signed token and ETH payouts stop working once either
    owner''s account has real code, and the owners keep the direct path (the card was edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified two-owner wallet: anyone can submit a payout signed by both owners (ECDSA, no ERC-1271);
    an owner whose account takes real code loses it, while each owner keeps direct calls (whitelist plus fallback
    transfer, wrap, transferOwnership). PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode; no signed
    payout since block 14,862,237. Refuter objections resolved: the first draft''s PQ-17 ''rotate before'' was wrong
    (transferOwnership works from code) and the author''s not-affected redraft was wrong under verify_card.md''s
    PQ-19 rule; redrafted as PQ-19 with the refuter''s checks.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show two-owner ecrecover payouts (no 1271) and owner-only whitelist/fallback transfer, wrap and transferOwnership direct paths; owners and slot 4 match the node"
  claims: "c5b3fb71819f3b01b5cb3da679697f30bbe56dc4923ccf4245875ca6e5ad5915"
related: []
---

## What happens

Anyone can submit a payout of ETH or tokens that both owners signed with ECDSA. An owner whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working. Owners keep direct calls that move funds and replace keys. No signed payout since 2022.

## Evidence

- The [code](https://etherscan.io/address/0x3dc8db40c2061a66c465a374823bd740840b4cec#code) recovers two signatures with ECDSA and reverts ("invalid sig1", "invalid sig2") unless they match the owners.
- The [code](https://etherscan.io/address/0x3dc8db40c2061a66c465a374823bd740840b4cec#code) lets either owner whitelist callers, who send held tokens anywhere with no signature; owner2 is whitelisted.

## Reviewer notes

### Mechanism

Unverified code. Selectors 0x8a6ae0a4 (ETH) and 0xb209dc4a (token) hash slot 4 (block of the last payout) with recipient and amount (and token), add the signed-message prefix, recover sig1 and sig2 via ecrecover with all gas, and require owner1 (slot 0) and owner2 (slot 1); no msg.sender check, so anyone relays. Slot 4 is 14,862,237: no signed payout since. ETH and WETH payouts also need profit (WETH + ETH balance minus totalInvest 0.94 ETH), which underflows at the block (0.00215 WETH, no ETH). Direct routes, all by msg.sender: whitelist(address) by owner1 or owner2 sets slot 3; the fallback lets a whitelisted caller transfer WETH or a named token to a calldata recipient, then requires each following call to succeed and stops at the contract itself; wrap(uint256) by an owner deposits ETH into WETH; transferOwnership by an owner replaces that owner's own slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas.
- Ruled out: a rated issue: no other party holds these signatures and relies on them later.
- Ruled out: PQ-17 rotate-signer: the owners keep direct calls for the same payout and can rotate keys even after migrating, so only the signed shortcut is lost.
- Ruled out: a fault usable today: the fallback admits only whitelisted callers, and only the owners whitelist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
