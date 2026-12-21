---
id: shards-d9c225ef-signed-shortcut-lost
format: 2
title: Shards holders lose signed approvals once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops; the token's owner can still approve with a transaction.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  name: SHARDS
  code: bytecode
  code_url: https://etherscan.io/address/0xd9c225efcc4162173a7369a14fd559de4e4aadae#code
  proxy_of: '0x87aced3c18ae7e0d5b00913d3384ec80c816cf89'
  copies: 1
  upgradeable: 'yes'
  admin: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set approvals before their account takes real code; a permit must be submitted then, not
  signed early.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  fn: symbol()(string)
  is: SHARDS
  says: the collection's symbol on chain is SHARDS
  for:
  - name
- id: name
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  fn: name()(string)
  is: The Shards
  says: the collection's name on chain is The Shards
  for:
  - notes
- id: supply
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  fn: totalSupply()(uint256)
  is: 3684
  says: 3,684 tokens exist at the block
  for:
  - what
- id: paused
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  fn: paused()(bool)
  is: true
  says: the collection is paused at the block
  for:
  - notes
- id: pause-transfer
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  fn: transferFrom(address,address,uint256)
  args:
  - '0x24b0f70eAC89084AfeB2FBEd130C76Ac97F2576D'
  - '0x000000000000000000000000000000000000dEaD'
  - 2
  from: '0x24b0f70eAC89084AfeB2FBEd130C76Ac97F2576D'
  reverts_with: 'Pausable: paused'
  says: a transfer by the owner of token 2 is refused while the collection is paused
  for:
  - what
- id: permit-selector
  selector: '0x87aced3c18ae7e0d5b00913d3384ec80c816cf89'
  fn: permit(address,uint256,(uint8,bytes32,bytes32,uint256))
  says: the code has a permit that takes a spender, a token id and a signature with a deadline
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-selector
  selector: '0x87aced3c18ae7e0d5b00913d3384ec80c816cf89'
  fn: approve(address,uint256)
  says: the code has a direct approve for one token
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x87aced3c18ae7e0d5b00913d3384ec80c816cf89'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile and forwards all gas to it
  for:
  - evidence-1
  - what
- id: cannot-owner
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  data: '0x7ef67f9900000000000000000000000024b0f70eac89084afeb2fbed130c76ac97f2576d00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: CANNOT_PERMIT_OWNER
  says: a permit whose spender is the owner of token 2 is refused, so the permit reads the token's owner
  for:
  - evidence-2
  - what
- id: notminted
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: NOT_MINTED
  says: the permit reads the token's ownership before anything else
  for:
  - notes
- id: invalid-sig
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff'
  reverts_with: INVALID_SIGNATURE
  says: a signature that is not the token owner's is refused
  for:
  - evidence-3
  - what
- id: s-value
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000017fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a1000000000000000000000000000000000000000000000000000000174876e7ff'
  reverts_with: INVALID_SIGNATURE_S_VAULE
  says: the code checks the s value of the ECDSA signature against half the curve order
  for:
  - evidence-3
- id: approve-owner
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  from: '0x24b0f70eAC89084AfeB2FBEd130C76Ac97F2576D'
  is: 0x
  says: the owner of token 2 can approve that token by a direct call
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-stranger
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: NOT_AUTHORIZED
  says: an account that does not own token 2 cannot approve it
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - evidence-2
- id: domain
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x852aba934aac713e8b0a1df156d23175b818d219e141216f0bc0f01170364995'
  says: the signature is an EIP-712 message bound to this address and chain
  for:
  - notes
- id: no-1271
  bytecode: '0x87aced3c18ae7e0d5b00913d3384ec80c816cf89'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x87aced3c18ae7e0d5b00913d3384ec80c816cf89'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-owner-accepted
  call: '0x00000000000000000000000000000000c0de0001'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001bf2ce344ccef2c28f7068eb5783dbf4fda846321bdd1aaf9eb9a16380bf2e801d0143d7099689cc919852c2b0556dec319cc0a82e0788e477002c38fa8f48bc570000000000000000000000000000000000000000000000000000000077359400'
  is: '0x000000000000000000000000000000000000000000000000000000000000dead'
  override:
    '0x00000000000000000000000000000000c0de0001':
      code: '0x36600060003760006000366000600073d9c225efcc4162173a7369a14fd559de4e4aadae5af1156100655763081812fc60e01b600052602435600452602060006024600073d9c225efcc4162173a7369a14fd559de4e4aadae5afa3d600060003e3d6000f35b3d600060003e3d6000fd'
    '0xd9c225efcc4162173a7369a14fd559de4e4aadae':
      stateDiff:
        '0xc3a24b0501bd2c13a7e57f2db4369ec4c223447539fc0724a9d55ac4a06ebd4d': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with ownerOf(2) overridden to a key I hold, my EIP-712 permit is accepted and getApproved(2) returns the
    spender 0xdead
  for:
  - what
- id: permit-owner-rejected
  call: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001bf2ce344ccef2c28f7068eb5783dbf4fda846321bdd1aaf9eb9a16380bf2e801d0143d7099689cc919852c2b0556dec319cc0a82e0788e477002c38fa8f48bc570000000000000000000000000000000000000000000000000000000077359400'
  reverts_with: INVALID_SIGNATURE
  says: the same valid signature is refused while token 2 belongs to its real owner, so the recovered address is
    compared with ownerOf(2)
  for:
  - what
- id: not-operator
  call: '0x00000000000000000000000000000000c0de0001'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001bf2ce344ccef2c28f7068eb5783dbf4fda846321bdd1aaf9eb9a16380bf2e801d0143d7099689cc919852c2b0556dec319cc0a82e0788e477002c38fa8f48bc570000000000000000000000000000000000000000000000000000000077359400'
  reverts_with: INVALID_SIGNATURE
  override:
    '0x00000000000000000000000000000000c0de0001':
      code: '0x36600060003760006000366000600073d9c225efcc4162173a7369a14fd559de4e4aadae5af1156100655763081812fc60e01b600052602435600452602060006024600073d9c225efcc4162173a7369a14fd559de4e4aadae5afa3d600060003e3d6000f35b3d600060003e3d6000fd'
    '0xd9c225efcc4162173a7369a14fd559de4e4aadae':
      stateDiff:
        '0xc3a24b0501bd2c13a7e57f2db4369ec4c223447539fc0724a9d55ac4a06ebd4d': '0x000000000000000000000000000000000000000000000000000000000000aaa1'
        '0x373ea42efbb577d7631ee1a04073ff0c2ed2aada20ecc4bcb364dc786e30298f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'with another address as owner of token 2 and isApprovedForAll true for me, my signature is still refused:
    no operator path'
  for:
  - notes
- id: impl-slot
  storage: '0xd9c225efcc4162173a7369a14fd559de4e4aadae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000087aced3c18ae7e0d5b00913d3384ec80c816cf89'
  says: the EIP-1967 implementation slot names the implementation that holds the permit
  for:
  - evidence-1
  - what
- id: owner-code
  code: '0x24b0f70eac89084afeb2fbed130c76ac97f2576d'
  is: empty
  says: the owner of token 2 is an EOA with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9c225ef, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: no author check shows a permit from the token owner being accepted (cannot-owner only
    shows the spender guard, invalid-sig only that a bad signature is refused); the recovered-address-equals-owner
    link rests on my permit-owner-accepted check, which the card should carry.; evidence-1: its link is the proxy''s
    #code page, whose verified source is ERC1967Proxy with no permit; the permit is in the implementation 0x87aced3c18ae7e0d5b00913d3384ec80c816cf89,
    which the evidence should link.; acti (the card was edited after this answer)'
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Shards proxy 0xd9c225ef runs the unverified implementation 0x87aced3c: permit approves a
    spender for one token from the owner''s ECDSA signature (the only recovery is the all-gas ecrecover, no ERC-1271
    selector), while approve is a direct call from the token owner. Re-rated LOW to INFORMATIONAL (migration notice,
    PQ-19), a candidate on bytecode. Live: the permit runs while transfers are paused (my permit with ownerOf(2)
    overridden to a held key is accepted and sets getApproved(2), and the same signature is refused against the
    real owner). The refuter objected to three points and the reader resolved each: what-2 now carries the refuter''s
    permit-owner-accepted and permit-owner-rejected checks, evidence-1 links the implementation whose code holds
    the permit instead of the proxy''s page, and the action now says the permit must be submitted before the account
    takes real code rather than signed early. Re-submitted (ACCEPTED) and re-checked. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A permit with ownerOf(2) overridden to a held key is accepted and sets getApproved(2), the same signature is refused against the real owner, and no ERC-1271 selector exists while approve stays open."
  claims: "d74570e01bf6695bb355814552b14a33c83ada53f427d45353e7bf75df55b8c1"
related: []
---

## What happens

The Shards is an NFT collection of 3,684 tokens, and its transfers are paused at this block. Its permit approves a spender for a token from the owner's ECDSA signature, with no transaction. A holder whose account takes real code can no longer sign a permit, but can still approve with a transaction.

## Evidence

- [The code](https://etherscan.io/address/0x87aced3c18ae7e0d5b00913d3384ec80c816cf89#code) has a permit that approves a spender for one token beside a direct approve, and recovers the signer with ecrecover.
- At block 26,438,999 [a permit](https://etherscan.io/address/0xd9c225efcc4162173a7369a14fd559de4e4aadae) naming the owner of token 2 as spender reverts CANNOT_PERMIT_OWNER, while an approve from that owner succeeds and a stranger's reverts NOT_AUTHORIZED.
- [A permit](https://etherscan.io/address/0xd9c225efcc4162173a7369a14fd559de4e4aadae) with a future deadline and a made-up signature reverts INVALID_SIGNATURE, and one whose s value is above half the curve order reverts INVALID_SIGNATURE_S_VAULE.

## Reviewer notes

### Mechanism

The proxy runs an unverified implementation (0x87aced3c18ae7e0d5b00913d3384ec80c816cf89) of an ERC-721 collection. permit(spender, tokenId, (v, r, s, deadline)), selector 0x7ef67f99, reads the token's owner and refuses the call when the spender is that owner (CANNOT_PERMIT_OWNER). It takes the owner's nonce and builds an EIP-712 message over this address's domain, then checks the deadline, that s is at most half the curve order (INVALID_SIGNATURE_S_VAULE), and that ecrecover of the hash returns the token's owner (INVALID_SIGNATURE otherwise). On success it writes the token's approval into the slot-5 mapping and emits the standard Approval event. approve(spender, tokenId) reaches the same approval from the owner's own address. The recovery is a STATICCALL to address 1 preceded by GAS, so all gas is forwarded. The permit and approve functions read no pause flag; only transfers are gated by it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is a plain STATICCALL preceded by GAS, so every signature gets all the gas it needs.
- Ruled out: a stored operator key: the permit reads no signer from storage; its only address-valued state read is the token's owner, and it refuses the owner as spender.
- Ruled out: an ERC-1271 fallback: the code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), so a holder with real code is not asked through ERC-1271.
- Ruled out: a lock: an approve call from the owner of token 2 for token 2 succeeds at the block, so the same act stays open without any signature.
- Ruled out: the pause: permit reaches its own checks and approve succeeds while paused, so the pause does not close the signed or the direct approval.
- Ruled out: use: the dossier carries no activity data for this address (no 90-day calls, no recoveries), so the card cites no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
