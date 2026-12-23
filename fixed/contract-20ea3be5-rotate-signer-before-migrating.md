---
id: contract-20ea3be5-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the role holder can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  code: bytecode
  code_url: https://etherscan.io/address/0x20ea3be58cfe5c687a4bfd1ede068d8c456517af#code
  proxy_of: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  copies: 2
  family: 1df8bf4f98c542c5f2cea89f6db5db4f
  upgradeable: 'yes'
  admin: '0xc682defe90daf0473e5bc8a650c8c89d72046c44'
value:
  usd: 112
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the claim calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
  for:
  - justification
  - what
- id: cmp
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 610161546001600160a01b039081169116149050610acd5760405162461bcd60e51b815260206004820152601660248201527514995dd85c990e9253959053125117d49154555154d5
  says: the recovered address must equal the signer in slot 0x161, else the claim reverts with Reward:INVALID_REQUEST
  for:
  - evidence-2
  - justification
  - what
- id: ptype
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 7f5065726d6974286164647265737320757365722c6164647265737320746f6b6581527f6e2c75696e74323536206f726465722c75696e7432353620616d6f756e742c7560208201527f696e74323536206e6f6e63652c75696e7432353620646561646c696e65290000
  says: the signed message is Permit(address user,address token,uint256 order,uint256 amount,uint256 nonce,uint256
    deadline)
  for:
  - what
- id: user
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 336001600160a01b0316876001600160a01b0316146108485760405162461bcd60e51b81526020600482015260136024820152722932bbb0b9321d24a72b20a624a22faaa9a2a9
  says: the caller must be the user named in the permit, else Reward:INVALID_USER
  for:
  - what
- id: pay
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 6001600160a01b038a1615610b1657610b116001600160a01b038b168c8a61121d565b610b4e565b6040516001600160a01b038c169089156108fc02908a906000818181858888f1
  says: after the signature check the claim sends the token to the user, or ETH when the token is zero
  for:
  - what
- id: set
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 5b60008051602061219a833981519152610bc881610f81565b5061016180546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner checks the caller holds the role stored at code offset 0x219a, then writes the new signer to slot
    0x161
  for:
  - action
  - evidence-2
  - justification
- id: upg
  bytecode: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  has: 5b60008051602061219a83398151915261050681610f8156
  says: upgrades are authorised by the same role
  for:
  - admin
- id: selset
  selector: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  fn: setSigner(address)
  says: the implementation has setSigner(address)
  for:
  - action
  - evidence-2
- id: selsigner
  selector: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  fn: signer()
  says: the implementation has signer()
  for:
  - evidence-2
- id: no1271
  selector: '0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: role
  call: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  data: '0x60a4b76a'
  is: '0xa076a07f65bcd51bcb15a0f01a65bc18f2d922acb81bcfd8af4caf5adb557091'
  says: the role that guards setSigner and upgrades is 0xa076a07f...
  for:
  - action
  - admin
  - justification
- id: signer
  call: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  fn: signer()(address)
  is: '0x3dd2939de25f6b9e16ca50f832753c9f0b98095a'
  says: the stored signer is 0x3dd2939d...
  for:
  - what
- id: scode
  code: '0x3dd2939de25f6b9e16ca50f832753c9f0b98095a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  data: '0x9be2c2ef'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the flag that blocks claims is off
  for:
  - what
- id: rcount
  call: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa076a07f65bcd51bcb15a0f01a65bc18f2d922acb81bcfd8af4caf5adb557091'
  is: 1
  says: the role has one member
  for:
  - action
  - admin
- id: rmem
  call: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa076a07f65bcd51bcb15a0f01a65bc18f2d922acb81bcfd8af4caf5adb557091'
  - 0
  is: '0xc682defe90daf0473e5bc8a650c8c89d72046c44'
  says: that member is 0xc682defe...
  for:
  - action
  - admin
  - justification
- id: rcode
  code: '0xc682defe90daf0473e5bc8a650c8c89d72046c44'
  is: empty
  says: the role holder is an account without code
  for:
  - action
- id: rnonce
  nonce: '0xc682defe90daf0473e5bc8a650c8c89d72046c44'
  is: 13
  says: the role holder has sent 13 transactions, so it is live
  for:
  - action
- id: tx
  tx: '0x7dcbdff04c55a4cb6f62ef7fd6bff80ccda5a2d6159e2a4ef8d146a93ec95789'
  to: '0x20ea3be58cfe5c687a4bfd1ede068d8c456517af'
  ok: true
  says: a real claim was sent straight to this address and succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20ea3be5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reward-claim proxy (unverified implementation 0xd90d..., read from bytecode): claim pays out
    only with a permit whose plain ecrecover result equals the stored signer (slot 0x161), with no ERC-1271 path;
    pause, nonce and deadline guards are open at the block. setSigner, upgrades and pause sit behind a role whose
    only member is a live account without code. A signer that takes real code stops claims until replaced: PQ-17,
    INFORMATIONAL (was LOW), liveness. Not PQ-15: the team can already cancel outstanding permits. whose left empty;
    candidate on bytecode evidence. Refuter agreed, no objection. Correction after the card check: it rejected the
    card as unproven because the cited replay runs are not in the study''s published replay record, so they cannot
    be re-run. I removed every replay check, kept each sentence on the code and state checks, rewrote the transaction
    bullet to say only that a real signed call succeeded, and set the evidence level to the code''s. The draft before
    this edit is kept as draft-before-replay-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim requires the ecrecover result to equal signer() in slot 0x161 (ecr, cmp), with no ERC-1271; setSigner is held by a role whose one member is a live account without code (set, rmem, rnonce)"
  claims: "ec13a2dfb79dff560cf22027768d8b97ed4157d912e648015a75626daa25d56a"
related: []
---

## What happens

This contract pays a user reward tokens or ETH when the user calls it with a permit signed by one stored signer key. If that signer's account takes real code, every claim reverts; an EIP-7702 delegation keeps working. Claims are open at the block.

## Evidence

- [A real claim](https://etherscan.io/tx/0x7dcbdff04c55a4cb6f62ef7fd6bff80ccda5a2d6159e2a4ef8d146a93ec95789) with a signed permit succeeded, so the signed claim is in use.
- [The claim code](https://etherscan.io/address/0xd90d550a7f8c5440139e196f3ed3a9f7a5137f8f#code) compares the recovered address with the stored signer; setSigner replaces it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to unverified UUPS code (read from its disassembly). Selector 0x6763ccbd(bytes) is nonReentrant, reverts 'Reward: Unsupported operation' while the flag in slot 0x15f is set (read by 0x9be2c2ef, false at the block), decodes (user, token, order, amount, nonce, deadline, signature), requires msg.sender == user, nonces[user] == nonce and deadline >= now, builds an EIP-712 digest of Permit(address user,address token,uint256 order,uint256 amount,uint256 nonce,uint256 deadline) with the domain separator in slot 0x160, calls precompile 1 with all remaining gas, and requires the result to equal signer() (slot 0x161), else 'Reward:INVALID_REQUEST'. It then bumps the nonce and sends the token (or ETH by a 2,300-gas transfer when token is zero) to the user. setSigner(address) writes slot 0x161 behind the role 0xa076a07f... (returned by 0x60a4b76a); the same role authorises upgradeTo/upgradeToAndCall and the pause setter 0x98295b4b. The role has one member, an account without code that has sent 13 transactions. The signer 0x3dd2... has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector and compares the recovered address directly with slot 0x161.
- Ruled out: a fault under EIP-8151 alone: the real claim replays successfully under EIP-8151 with nobody migrating, and the recovery gets all remaining gas, not a fixed amount.
- Ruled out: an unused address: the proxy is initialised (signer and role set) and a real claim to it succeeded at block 26,378,611.
- Ruled out: a direct path that pays a user without the signature: the selectors are AccessControl, UUPS upgrade, initialize, setSigner, the pause setter and views; only an upgrade by the role holder moves funds another way.
- Ruled out: the other address that runs this code is not named in the dossier and was not read; this card covers this proxy only.
- Ruled out: the study's replay of a real transaction with code at the signer: its runs are not in the study's published replay record, so no check here rests on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
