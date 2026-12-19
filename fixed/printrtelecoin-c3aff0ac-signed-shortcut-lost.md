---
id: printrtelecoin-c3aff0ac-signed-shortcut-lost
format: 2
title: PrintrTelecoin permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops, and only for a holder that moves to real code; approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  name: PrintrTelecoin
  project: printr
  code: verified
  code_url: https://etherscan.io/address/0xc3aff0ac4c79f346a843da5539b5cc88730ca261#code
  copies: 81
  family: 620e9bdcd979523651a18ab54234c292
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and integrators that permits stop once an account takes real code, and to use approve and transfer
  directly.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20.sol
  line: 164
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20.sol
  line: 166
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20.sol
  line: 170
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the owner's own allowance
  for:
  - what
  - whose
- id: approve
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20.sol
  line: 84
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20.sol
  line: 99
  has: _update(msg.sender, to, value);
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: witness-ecdsa
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20Witness.sol
  line: 312
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: the witness permits recover the signer with ecrecover
  for:
  - evidence-2
- id: witness-owner
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20Witness.sol
  line: 314
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the witness permits revert unless the recovered address is the owner
  for:
  - evidence-2
  - justification
  - what
- id: witness-transfer
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/ERC20Witness.sol
  line: 142
  has: _update(owner, spender, value);
  says: permitTransferFrom moves the signing owner's tokens
  for:
  - what
  - whose
- id: permit-call
  call: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x154a6FBd337D4c673B9BF8F561D5979313Fc5BdA'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 4102444800
  - 27
  - '0xf415aa0dca718acc4739d46e470292f8a195aea28542757890d685fb0942df3a'
  - '0x5639900143e176f3911c743c481a07ea7694f9738c352e6260b426d0a86a8b84'
  from: '0x3333333333333333333333333333333333333333'
  is: []
  says: a permit signed for a fresh account is accepted here
  for:
  - what
- id: permit-wrong
  call: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x154a6FBd337D4c673B9BF8F561D5979313Fc5BdA'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 4102444800
  - 27
  - '0x3ae6fb414bea0c15d06ad0e75fab47168be6bd9ea7b57f5cc2e865d3878c39ac'
  - '0x3e1d52a35601fb9b7902e8b4f412eea824fa0ba642b8e9e547dd6a837f46e94c'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e46'
  says: a permit signed by another key is refused
  for:
  - what
- id: approve-call
  call: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x154a6FBd337D4c673B9BF8F561D5979313Fc5BdA'
  is: true
  says: the holder's own approve call succeeds
  for:
  - action
- id: supply
  call: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has minted nothing at the block
  for:
  - what
- id: domain
  call: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x50f4174d6c64cfe8b363816716c7d4785645c7ee60192fb751f0716ac9112d6c'
  says: the signed permit is bound to this contract
  for:
  - notes
- id: no-1271
  selector: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - justification
  - what
- id: team-source
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/Printed.sol
  line: 19
  has: '@notice Address of the Printr contract that created this token'
  says: the source names Printr as the contract that created this token
  for:
  - project
- id: name-source
  source: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  file: src/telecoin/PrintrTeleportingTelecoin.sol
  line: 14
  has: contract PrintrTelecoin is IPrintrTeleportingTelecoin, Printed, TeleportingTelecoin {
  says: the verified source declares the contract PrintrTelecoin
  for:
  - name
- id: printr-addr
  call: '0xc3aff0ac4c79f346a843da5539b5cc88730ca261'
  fn: printr()(address)
  is: '0xE170Fd4e464E303827e8262A2c217a9BEC04058e'
  says: the token's creator is set to Printr's proxy
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc3aff0ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrintrTelecoin lets a holder set an allowance or move tokens by ECDSA signature: permit recovers
    with ecrecover and reverts unless it equals the owner named in the call (ERC20.sol 164-170), permitWitness and
    permitTransferFrom do the same through _validatePermitWitnessSignature (ERC20Witness.sol 312-314, transfer at
    142), and approve and transfer act for msg.sender with no signature (84, 99). No ERC-1271 selector is in the
    code. PQ-19, INFORMATIONAL from LOW: only a signer whose account takes real code loses the shortcut, and the
    direct paths stay open. The token has minted nothing at the block (totalSupply 0, no calls in 90 days), which
    the card states; the owner''s rule of 2026-12-07 keeps it. The source is verified on Blockscout only, so the
    header''s Etherscan link may not show it and the Evidence links point at Blockscout. project: printr rests on
    a source line naming the Printr contract and printr() returning Printr''s proxy. Refuter agreed with no objection,
    having checked the permit typehashes against the cited source strings.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ecdsa and permit-owner show ecrecover compared only with the named owner, witness-ecdsa does the same, approve and transfer act for the caller, and no-1271 is absent."
  claims: "249cc1cde003f653b652bd4e3495296cd16743242c80e300722cdce674840b06"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-ran clean, including live calls: a fresh permit passes, a foreign-signed one reverts, approve returns true, and every permit path compares plain ecrecover to the owner named"
  claims: "249cc1cde003f653b652bd4e3495296cd16743242c80e300722cdce674840b06"
related: []
---

## What happens

The PrintrTelecoin token lets a holder approve or send tokens with an ECDSA signature instead of a transaction. A holder whose account takes real code loses those signatures; an EIP-7702 delegation keeps working and approve and transfer stay open. The token has minted nothing at this block.

## Evidence

- [permit](https://eth.blockscout.com/address/0xc3aff0ac4c79f346a843da5539b5cc88730ca261?tab=contract) recovers the signer with ecrecover and refuses any signature that does not recover to the owner named in the call.
- [permitWitness and permitTransferFrom](https://eth.blockscout.com/address/0xc3aff0ac4c79f346a843da5539b5cc88730ca261?tab=contract) check the owner the same way, with ecrecover only.
- [approve and transfer](https://eth.blockscout.com/address/0xc3aff0ac4c79f346a843da5539b5cc88730ca261?tab=contract) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 143-174) builds the EIP-712 digest, recovers the signer with ecrecover (line 164), reverts unless it equals the owner named in the call (line 166) and then sets allowance[owner][spender] (line 170). permitWitness, permitWitnessCall and permitTransferFrom (ERC20Witness.sol) all go through _validatePermitWitnessSignature, which recovers with ecrecover (line 312) and reverts unless the result equals owner (line 314); permitTransferFrom then moves the owner's tokens (line 142). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so every one of these paths reverts for that owner, while an EIP-7702 delegation still recovers. approve (line 84) and transfer (line 99) act for msg.sender with no signature. The contract is not upgradeable, has no ERC-1271 path and no pause, and its total supply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 81 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds no isValidSignature selector (check no-1271), and both recovery sites compare ecrecover's answer with the owner only.
- Ruled out: a lock: approve, transfer and transferFrom need no signature, so a holder that moves to real code keeps its tokens movable.
- Ruled out: a break with nobody migrating: both recoveries call ecrecover with all gas (a Solidity built-in) and fix no gas amount; the dossier lists no replay of this code and its 90-day read found no calls to this address.
- Ruled out: an unused implementation: the address is not a proxy and carries its own token state (its own name, symbol and printr address), so it is a token instance of its own, not an implementation or a retired copy.
- Ruled out: a live path today: the token's total supply is zero at the block (check supply), so no holder has anything to permit yet; the card says so, and the signed paths stay in the code.
- Ruled out: a signed path the card would misdescribe: permitWitnessCall (ERC20Witness.sol, line 160) also makes an arbitrary call for the owner after the same witness permit; the card claims only the allowance and the token transfer, which approve and transfer do directly.
- Ruled out: a second issue on this contract: the other 80 addresses that run this code are separate token deployments with their own state; each is its own row.
- Ruled out: PQ-15: the permit signature is checked in the same call that uses it, not later by another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
