---
id: ape-790bfbc2-signed-shortcut-lost
format: 2
title: SIR APE token holders lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve stays open to every holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  name: APE
  code: verified
  code_url: https://etherscan.io/address/0x790bfbc22588ca0323a486991f4506c9ed01c567#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to use approve, or a wallet that vouches, instead of signed
  permits.
evidence_level: source
checks:
- id: permit-recover
  source: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  file: src/APE.sol
  line: 151
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the EIP-712 Permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  file: src/APE.sol
  line: 175
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidSigner();
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  file: src/APE.sol
  lines:
  - 87
  - 88
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balances
  source: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  file: src/APE.sol
  line: 226
  has: balanceOf[to] += amount;
  says: mint credits the tokens to the depositor
  for:
  - whose
- id: supply
  call: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  fn: totalSupply()(uint256)
  is: '27376667094480544718'
  says: about 27.38 tokens are outstanding at the block
  for:
  - what
  - whose
- id: clone
  bytecode: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  has: 738e3a5ec5a8b23fd169f38c9788b19e72aed97b5a5af4
  says: the clone delegate-calls a constant implementation address
  for:
  - upgradeable
  - what
- id: vault-arg
  bytecode: '0x790bfbc22588ca0323a486991f4506c9ed01c567'
  has: b91ae2c8365fd45030aba84a4666c4db074e53e7
  says: the clone's immutable arguments name the SIR vault
  for:
  - what
- id: impl-no-upgrade
  selector: '0x8e3a5ec5a8b23fd169f38c9788b19e72aed97b5a'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - upgradeable
- id: impl-no-upgrade-call
  selector: '0x8e3a5ec5a8b23fd169f38c9788b19e72aed97b5a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - upgradeable
- id: minting-stopped
  call: '0xb91ae2c8365fd45030aba84a4666c4db074e53e7'
  data: '0x458e8e6b'
  is: '0x00000000000000000000000000000000000000000000000000000000000007d000000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003dd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000029f'
  says: the vault's systemParams() has mintingStopped (the seventh word) set to true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-790bfbc2, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: APE, a leverage token of SIR''s vault, a clone of 0x8e3a5ec5 with an ECDSA-only permit beside a direct
    approve. PQ-19, INFORMATIONAL. The vault mints no more, but holders have about 27.38 tokens. Added as the family''s
    row: its sibling 0x169659a8 is removed for having no supply. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly; the clone's target, vault and supply are read: PQ-19, INFORMATIONAL."
  claims: "2f113854ef444cea786d4aaad31f97dec2de56f94e42f2bc8383aa958ea97f7d"
related: []
---

## What happens

This leverage token of a SIR vault sets an allowance by an ECDSA-signed permit or by approve. A holder whose account takes real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps permits working. The vault has stopped minting; holders still hold the supply.

## Evidence

- [permit](https://etherscan.io/address/0x790bfbc22588ca0323a486991f4506c9ed01c567#code) recovers the signer with ecrecover and requires it to be the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The address is a 111-byte clone with immutable arguments that delegate-calls the fixed implementation 0x8e3a5ec5a8b23fd169f38c9788b19e72aed97b5a; its immutable arguments name the vault 0xb91ae2c8365fd45030aba84a4666c4db074e53e7, the only caller of mint and burn. permit (APE.sol, lines 137-181) hashes an EIP-712 Permit, recovers the signer with ecrecover (line 151) and reverts unless it equals the owner argument (line 175), then sets the allowance. approve (lines 87-93) sets the caller's allowance with no signature, so a holder whose account takes real code keeps the same act by a direct call. The vault's systemParams report mintingStopped true at the block; transfers, approve and permit do not read it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 137-181).
- Ruled out: a closed path: permit, approve and transfer read no pause or minting flag, and the supply is held (totalSupply about 27.38 tokens), so the signed path is still live.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas to the precompile, so no fixed gas amount fails under the new price.
- Ruled out: an upgrade: the clone's implementation address is a constant in its code, and the implementation has no upgradeTo or upgradeToAndCall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
